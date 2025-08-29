       IDENTIFICATION DIVISION.
       PROGRAM-ID. INTCALC.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ACCOUNT-FILE ASSIGN TO "../../data/ACCOUNT.DAT"
               ORGANIZATION IS LINE SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS ACCOUNT-STATUS.
       
       DATA DIVISION.
       FILE SECTION.
       
       FD  ACCOUNT-FILE.
       01  FILE-ACCOUNT-RECORD PIC X(91).
       
       WORKING-STORAGE SECTION.
       
       01  FILE-STATUS-FIELDS.
           05  ACCOUNT-STATUS                PIC X(02).
       
       01  WORKING-VARIABLES.
           05  WS-CURRENT-DATE               PIC X(08).
           05  WS-RETURN-CODE                PIC 9(02) VALUE 0.
           05  WS-ERROR-COUNT                PIC 9(03) VALUE 0.
           05  WS-SUCCESS-COUNT              PIC 9(03) VALUE 0.
           05  WS-TOTAL-ACCOUNTS             PIC 9(05) VALUE 0.
           05  WS-TOTAL-INTEREST             PIC 9(12)V99 VALUE 0.
       
       01  CALCULATION-PARAMETERS.
           05  CP-INTEREST-RATE              PIC 9(03)V9999 VALUE 0.05.
           05  CP-INTEREST-AMOUNT            PIC 9(12)V99.
           05  CP-DAYS-SINCE-LAST-INT        PIC 9(03) VALUE 30.
           05  CP-DAYS-IN-YEAR               PIC 9(03) VALUE 365.
           05  CP-MINIMUM-INTEREST           PIC 9(05)V99 VALUE 0.01.
       
       01  CONVERTED-BALANCE                 PIC 9(12)V99.
       
       01  TEMPORARY-STORAGE.
           05  TEMP-ACCOUNT-RECORD.
               10  TEMP-ACCT-NUMBER          PIC X(16).
               10  TEMP-ACCT-CUSTOMER-ID     PIC X(10).
               10  TEMP-ACCT-NAME            PIC X(40).
               10  TEMP-ACCT-TYPE            PIC X(02).
               10  TEMP-ACCT-CURRENT-BALANCE PIC 9(14).
               10  TEMP-ACCT-STATUS          PIC X(01).
               10  TEMP-ACCT-OPEN-DATE       PIC X(08).
       
       01  VALIDATION-FLAGS.
           05  VAL-ACCOUNT-ACTIVE            PIC X(01) VALUE 'N'.
           05  VAL-BALANCE-ELIGIBLE          PIC X(01) VALUE 'N'.
           05  VAL-ACCOUNT-TYPE              PIC X(01) VALUE 'N'.
       
       PROCEDURE DIVISION.
       
       MAIN-PROGRAM.
           PERFORM INITIALIZATION
           PERFORM PROCESS-INTEREST
           PERFORM CLEANUP
           STOP RUN.
       
       INITIALIZATION.
           MOVE FUNCTION CURRENT-DATE TO WS-CURRENT-DATE
           PERFORM OPEN-FILES
           DISPLAY 'INTEREST CALCULATION SYSTEM STARTED'.
       
       OPEN-FILES.
           OPEN I-O ACCOUNT-FILE
           IF ACCOUNT-STATUS NOT = '00'
               DISPLAY 'ERROR OPENING ACCOUNT FILE'
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
       
       PROCESS-INTEREST.
           DISPLAY 'PROCESSING INTEREST CALCULATIONS'.
           DISPLAY 'DATE: ' WS-CURRENT-DATE
           PERFORM READ-ALL-ACCOUNTS
           PERFORM DISPLAY-SUMMARY.
       
       READ-ALL-ACCOUNTS.
           MOVE LOW-VALUES TO FILE-ACCOUNT-RECORD
           DISPLAY 'STARTING TO READ ACCOUNTS'
           
           PERFORM UNTIL ACCOUNT-STATUS NOT = '00'
               READ ACCOUNT-FILE
                   AT END
                       DISPLAY 'REACHED END OF FILE'
                       EXIT PERFORM
                   NOT AT END
                       DISPLAY 'READING ACCOUNT RECORD'
                       PERFORM PROCESS-ACCOUNT-INTEREST
               END-READ
           END-PERFORM.
       
       PROCESS-ACCOUNT-INTEREST.
           MOVE FILE-ACCOUNT-RECORD TO TEMP-ACCOUNT-RECORD
           
           DISPLAY 'ACCOUNT TYPE: ' TEMP-ACCT-TYPE
           DISPLAY 'ACCOUNT STATUS: ' TEMP-ACCT-STATUS
           DISPLAY 'ACCOUNT BALANCE: ' TEMP-ACCT-CURRENT-BALANCE
           
           PERFORM VALIDATE-ACCOUNT-FOR-INTEREST
           
           IF VAL-ACCOUNT-ACTIVE = 'Y' AND
              VAL-BALANCE-ELIGIBLE = 'Y' AND
              VAL-ACCOUNT-TYPE = 'Y'
               PERFORM CALCULATE-INTEREST
               ADD 1 TO WS-SUCCESS-COUNT
           ELSE
               ADD 1 TO WS-ERROR-COUNT
           END-IF
           
           ADD 1 TO WS-TOTAL-ACCOUNTS.
       
       VALIDATE-ACCOUNT-FOR-INTEREST.
           PERFORM VALIDATE-ACCOUNT-STATUS
           PERFORM VALIDATE-BALANCE-ELIGIBILITY
           PERFORM VALIDATE-ACCOUNT-TYPE.
       
       VALIDATE-ACCOUNT-STATUS.
           IF TEMP-ACCT-STATUS = 'O'
               MOVE 'Y' TO VAL-ACCOUNT-ACTIVE
           ELSE
               MOVE 'N' TO VAL-ACCOUNT-ACTIVE
           END-IF.
       
       VALIDATE-BALANCE-ELIGIBILITY.
           COMPUTE CONVERTED-BALANCE = TEMP-ACCT-CURRENT-BALANCE / 100
           IF CONVERTED-BALANCE > 0
               MOVE 'Y' TO VAL-BALANCE-ELIGIBLE
           ELSE
               MOVE 'N' TO VAL-BALANCE-ELIGIBLE
           END-IF.
       
       VALIDATE-ACCOUNT-TYPE.
           EVALUATE TEMP-ACCT-TYPE
               WHEN 'SV' WHEN 'IN'
                   MOVE 'Y' TO VAL-ACCOUNT-TYPE
               WHEN OTHER
                   MOVE 'N' TO VAL-ACCOUNT-TYPE
           END-EVALUATE.
       
       CALCULATE-INTEREST.
           COMPUTE CP-INTEREST-AMOUNT = CONVERTED-BALANCE * 
                (CP-INTEREST-RATE / 100) * 
                (CP-DAYS-SINCE-LAST-INT / CP-DAYS-IN-YEAR)
           
           IF CP-INTEREST-AMOUNT < CP-MINIMUM-INTEREST
               MOVE 0 TO CP-INTEREST-AMOUNT
           END-IF
           
           ADD CP-INTEREST-AMOUNT TO WS-TOTAL-INTEREST.
       
       DISPLAY-SUMMARY.
           DISPLAY SPACES
           DISPLAY 'PROCESSING SUMMARY'
           DISPLAY '================='
           DISPLAY 'TOTAL ACCOUNTS PROCESSED: ' WS-TOTAL-ACCOUNTS
           DISPLAY 'SUCCESSFUL CALCULATIONS: ' WS-SUCCESS-COUNT
           DISPLAY 'ERRORS ENCOUNTERED: ' WS-ERROR-COUNT
           DISPLAY 'TOTAL INTEREST CALCULATED: ' WS-TOTAL-INTEREST.
       
       CLEANUP.
           PERFORM CLOSE-FILES
           DISPLAY 'PROCESSING COMPLETED'.
       
       CLOSE-FILES.
           CLOSE ACCOUNT-FILE.
