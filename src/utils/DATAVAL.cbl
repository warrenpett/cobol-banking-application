      * DATA VALIDATION UTILITY PROGRAM
      * This program provides comprehensive data validation functions
      * for the banking system. It demonstrates various COBOL validation
      * techniques and business rule checking.
      
       IDENTIFICATION DIVISION.
       PROGRAM-ID. DATAVAL.
       AUTHOR. Banking System Team.
       DATE-WRITTEN. 2024.
       
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-3090.
       OBJECT-COMPUTER. IBM-3090.
       
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT VALIDATION-LOG ASSIGN TO "VALIDATION.LOG"
               ORGANIZATION IS SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS VALIDATION-STATUS.
               
           SELECT ERROR-LOG ASSIGN TO "ERROR.LOG"
               ORGANIZATION IS SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS ERROR-STATUS.
       
       DATA DIVISION.
       FILE SECTION.
       
       FD  VALIDATION-LOG.
       01  VALIDATION-RECORD.
           05  VAL-TIMESTAMP                 PIC X(20).
           05  VAL-FIELD-NAME                PIC X(30).
           05  VAL-FIELD-VALUE               PIC X(50).
           05  VAL-VALIDATION-RULE           PIC X(50).
           05  VAL-RESULT                    PIC X(01).
               88  VAL-PASS                  VALUE 'P'.
               88  VAL-FAIL                  VALUE 'F'.
           05  VAL-ERROR-MESSAGE             PIC X(100).
       
       FD  ERROR-LOG.
       01  ERROR-RECORD.
           05  ERROR-TIMESTAMP               PIC X(20).
           05  ERROR-PROGRAM                 PIC X(08).
           05  ERROR-MESSAGE                 PIC X(100).
           05  ERROR-DETAILS                 PIC X(200).
       
       WORKING-STORAGE SECTION.
       
       01  FILE-STATUS-FIELDS.
           05  VALIDATION-STATUS             PIC X(02).
           05  ERROR-STATUS                  PIC X(02).
       
       01  WORKING-VARIABLES.
           05  WS-CURRENT-DATE               PIC X(08).
           05  WS-CURRENT-TIME               PIC X(06).
           05  WS-PROGRAM-NAME               PIC X(08) VALUE 'DATAVAL'.
           05  WS-RETURN-CODE                PIC 9(02) VALUE 0.
           05  WS-VALIDATION-COUNT           PIC 9(05) VALUE 0.
           05  WS-PASS-COUNT                 PIC 9(05) VALUE 0.
           05  WS-FAIL-COUNT                 PIC 9(05) VALUE 0.
       
       01  VALIDATION-PARAMETERS.
           05  VP-FIELD-NAME                 PIC X(30).
           05  VP-FIELD-VALUE                PIC X(50).
           05  VP-VALIDATION-TYPE            PIC X(02).
               88  VP-ALPHABETIC             VALUE 'AL'.
               88  VP-NUMERIC                VALUE 'NU'.
               88  VP-ALPHANUMERIC           VALUE 'AN'.
               88  VP-DATE                   VALUE 'DT'.
               88  VP-TIME                   VALUE 'TM'.
               88  VP-AMOUNT                 VALUE 'AM'.
               88  VP-PHONE                  VALUE 'PH'.
               88  VP-EMAIL                  VALUE 'EM'.
               88  VP-ZIPCODE                PIC X(02) VALUE 'ZC'.
               88  VP-SSN                    PIC X(02) VALUE 'SS'.
               88  VP-ACCOUNT                PIC X(02) VALUE 'AC'.
               88  VP-CUSTOMER-ID            PIC X(02) VALUE 'CI'.
       
       01  VALIDATION-RESULTS.
           05  VR-IS-VALID                   PIC X(01) VALUE 'N'.
           05  VR-ERROR-MESSAGE              PIC X(100).
           05  VR-FIELD-LENGTH               PIC 9(03).
           05  VR-FIELD-TYPE                 PIC X(01).
       
       01  VALIDATION-RULES.
           05  VR-MIN-LENGTH                 PIC 9(03).
           05  VR-MAX-LENGTH                 PIC 9(03).
           05  VR-REQUIRED                   PIC X(01).
               88  VR-REQUIRED-YES           VALUE 'Y'.
               88  VR-REQUIRED-NO            VALUE 'N'.
           05  VR-PATTERN                    PIC X(50).
           05  VR-ALLOWED-VALUES             PIC X(100).
       
       01  PATTERN-TABLES.
           05  ALPHABETIC-CHARS              PIC X(52) VALUE
               'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz'.
           05  NUMERIC-CHARS                 PIC X(10) VALUE '0123456789'.
           05  ALPHANUMERIC-CHARS            PIC X(62) VALUE
               'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'.
           05  SPECIAL-CHARS                 PIC X(20) VALUE '!@#$%^&*()_+-=[]{}|'.
       
       01  ERROR-MESSAGES.
           05  ERR-MSG-01                   PIC X(80) VALUE
               'FIELD IS REQUIRED BUT EMPTY'.
           05  ERR-MSG-02                   PIC X(80) VALUE
               'FIELD LENGTH EXCEEDS MAXIMUM'.
           05  ERR-MSG-03                   PIC X(80) VALUE
               'FIELD LENGTH BELOW MINIMUM'.
           05  ERR-MSG-04                   PIC X(80) VALUE
               'FIELD CONTAINS INVALID CHARACTERS'.
           05  ERR-MSG-05                   PIC X(80) VALUE
               'INVALID DATE FORMAT'.
           06  ERR-MSG-06                   PIC X(80) VALUE
               'INVALID TIME FORMAT'.
           05  ERR-MSG-07                   PIC X(80) VALUE
               'INVALID AMOUNT FORMAT'.
           05  ERR-MSG-08                   PIC X(80) VALUE
               'INVALID PHONE NUMBER FORMAT'.
           05  ERR-MSG-09                   PIC X(80) VALUE
               'INVALID EMAIL FORMAT'.
           05  ERR-MSG-10                   PIC X(80) VALUE
               'INVALID ZIP CODE FORMAT'.
           05  ERR-MSG-11                   PIC X(80) VALUE
               'INVALID SSN FORMAT'.
           05  ERR-MSG-12                   PIC X(80) VALUE
               'INVALID ACCOUNT NUMBER FORMAT'.
           05  ERR-MSG-13                   PIC X(80) VALUE
               'INVALID CUSTOMER ID FORMAT'.
       
       01  SUCCESS-MESSAGES.
           05  SUC-MSG-01                   PIC X(80) VALUE
               'VALIDATION PASSED'.
           05  SUC-MSG-02                   PIC X(80) VALUE
               'FIELD VALIDATED SUCCESSFULLY'.
           05  SUC-MSG-03                   PIC X(80) VALUE
               'ALL VALIDATIONS COMPLETED'.
       
       PROCEDURE DIVISION.
       
       MAIN-PROGRAM.
           PERFORM INITIALIZATION
           PERFORM DEMONSTRATE-VALIDATIONS
           PERFORM CLEANUP
           STOP RUN.
       
       INITIALIZATION.
           PERFORM GET-CURRENT-DATE-TIME
           PERFORM OPEN-FILES
           PERFORM DISPLAY-HEADER.
       
       GET-CURRENT-DATE-TIME.
           MOVE FUNCTION CURRENT-DATE TO WS-CURRENT-DATE
           MOVE FUNCTION CURRENT-TIME TO WS-CURRENT-TIME.
       
       OPEN-FILES.
           OPEN EXTEND VALIDATION-LOG
           IF VALIDATION-STATUS NOT = '00'
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN EXTEND ERROR-LOG
           IF ERROR-STATUS NOT = '00'
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
       
       DISPLAY-HEADER.
           DISPLAY 'DATA VALIDATION UTILITY'
           DISPLAY '======================='
           DISPLAY 'DATE: ' WS-CURRENT-DATE
           DISPLAY 'TIME: ' WS-CURRENT-TIME
           DISPLAY SPACES.
       
       DEMONSTRATE-VALIDATIONS.
           PERFORM VALIDATE-ALPHABETIC-FIELDS
           PERFORM VALIDATE-NUMERIC-FIELDS
           PERFORM VALIDATE-DATE-FIELDS
           PERFORM VALIDATE-AMOUNT-FIELDS
           PERFORM VALIDATE-PHONE-FIELDS
           PERFORM VALIDATE-EMAIL-FIELDS
           PERFORM VALIDATE-ZIPCODE-FIELDS
           PERFORM VALIDATE-SSN-FIELDS
           PERFORM VALIDATE-ACCOUNT-FIELDS
           PERFORM VALIDATE-CUSTOMER-ID-FIELDS
           PERFORM DISPLAY-VALIDATION-SUMMARY.
       
       VALIDATE-ALPHABETIC-FIELDS.
           DISPLAY 'VALIDATING ALPHABETIC FIELDS...'
           
           MOVE 'CUSTOMER NAME' TO VP-FIELD-NAME
           MOVE 'John Smith' TO VP-FIELD-VALUE
           MOVE 'AL' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'CUSTOMER NAME' TO VP-FIELD-NAME
           MOVE 'John123' TO VP-FIELD-VALUE
           MOVE 'AL' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-NUMERIC-FIELDS.
           DISPLAY 'VALIDATING NUMERIC FIELDS...'
           
           MOVE 'ACCOUNT BALANCE' TO VP-FIELD-NAME
           MOVE '1000.50' TO VP-FIELD-VALUE
           MOVE 'NU' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'ACCOUNT BALANCE' TO VP-FIELD-NAME
           MOVE '1000.50A' TO VP-FIELD-VALUE
           MOVE 'NU' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-DATE-FIELDS.
           DISPLAY 'VALIDATING DATE FIELDS...'
           
           MOVE 'BIRTH DATE' TO VP-FIELD-NAME
           MOVE '19850115' TO VP-FIELD-VALUE
           MOVE 'DT' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'BIRTH DATE' TO VP-FIELD-NAME
           MOVE '1985-01-15' TO VP-FIELD-VALUE
           MOVE 'DT' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-AMOUNT-FIELDS.
           DISPLAY 'VALIDATING AMOUNT FIELDS...'
           
           MOVE 'TRANSACTION AMOUNT' TO VP-FIELD-NAME
           MOVE '1500.75' TO VP-FIELD-VALUE
           MOVE 'AM' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'TRANSACTION AMOUNT' TO VP-FIELD-NAME
           MOVE '-1500.75' TO VP-FIELD-VALUE
           MOVE 'AM' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-PHONE-FIELDS.
           DISPLAY 'VALIDATING PHONE FIELDS...'
           
           MOVE 'PHONE NUMBER' TO VP-FIELD-NAME
           MOVE '555-123-4567' TO VP-FIELD-VALUE
           MOVE 'PH' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'PHONE NUMBER' TO VP-FIELD-NAME
           MOVE '555-ABC-4567' TO VP-FIELD-VALUE
           MOVE 'PH' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-EMAIL-FIELDS.
           DISPLAY 'VALIDATING EMAIL FIELDS...'
           
           MOVE 'EMAIL ADDRESS' TO VP-FIELD-NAME
           MOVE 'john.smith@email.com' TO VP-FIELD-VALUE
           MOVE 'EM' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'EMAIL ADDRESS' TO VP-FIELD-NAME
           MOVE 'invalid-email' TO VP-FIELD-VALUE
           MOVE 'EM' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-ZIPCODE-FIELDS.
           DISPLAY 'VALIDATING ZIPCODE FIELDS...'
           
           MOVE 'ZIP CODE' TO VP-FIELD-NAME
           MOVE '12345' TO VP-FIELD-VALUE
           MOVE 'ZC' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'ZIP CODE' TO VP-FIELD-NAME
           MOVE '12345-6789' TO VP-FIELD-VALUE
           MOVE 'ZC' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-SSN-FIELDS.
           DISPLAY 'VALIDATING SSN FIELDS...'
           
           MOVE 'SOCIAL SECURITY' TO VP-FIELD-NAME
           MOVE '123-45-6789' TO VP-FIELD-VALUE
           MOVE 'SS' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'SOCIAL SECURITY' TO VP-FIELD-NAME
           MOVE '123-45-678' TO VP-FIELD-VALUE
           MOVE 'SS' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-ACCOUNT-FIELDS.
           DISPLAY 'VALIDATING ACCOUNT FIELDS...'
           
           MOVE 'ACCOUNT NUMBER' TO VP-FIELD-NAME
           MOVE '1234567890123456' TO VP-FIELD-VALUE
           MOVE 'AC' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'ACCOUNT NUMBER' TO VP-FIELD-NAME
           MOVE '123456789012345' TO VP-FIELD-VALUE
           MOVE 'AC' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-CUSTOMER-ID-FIELDS.
           DISPLAY 'VALIDATING CUSTOMER ID FIELDS...'
           
           MOVE 'CUSTOMER ID' TO VP-FIELD-NAME
           MOVE 'CUST001234' TO VP-FIELD-VALUE
           MOVE 'CI' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD
           
           MOVE 'CUSTOMER ID' TO VP-FIELD-NAME
           MOVE 'CUST00123' TO VP-FIELD-VALUE
           MOVE 'CI' TO VP-VALIDATION-TYPE
           PERFORM VALIDATE-FIELD.
       
       VALIDATE-FIELD.
           ADD 1 TO WS-VALIDATION-COUNT
           PERFORM SET-VALIDATION-RULES
           PERFORM EXECUTE-VALIDATION
           PERFORM LOG-VALIDATION-RESULT
           PERFORM DISPLAY-VALIDATION-RESULT.
       
       SET-VALIDATION-RULES.
           EVALUATE VP-VALIDATION-TYPE
               WHEN VP-ALPHABETIC
                   MOVE 1 TO VR-MIN-LENGTH
                   MOVE 50 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'ALPHABETIC ONLY' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-NUMERIC
                   MOVE 1 TO VR-MIN-LENGTH
                   MOVE 20 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'NUMERIC ONLY' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-ALPHANUMERIC
                   MOVE 1 TO VR-MIN-LENGTH
                   MOVE 100 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'ALPHANUMERIC' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-DATE
                   MOVE 8 TO VR-MIN-LENGTH
                   MOVE 8 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'YYYYMMDD FORMAT' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-TIME
                   MOVE 6 TO VR-MIN-LENGTH
                   MOVE 6 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'HHMMSS FORMAT' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-AMOUNT
                   MOVE 1 TO VR-MIN-LENGTH
                   MOVE 20 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'NUMERIC WITH DECIMAL' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-PHONE
                   MOVE 10 TO VR-MIN-LENGTH
                   MOVE 15 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'PHONE FORMAT' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-EMAIL
                   MOVE 5 TO VR-MIN-LENGTH
                   MOVE 50 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'EMAIL FORMAT' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-ZIPCODE
                   MOVE 5 TO VR-MIN-LENGTH
                   MOVE 10 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'ZIP CODE FORMAT' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-SSN
                   MOVE 11 TO VR-MIN-LENGTH
                   MOVE 11 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE 'SSN FORMAT' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-ACCOUNT
                   MOVE 16 TO VR-MIN-LENGTH
                   MOVE 16 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE '16 DIGIT ACCOUNT' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN VP-CUSTOMER-ID
                   MOVE 10 TO VR-MIN-LENGTH
                   MOVE 10 TO VR-MAX-LENGTH
                   MOVE 'Y' TO VR-REQUIRED
                   MOVE '10 CHAR CUSTOMER ID' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
               
               WHEN OTHER
                   MOVE 1 TO VR-MIN-LENGTH
                   MOVE 100 TO VR-MAX-LENGTH
                   MOVE 'N' TO VR-REQUIRED
                   MOVE 'NO PATTERN' TO VR-PATTERN
                   MOVE SPACES TO VR-ALLOWED-VALUES
           END-EVALUATE.
       
       EXECUTE-VALIDATION.
           MOVE 'N' TO VR-IS-VALID
           MOVE SPACES TO VR-ERROR-MESSAGE
           
           PERFORM VALIDATE-REQUIRED
           IF VR-IS-VALID = 'Y'
               PERFORM VALIDATE-LENGTH
               IF VR-IS-VALID = 'Y'
                   PERFORM VALIDATE-PATTERN
               END-IF
           END-IF.
       
       VALIDATE-REQUIRED.
           IF VR-REQUIRED-YES AND VP-FIELD-VALUE = SPACES
               MOVE 'N' TO VR-IS-VALID
               MOVE ERR-MSG-01 TO VR-ERROR-MESSAGE
           ELSE
               MOVE 'Y' TO VR-IS-VALID
           END-IF.
       
       VALIDATE-LENGTH.
           COMPUTE VR-FIELD-LENGTH = FUNCTION LENGTH(VP-FIELD-VALUE)
           
           IF VR-FIELD-LENGTH < VR-MIN-LENGTH
               MOVE 'N' TO VR-IS-VALID
               MOVE ERR-MSG-03 TO VR-ERROR-MESSAGE
           ELSE
               IF VR-FIELD-LENGTH > VR-MAX-LENGTH
                   MOVE 'N' TO VR-IS-VALID
                   MOVE ERR-MSG-02 TO VR-ERROR-MESSAGE
               ELSE
                   MOVE 'Y' TO VR-IS-VALID
               END-IF
           END-IF.
       
       VALIDATE-PATTERN.
           EVALUATE VP-VALIDATION-TYPE
               WHEN VP-ALPHABETIC
                   PERFORM VALIDATE-ALPHABETIC-PATTERN
               
               WHEN VP-NUMERIC
                   PERFORM VALIDATE-NUMERIC-PATTERN
               
               WHEN VP-DATE
                   PERFORM VALIDATE-DATE-PATTERN
               
               WHEN VP-TIME
                   PERFORM VALIDATE-TIME-PATTERN
               
               WHEN VP-AMOUNT
                   PERFORM VALIDATE-AMOUNT-PATTERN
               
               WHEN VP-PHONE
                   PERFORM VALIDATE-PHONE-PATTERN
               
               WHEN VP-EMAIL
                   PERFORM VALIDATE-EMAIL-PATTERN
               
               WHEN VP-ZIPCODE
                   PERFORM VALIDATE-ZIPCODE-PATTERN
               
               WHEN VP-SSN
                   PERFORM VALIDATE-SSN-PATTERN
               
               WHEN VP-ACCOUNT
                   PERFORM VALIDATE-ACCOUNT-PATTERN
               
               WHEN VP-CUSTOMER-ID
                   PERFORM VALIDATE-CUSTOMER-ID-PATTERN
               
               WHEN OTHER
                   MOVE 'Y' TO VR-IS-VALID
           END-EVALUATE.
       
       VALIDATE-ALPHABETIC-PATTERN.
           PERFORM VALIDATE-CHARACTER-SET
           IF VR-IS-VALID = 'Y'
               MOVE 'A' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-NUMERIC-PATTERN.
           PERFORM VALIDATE-NUMERIC-SET
           IF VR-IS-VALID = 'Y'
               MOVE 'N' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-DATE-PATTERN.
           IF VP-FIELD-VALUE(1:4) >= '1900' AND
              VP-FIELD-VALUE(1:4) <= '2100' AND
              VP-FIELD-VALUE(5:6) >= '01' AND
              VP-FIELD-VALUE(5:6) <= '12' AND
              VP-FIELD-VALUE(7:8) >= '01' AND
              VP-FIELD-VALUE(7:8) <= '31'
               MOVE 'Y' TO VR-IS-VALID
               MOVE 'D' TO VR-FIELD-TYPE
           ELSE
               MOVE 'N' TO VR-IS-VALID
               MOVE ERR-MSG-05 TO VR-ERROR-MESSAGE
           END-IF.
       
       VALIDATE-TIME-PATTERN.
           IF VP-FIELD-VALUE(1:2) >= '00' AND
              VP-FIELD-VALUE(1:2) <= '23' AND
              VP-FIELD-VALUE(3:4) >= '00' AND
              VP-FIELD-VALUE(3:4) <= '59' AND
              VP-FIELD-VALUE(5:6) >= '00' AND
              VP-FIELD-VALUE(5:6) <= '59'
               MOVE 'Y' TO VR-IS-VALID
               MOVE 'T' TO VR-FIELD-TYPE
           ELSE
               MOVE 'N' TO VR-IS-VALID
               MOVE ERR-MSG-06 TO VR-ERROR-MESSAGE
           END-IF.
       
       VALIDATE-AMOUNT-PATTERN.
           PERFORM VALIDATE-NUMERIC-SET
           IF VR-IS-VALID = 'Y'
               MOVE 'M' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-PHONE-PATTERN.
           PERFORM VALIDATE-PHONE-FORMAT
           IF VR-IS-VALID = 'Y'
               MOVE 'P' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-EMAIL-PATTERN.
           PERFORM VALIDATE-EMAIL-FORMAT
           IF VR-IS-VALID = 'Y'
               MOVE 'E' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-ZIPCODE-PATTERN.
           PERFORM VALIDATE-ZIPCODE-FORMAT
           IF VR-IS-VALID = 'Y'
               MOVE 'Z' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-SSN-PATTERN.
           PERFORM VALIDATE-SSN-FORMAT
           IF VR-IS-VALID = 'Y'
               MOVE 'S' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-ACCOUNT-PATTERN.
           PERFORM VALIDATE-ACCOUNT-FORMAT
           IF VR-IS-VALID = 'Y'
               MOVE 'C' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-CUSTOMER-ID-PATTERN.
           PERFORM VALIDATE-CUSTOMER-ID-FORMAT
           IF VR-IS-VALID = 'Y'
               MOVE 'I' TO VR-FIELD-TYPE
           END-IF.
       
       VALIDATE-CHARACTER-SET.
           PERFORM VALIDATE-CHARACTERS-AGAINST-SET
           IF VR-IS-VALID = 'Y'
               CONTINUE
           ELSE
               MOVE ERR-MSG-04 TO VR-ERROR-MESSAGE
           END-IF.
       
       VALIDATE-NUMERIC-SET.
           PERFORM VALIDATE-CHARACTERS-AGAINST-SET
           IF VR-IS-VALID = 'Y'
               CONTINUE
           ELSE
               MOVE ERR-MSG-04 TO VR-ERROR-MESSAGE
           END-IF.
       
       VALIDATE-CHARACTERS-AGAINST-SET.
           MOVE 'Y' TO VR-IS-VALID
           PERFORM VARYING VR-FIELD-LENGTH FROM 1 BY 1
               UNTIL VR-FIELD-LENGTH > FUNCTION LENGTH(VP-FIELD-VALUE)
               OR VR-IS-VALID = 'N'
               
               IF VP-FIELD-VALUE(VR-FIELD-LENGTH:1) NOT = SPACE
                   EVALUATE VP-VALIDATION-TYPE
                       WHEN VP-ALPHABETIC
                           IF VP-FIELD-VALUE(VR-FIELD-LENGTH:1) NOT IN ALPHABETIC-CHARS
                               MOVE 'N' TO VR-IS-VALID
                           END-IF
                       WHEN VP-NUMERIC
                           IF VP-FIELD-VALUE(VR-FIELD-LENGTH:1) NOT IN NUMERIC-CHARS
                               MOVE 'N' TO VR-IS-VALID
                           END-IF
                       WHEN OTHER
                           CONTINUE
                   END-EVALUATE
               END-IF
           END-PERFORM.
       
       VALIDATE-PHONE-FORMAT.
           MOVE 'Y' TO VR-IS-VALID
           IF VP-FIELD-VALUE NOT = SPACES
               IF VP-FIELD-VALUE(1:3) NOT NUMERIC OR
                  VP-FIELD-VALUE(5:3) NOT NUMERIC OR
                  VP-FIELD-VALUE(9:4) NOT NUMERIC OR
                  VP-FIELD-VALUE(4:1) NOT = '-' OR
                  VP-FIELD-VALUE(8:1) NOT = '-'
                   MOVE 'N' TO VR-IS-VALID
                   MOVE ERR-MSG-08 TO VR-ERROR-MESSAGE
               END-IF
           END-IF.
       
       VALIDATE-EMAIL-FORMAT.
           MOVE 'Y' TO VR-IS-VALID
           IF VP-FIELD-VALUE NOT = SPACES
               IF VP-FIELD-VALUE NOT CONTAINS '@' OR
                  VP-FIELD-VALUE NOT CONTAINS '.'
                   MOVE 'N' TO VR-IS-VALID
                   MOVE ERR-MSG-09 TO VR-ERROR-MESSAGE
               END-IF
           END-IF.
       
       VALIDATE-ZIPCODE-FORMAT.
           MOVE 'Y' TO VR-IS-VALID
           IF VP-FIELD-VALUE NOT = SPACES
               IF FUNCTION LENGTH(VP-FIELD-VALUE) = 5
                   IF VP-FIELD-VALUE NOT NUMERIC
                       MOVE 'N' TO VR-IS-VALID
                       MOVE ERR-MSG-10 TO VR-ERROR-MESSAGE
                   END-IF
               ELSE
                   IF FUNCTION LENGTH(VP-FIELD-VALUE) = 10
                       IF VP-FIELD-VALUE(1:5) NOT NUMERIC OR
                          VP-FIELD-VALUE(6:1) NOT = '-' OR
                          VP-FIELD-VALUE(7:4) NOT NUMERIC
                           MOVE 'N' TO VR-IS-VALID
                           MOVE ERR-MSG-10 TO VR-ERROR-MESSAGE
                       END-IF
                   ELSE
                       MOVE 'N' TO VR-IS-VALID
                       MOVE ERR-MSG-10 TO VR-ERROR-MESSAGE
                   END-IF
               END-IF
           END-IF.
       
       VALIDATE-SSN-FORMAT.
           MOVE 'Y' TO VR-IS-VALID
           IF VP-FIELD-VALUE NOT = SPACES
               IF VP-FIELD-VALUE(1:3) NOT NUMERIC OR
                  VP-FIELD-VALUE(5:2) NOT NUMERIC OR
                  VP-FIELD-VALUE(8:4) NOT NUMERIC OR
                  VP-FIELD-VALUE(4:1) NOT = '-' OR
                  VP-FIELD-VALUE(7:1) NOT = '-'
                   MOVE 'N' TO VR-IS-VALID
                   MOVE ERR-MSG-11 TO VR-ERROR-MESSAGE
               END-IF
           END-IF.
       
       VALIDATE-ACCOUNT-FORMAT.
           MOVE 'Y' TO VR-IS-VALID
           IF VP-FIELD-VALUE NOT = SPACES
               IF FUNCTION LENGTH(VP-FIELD-VALUE) NOT = 16 OR
                  VP-FIELD-VALUE NOT NUMERIC
                   MOVE 'N' TO VR-IS-VALID
                   MOVE ERR-MSG-12 TO VR-ERROR-MESSAGE
               END-IF
           END-IF.
       
       VALIDATE-CUSTOMER-ID-FORMAT.
           MOVE 'Y' TO VR-IS-VALID
           IF VP-FIELD-VALUE NOT = SPACES
               IF FUNCTION LENGTH(VP-FIELD-VALUE) NOT = 10 OR
                  VP-FIELD-VALUE(1:4) NOT = 'CUST' OR
                  VP-FIELD-VALUE(5:6) NOT NUMERIC
                   MOVE 'N' TO VR-IS-VALID
                   MOVE ERR-MSG-13 TO VR-ERROR-MESSAGE
               END-IF
           END-IF.
       
       LOG-VALIDATION-RESULT.
           MOVE FUNCTION CONCATENATE(WS-CURRENT-DATE, ' ', WS-CURRENT-TIME) 
                TO VAL-TIMESTAMP
           MOVE VP-FIELD-NAME TO VAL-FIELD-NAME
           MOVE VP-FIELD-VALUE TO VAL-FIELD-VALUE
           MOVE VR-PATTERN TO VAL-VALIDATION-RULE
           
           IF VR-IS-VALID = 'Y'
               MOVE 'P' TO VAL-RESULT
               MOVE SUC-MSG-01 TO VAL-ERROR-MESSAGE
               ADD 1 TO WS-PASS-COUNT
           ELSE
               MOVE 'F' TO VAL-RESULT
               MOVE VR-ERROR-MESSAGE TO VAL-ERROR-MESSAGE
               ADD 1 TO WS-FAIL-COUNT
           END-IF
           
           WRITE VALIDATION-RECORD.
       
       DISPLAY-VALIDATION-RESULT.
           IF VR-IS-VALID = 'Y'
               DISPLAY VP-FIELD-NAME ': PASS'
           ELSE
               DISPLAY VP-FIELD-NAME ': FAIL - ' VR-ERROR-MESSAGE
           END-IF.
       
       DISPLAY-VALIDATION-SUMMARY.
           DISPLAY SPACES
           DISPLAY 'VALIDATION SUMMARY'
           DISPLAY '=================='
           DISPLAY 'TOTAL VALIDATIONS: ' WS-VALIDATION-COUNT
           DISPLAY 'PASSED: ' WS-PASS-COUNT
           DISPLAY 'FAILED: ' WS-FAIL-COUNT
           DISPLAY SPACES.
       
       CLEANUP.
           PERFORM CLOSE-FILES
           PERFORM DISPLAY-SUMMARY.
       
       CLOSE-FILES.
           CLOSE VALIDATION-LOG
           CLOSE ERROR-LOG.
       
       DISPLAY-SUMMARY.
           DISPLAY SPACES
           DISPLAY 'PROCESSING SUMMARY'
           DISPLAY '================='
           DISPLAY 'VALIDATION COUNT: ' WS-VALIDATION-COUNT
           DISPLAY 'PASS COUNT: ' WS-PASS-COUNT
           DISPLAY 'FAIL COUNT: ' WS-FAIL-COUNT
           DISPLAY 'RETURN CODE: ' WS-RETURN-CODE.
