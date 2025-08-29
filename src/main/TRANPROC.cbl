      * TRANSACTION PROCESSING PROGRAM
      * This program handles all banking transactions including deposits,
      * withdrawals, transfers, and payments. It demonstrates complex
      * business logic and validation rules.
      
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TRANPROC.
       AUTHOR. Banking System Team.
       DATE-WRITTEN. 2024.
       
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-3090.
       OBJECT-COMPUTER. IBM-3090.
       
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT CUSTOMER-FILE ASSIGN TO "CUSTOMER.DAT"
               ORGANIZATION IS INDEXED
               ACCESS MODE IS DYNAMIC
               RECORD KEY IS CUST-ID
               FILE STATUS IS CUSTOMER-STATUS.
               
           SELECT ACCOUNT-FILE ASSIGN TO "ACCOUNT.DAT"
               ORGANIZATION IS INDEXED
               ACCESS MODE IS DYNAMIC
               RECORD KEY IS ACCT-NUMBER
               FILE STATUS IS ACCOUNT-STATUS.
               
           SELECT TRANSACTION-FILE ASSIGN TO "TRANSACTION.DAT"
               ORGANIZATION IS INDEXED
               ACCESS MODE IS DYNAMIC
               RECORD KEY IS TRANS-ID
               FILE STATUS IS TRANSACTION-STATUS.
               
           SELECT RATE-TABLE ASSIGN TO "RATES.DAT"
               ORGANIZATION IS INDEXED
               ACCESS MODE IS DYNAMIC
               RECORD KEY IS RATE-KEY
               FILE STATUS IS RATE-STATUS.
               
           SELECT ERROR-LOG ASSIGN TO "ERROR.LOG"
               ORGANIZATION IS SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS ERROR-STATUS.
       
       DATA DIVISION.
       FILE SECTION.
       
       FD  CUSTOMER-FILE.
       01  CUSTOMER-RECORD.
           COPY CUSTOMER.
       
       FD  ACCOUNT-FILE.
       01  ACCOUNT-RECORD.
           COPY ACCOUNT.
       
       FD  TRANSACTION-FILE.
       01  TRANSACTION-RECORD.
           COPY TRANSACTION.
       
       FD  RATE-TABLE.
       01  RATE-RECORD.
           05  RATE-KEY.
               10  RATE-ACCOUNT-TYPE         PIC X(02).
               10  RATE-EFFECTIVE-DATE       PIC X(08).
           05  RATE-INFO.
               10  RATE-INTEREST-RATE        PIC 9(03)V9999.
               10  RATE-ANNUAL-PERCENTAGE    PIC 9(03)V9999.
               10  RATE-MINIMUM-BALANCE      PIC 9(12)V99.
               10  RATE-MAINTENANCE-FEE      PIC 9(05)V99.
               10  RATE-OVERDRAFT-FEE        PIC 9(05)V99.
               10  RATE-TRANSFER-FEE         PIC 9(05)V99.
           05  RATE-AUDIT.
               10  RATE-CREATED-BY           PIC X(08).
               10  RATE-LAST-MODIFIED-BY     PIC X(08).
               10  RATE-VERSION              PIC 9(03).
       
       FD  ERROR-LOG.
       01  ERROR-RECORD.
           05  ERROR-TIMESTAMP               PIC X(20).
           05  ERROR-PROGRAM                 PIC X(08).
           05  ERROR-MESSAGE                 PIC X(100).
           05  ERROR-DETAILS                 PIC X(200).
       
       WORKING-STORAGE SECTION.
       
       01  FILE-STATUS-FIELDS.
           05  CUSTOMER-STATUS               PIC X(02).
           05  ACCOUNT-STATUS                PIC X(02).
           05  TRANSACTION-STATUS            PIC X(02).
           05  RATE-STATUS                   PIC X(02).
           05  ERROR-STATUS                  PIC X(02).
       
       01  WORKING-VARIABLES.
           05  WS-CURRENT-DATE               PIC X(08).
           05  WS-CURRENT-TIME               PIC X(06).
           05  WS-PROGRAM-NAME               PIC X(08) VALUE 'TRANPROC'.
           05  WS-RETURN-CODE                PIC 9(02) VALUE 0.
           05  WS-ERROR-COUNT                PIC 9(03) VALUE 0.
           05  WS-SUCCESS-COUNT              PIC 9(03) VALUE 0.
           05  WS-TOTAL-AMOUNT               PIC 9(12)V99 VALUE 0.
           05  WS-TOTAL-FEES                 PIC 9(05)V99 VALUE 0.
           05  WS-TRANSACTION-SEQUENCE      PIC 9(10) VALUE 0.
       
       01  INPUT-PARAMETERS.
           05  IN-TRANSACTION-TYPE           PIC X(02).
               88  IN-DEPOSIT                VALUE 'DP'.
               88  IN-WITHDRAWAL             VALUE 'WD'.
               88  IN-TRANSFER               VALUE 'TR'.
               88  IN-PAYMENT                VALUE 'PM'.
               88  IN-FEE                    VALUE 'FE'.
           05  IN-FROM-ACCOUNT               PIC X(16).
           05  IN-TO-ACCOUNT                 PIC X(16).
           05  IN-AMOUNT                     PIC 9(12)V99.
           05  IN-DESCRIPTION                PIC X(40).
           05  IN-REFERENCE                  PIC X(20).
           05  IN-CHECK-NUMBER               PIC X(10).
           05  IN-CHANNEL-TYPE               PIC X(02).
           05  IN-TELLER-ID                  PIC X(08).
           05  IN-TERMINAL-ID                PIC X(08).
       
       01  TEMPORARY-STORAGE.
           05  TEMP-CUSTOMER-RECORD.
               COPY CUSTOMER.
           05  TEMP-FROM-ACCOUNT-RECORD.
               COPY ACCOUNT.
           05  TEMP-TO-ACCOUNT-RECORD.
               COPY ACCOUNT.
           05  TEMP-TRANSACTION-RECORD.
               COPY TRANSACTION.
           05  TEMP-RATE-RECORD.
               COPY RATE-TABLE.
       
       01  VALIDATION-FLAGS.
           05  VAL-FROM-ACCOUNT-EXISTS      PIC X(01) VALUE 'N'.
           05  VAL-TO-ACCOUNT-EXISTS        PIC X(01) VALUE 'N'.
           05  VAL-FROM-ACCOUNT-ACTIVE      PIC X(01) VALUE 'N'.
           05  VAL-TO-ACCOUNT-ACTIVE        PIC X(01) VALUE 'N'.
           05  VAL-SUFFICIENT-FUNDS         PIC X(01) VALUE 'N'.
           05  VAL-WITHIN-LIMITS            PIC X(01) VALUE 'N'.
           05  VAL-AMOUNT-VALID             PIC X(01) VALUE 'N'.
           05  VAL-BUSINESS-RULES-OK        PIC X(01) VALUE 'N'.
       
       01  CALCULATED-FIELDS.
           05  CALC-FEE-AMOUNT              PIC 9(05)V99.
           05  CALC-TAX-AMOUNT              PIC 9(05)V99.
           05  CALC-NET-AMOUNT              PIC 9(12)V99.
           05  CALC-NEW-FROM-BALANCE        PIC 9(12)V99.
           05  CALC-NEW-TO-BALANCE          PIC 9(12)V99.
           05  CALC-DAILY-TOTAL             PIC 9(12)V99.
           05  CALC-MONTHLY-TOTAL           PIC 9(12)V99.
       
       01  BUSINESS-RULES.
           05  BR-MAX-DAILY-AMOUNT          PIC 9(12)V99 VALUE 1000000.
           05  BR-MAX-MONTHLY-AMOUNT        PIC 9(12)V99 VALUE 5000000.
           05  BR-MIN-TRANSACTION           PIC 9(05)V99 VALUE 100.
           05  BR-MAX-TRANSACTION           PIC 9(12)V99 VALUE 1000000.
           05  BR-OVERDRAFT-LIMIT           PIC 9(12)V99 VALUE 1000.
           05  BR-TRANSFER-FEE-RATE         PIC 9(03)V9999 VALUE 0.0250.
           05  BR-MAINTENANCE-FEE-RATE      PIC 9(03)V9999 VALUE 0.0100.
       
       01  ERROR-MESSAGES.
           05  ERR-MSG-01                   PIC X(80) VALUE
               'FROM ACCOUNT NOT FOUND'.
           05  ERR-MSG-02                   PIC X(80) VALUE
               'TO ACCOUNT NOT FOUND'.
           05  ERR-MSG-03                   PIC X(80) VALUE
               'INSUFFICIENT FUNDS'.
           05  ERR-MSG-04                   PIC X(80) VALUE
               'ACCOUNT IS INACTIVE'.
           05  ERR-MSG-05                   PIC X(80) VALUE
               'AMOUNT EXCEEDS DAILY LIMIT'.
           06  ERR-MSG-06                   PIC X(80) VALUE
               'AMOUNT EXCEEDS MONTHLY LIMIT'.
           05  ERR-MSG-07                   PIC X(80) VALUE
               'INVALID TRANSACTION AMOUNT'.
           05  ERR-MSG-08                   PIC X(80) VALUE
               'BUSINESS RULE VIOLATION'.
       
       01  SUCCESS-MESSAGES.
           05  SUC-MSG-01                   PIC X(80) VALUE
               'TRANSACTION PROCESSED SUCCESSFULLY'.
           05  SUC-MSG-02                   PIC X(80) VALUE
               'DEPOSIT COMPLETED'.
           05  SUC-MSG-03                   PIC X(80) VALUE
               'WITHDRAWAL COMPLETED'.
           05  SUC-MSG-04                   PIC X(80) VALUE
               'TRANSFER COMPLETED'.
           05  SUC-MSG-05                   PIC X(80) VALUE
               'PAYMENT PROCESSED'.
       
       PROCEDURE DIVISION.
       
       MAIN-PROGRAM.
           PERFORM INITIALIZATION
           PERFORM PROCESS-TRANSACTIONS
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
           OPEN INPUT CUSTOMER-FILE
           IF CUSTOMER-STATUS NOT = '00'
               PERFORM LOG-ERROR
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN I-O ACCOUNT-FILE
           IF ACCOUNT-STATUS NOT = '00'
               PERFORM LOG-ERROR
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN I-O TRANSACTION-FILE
           IF TRANSACTION-STATUS NOT = '00'
               PERFORM LOG-ERROR
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN INPUT RATE-TABLE
           IF RATE-STATUS NOT = '00'
               PERFORM LOG-ERROR
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN EXTEND ERROR-LOG
           IF ERROR-STATUS NOT = '00'
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
       
       DISPLAY-HEADER.
           DISPLAY 'TRANSACTION PROCESSING SYSTEM'
           DISPLAY '============================='
           DISPLAY 'DATE: ' WS-CURRENT-DATE
           DISPLAY 'TIME: ' WS-CURRENT-TIME
           DISPLAY SPACES.
       
       PROCESS-TRANSACTIONS.
           PERFORM UNTIL IN-TRANSACTION-TYPE = 'X'
               PERFORM GET-TRANSACTION-DETAILS
               
               IF IN-TRANSACTION-TYPE NOT = 'X'
                   PERFORM VALIDATE-TRANSACTION
                   
                   IF VAL-BUSINESS-RULES-OK = 'Y'
                       PERFORM PROCESS-TRANSACTION
                       PERFORM UPDATE-ACCOUNT-BALANCES
                       PERFORM CREATE-TRANSACTION-RECORD
                       PERFORM UPDATE-STATISTICS
                       ADD 1 TO WS-SUCCESS-COUNT
                       DISPLAY SUC-MSG-01
                   ELSE
                       PERFORM DISPLAY-VALIDATION-ERRORS
                   END-IF
               END-IF
           END-PERFORM.
       
       GET-TRANSACTION-DETAILS.
           DISPLAY 'ENTER TRANSACTION TYPE (DP/WD/TR/PM/FE/X=EXIT): '
           ACCEPT IN-TRANSACTION-TYPE
           
           IF IN-TRANSACTION-TYPE NOT = 'X'
               DISPLAY 'ENTER FROM ACCOUNT: '
               ACCEPT IN-FROM-ACCOUNT
               
               IF IN-TRANSACTION-TYPE = 'DP'
                   MOVE SPACES TO IN-FROM-ACCOUNT
               END-IF
               
               IF IN-TRANSACTION-TYPE = 'TR' OR IN-TRANSACTION-TYPE = 'PM'
                   DISPLAY 'ENTER TO ACCOUNT: '
                   ACCEPT IN-TO-ACCOUNT
               ELSE
                   MOVE SPACES TO IN-TO-ACCOUNT
               END-IF
               
               DISPLAY 'ENTER AMOUNT: '
               ACCEPT IN-AMOUNT
               
               DISPLAY 'ENTER DESCRIPTION: '
               ACCEPT IN-DESCRIPTION
               
               DISPLAY 'ENTER REFERENCE: '
               ACCEPT IN-REFERENCE
               
               DISPLAY 'ENTER CHECK NUMBER (OR PRESS ENTER): '
               ACCEPT IN-CHECK-NUMBER
               
               DISPLAY 'ENTER CHANNEL TYPE (BR/AT/OL/MB/PH/ML): '
               ACCEPT IN-CHANNEL-TYPE
               
               DISPLAY 'ENTER TELLER ID: '
               ACCEPT IN-TELLER-ID
               
               DISPLAY 'ENTER TERMINAL ID: '
               ACCEPT IN-TERMINAL-ID
           END-IF.
       
       VALIDATE-TRANSACTION.
           PERFORM VALIDATE-ACCOUNTS
           PERFORM VALIDATE-AMOUNT
           PERFORM VALIDATE-LIMITS
           PERFORM VALIDATE-BUSINESS-RULES.
       
       VALIDATE-ACCOUNTS.
           IF IN-FROM-ACCOUNT NOT = SPACES
               PERFORM VALIDATE-FROM-ACCOUNT
           END-IF
           
           IF IN-TO-ACCOUNT NOT = SPACES
               PERFORM VALIDATE-TO-ACCOUNT
           END-IF.
       
       VALIDATE-FROM-ACCOUNT.
           MOVE IN-FROM-ACCOUNT TO ACCT-NUMBER
           READ ACCOUNT-FILE
               INVALID KEY
                   MOVE 'N' TO VAL-FROM-ACCOUNT-EXISTS
               NOT INVALID KEY
                   MOVE 'Y' TO VAL-FROM-ACCOUNT-EXISTS
                   MOVE ACCOUNT-RECORD TO TEMP-FROM-ACCOUNT-RECORD
                   
                   IF ACCT-STATUS = 'O'
                       MOVE 'Y' TO VAL-FROM-ACCOUNT-ACTIVE
                   ELSE
                       MOVE 'N' TO VAL-FROM-ACCOUNT-ACTIVE
                   END-IF
           END-READ.
       
       VALIDATE-TO-ACCOUNT.
           MOVE IN-TO-ACCOUNT TO ACCT-NUMBER
           READ ACCOUNT-FILE
               INVALID KEY
                   MOVE 'N' TO VAL-TO-ACCOUNT-EXISTS
               NOT INVALID KEY
                   MOVE 'Y' TO VAL-TO-ACCOUNT-EXISTS
                   MOVE ACCOUNT-RECORD TO TEMP-TO-ACCOUNT-RECORD
                   
                   IF ACCT-STATUS = 'O'
                       MOVE 'Y' TO VAL-TO-ACCOUNT-ACTIVE
                   ELSE
                       MOVE 'N' TO VAL-TO-ACCOUNT-ACTIVE
                   END-IF
           END-READ.
       
       VALIDATE-AMOUNT.
           IF IN-AMOUNT >= BR-MIN-TRANSACTION AND
              IN-AMOUNT <= BR-MAX-TRANSACTION
               MOVE 'Y' TO VAL-AMOUNT-VALID
           ELSE
               MOVE 'N' TO VAL-AMOUNT-VALID
           END-IF.
       
       VALIDATE-LIMITS.
           PERFORM CALCULATE-DAILY-TOTAL
           PERFORM CALCULATE-MONTHLY-TOTAL
           
           IF CALC-DAILY-TOTAL + IN-AMOUNT <= BR-MAX-DAILY-AMOUNT
               MOVE 'Y' TO VAL-WITHIN-LIMITS
           ELSE
               MOVE 'N' TO VAL-WITHIN-LIMITS
           END-IF.
       
       CALCULATE-DAILY-TOTAL.
           MOVE 0 TO CALC-DAILY-TOTAL
           MOVE LOW-VALUES TO TRANS-ID
           START TRANSACTION-FILE KEY >= TRANS-ID
               INVALID KEY
                   CONTINUE
           END-START
           
           PERFORM UNTIL TRANSACTION-STATUS NOT = '00'
               READ TRANSACTION-FILE NEXT RECORD
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       IF TRANS-FROM-ACCOUNT = IN-FROM-ACCOUNT AND
                          TRANS-CREATE-DATE = WS-CURRENT-DATE
                           ADD TRANS-AMOUNT TO CALC-DAILY-TOTAL
                       END-IF
               END-READ
           END-PERFORM.
       
       CALCULATE-MONTHLY-TOTAL.
           MOVE 0 TO CALC-MONTHLY-TOTAL
           MOVE LOW-VALUES TO TRANS-ID
           START TRANSACTION-FILE KEY >= TRANS-ID
               INVALID KEY
                   CONTINUE
           END-START
           
           PERFORM UNTIL TRANSACTION-STATUS NOT = '00'
               READ TRANSACTION-FILE NEXT RECORD
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       IF TRANS-FROM-ACCOUNT = IN-FROM-ACCOUNT AND
                          TRANS-CREATE-DATE(1:6) = WS-CURRENT-DATE(1:6)
                           ADD TRANS-AMOUNT TO CALC-MONTHLY-TOTAL
                       END-IF
               END-READ
           END-PERFORM.
       
       VALIDATE-BUSINESS-RULES.
           IF VAL-AMOUNT-VALID = 'Y' AND
              VAL-WITHIN-LIMITS = 'Y'
               
               EVALUATE TRUE
                   WHEN IN-DEPOSIT
                       IF VAL-TO-ACCOUNT-EXISTS = 'Y' AND
                          VAL-TO-ACCOUNT-ACTIVE = 'Y'
                           MOVE 'Y' TO VAL-BUSINESS-RULES-OK
                       ELSE
                           MOVE 'N' TO VAL-BUSINESS-RULES-OK
                       END-IF
                   
                   WHEN IN-WITHDRAWAL
                       IF VAL-FROM-ACCOUNT-EXISTS = 'Y' AND
                          VAL-FROM-ACCOUNT-ACTIVE = 'Y'
                           PERFORM VALIDATE-SUFFICIENT-FUNDS
                           IF VAL-SUFFICIENT-FUNDS = 'Y'
                               MOVE 'Y' TO VAL-BUSINESS-RULES-OK
                           ELSE
                               MOVE 'N' TO VAL-BUSINESS-RULES-OK
                           END-IF
                       ELSE
                           MOVE 'N' TO VAL-BUSINESS-RULES-OK
                       END-IF
                   
                   WHEN IN-TRANSFER OR IN-PAYMENT
                       IF VAL-FROM-ACCOUNT-EXISTS = 'Y' AND
                          VAL-FROM-ACCOUNT-ACTIVE = 'Y' AND
                          VAL-TO-ACCOUNT-EXISTS = 'Y' AND
                          VAL-TO-ACCOUNT-ACTIVE = 'Y'
                           PERFORM VALIDATE-SUFFICIENT-FUNDS
                           IF VAL-SUFFICIENT-FUNDS = 'Y'
                               MOVE 'Y' TO VAL-BUSINESS-RULES-OK
                           ELSE
                               MOVE 'N' TO VAL-BUSINESS-RULES-OK
                           END-IF
                       ELSE
                           MOVE 'N' TO VAL-BUSINESS-RULES-OK
                       END-IF
                   
                   WHEN OTHER
                       MOVE 'N' TO VAL-BUSINESS-RULES-OK
               END-EVALUATE
           ELSE
               MOVE 'N' TO VAL-BUSINESS-RULES-OK
           END-IF.
       
       VALIDATE-SUFFICIENT-FUNDS.
           IF ACCT-AVAILABLE-BALANCE OF TEMP-FROM-ACCOUNT-RECORD >= IN-AMOUNT
               MOVE 'Y' TO VAL-SUFFICIENT-FUNDS
           ELSE
               MOVE 'N' TO VAL-SUFFICIENT-FUNDS
           END-IF.
       
       PROCESS-TRANSACTION.
           PERFORM CALCULATE-FEES
           PERFORM CALCULATE-NET-AMOUNT
           PERFORM UPDATE-BALANCES.
       
       CALCULATE-FEES.
           MOVE 0 TO CALC-FEE-AMOUNT
           MOVE 0 TO CALC-TAX-AMOUNT
           
           EVALUATE IN-TRANSACTION-TYPE
               WHEN IN-TRANSFER
                   COMPUTE CALC-FEE-AMOUNT = IN-AMOUNT * BR-TRANSFER-FEE-RATE
               WHEN IN-WITHDRAWAL
                   IF ACCT-CURRENT-BALANCE OF TEMP-FROM-ACCOUNT-RECORD < 0
                       MOVE BR-OVERDRAFT-LIMIT TO CALC-FEE-AMOUNT
                   END-IF
               WHEN OTHER
                   CONTINUE
           END-EVALUATE.
       
       CALCULATE-NET-AMOUNT.
           COMPUTE CALC-NET-AMOUNT = IN-AMOUNT + CALC-FEE-AMOUNT + CALC-TAX-AMOUNT.
       
       UPDATE-BALANCES.
           EVALUATE IN-TRANSACTION-TYPE
               WHEN IN-DEPOSIT
                   ADD IN-AMOUNT TO ACCT-CURRENT-BALANCE OF TEMP-TO-ACCOUNT-RECORD
                   ADD IN-AMOUNT TO ACCT-AVAILABLE-BALANCE OF TEMP-TO-ACCOUNT-RECORD
                   MOVE WS-CURRENT-DATE TO ACCT-LAST-ACTIVITY OF TEMP-TO-ACCOUNT-RECORD
               
               WHEN IN-WITHDRAWAL
                   SUBTRACT CALC-NET-AMOUNT FROM ACCT-CURRENT-BALANCE OF TEMP-FROM-ACCOUNT-RECORD
                   SUBTRACT CALC-NET-AMOUNT FROM ACCT-AVAILABLE-BALANCE OF TEMP-FROM-ACCOUNT-RECORD
                   MOVE WS-CURRENT-DATE TO ACCT-LAST-ACTIVITY OF TEMP-FROM-ACCOUNT-RECORD
               
               WHEN IN-TRANSFER OR IN-PAYMENT
                   SUBTRACT CALC-NET-AMOUNT FROM ACCT-CURRENT-BALANCE OF TEMP-FROM-ACCOUNT-RECORD
                   SUBTRACT CALC-NET-AMOUNT FROM ACCT-AVAILABLE-BALANCE OF TEMP-FROM-ACCOUNT-RECORD
                   ADD IN-AMOUNT TO ACCT-CURRENT-BALANCE OF TEMP-TO-ACCOUNT-RECORD
                   ADD IN-AMOUNT TO ACCT-AVAILABLE-BALANCE OF TEMP-TO-ACCOUNT-RECORD
                   MOVE WS-CURRENT-DATE TO ACCT-LAST-ACTIVITY OF TEMP-FROM-ACCOUNT-RECORD
                   MOVE WS-CURRENT-DATE TO ACCT-LAST-ACTIVITY OF TEMP-TO-ACCOUNT-RECORD
           END-EVALUATE.
       
       UPDATE-ACCOUNT-BALANCES.
           IF IN-FROM-ACCOUNT NOT = SPACES
               PERFORM UPDATE-FROM-ACCOUNT
           END-IF
           
           IF IN-TO-ACCOUNT NOT = SPACES
               PERFORM UPDATE-TO-ACCOUNT
           END-IF.
       
       UPDATE-FROM-ACCOUNT.
           ADD 1 TO ACCT-VERSION OF TEMP-FROM-ACCOUNT-RECORD
           ADD 1 TO ACCT-CHANGE-COUNT OF TEMP-FROM-ACCOUNT-RECORD
           MOVE WS-PROGRAM-NAME TO ACCT-LAST-MODIFIED-BY OF TEMP-FROM-ACCOUNT-RECORD
           
           REWRITE ACCOUNT-RECORD FROM TEMP-FROM-ACCOUNT-RECORD
           IF ACCOUNT-STATUS NOT = '00'
               PERFORM LOG-ERROR
               DISPLAY 'ERROR UPDATING FROM ACCOUNT'
           END-IF.
       
       UPDATE-TO-ACCOUNT.
           ADD 1 TO ACCT-VERSION OF TEMP-TO-ACCOUNT-RECORD
           ADD 1 TO ACCT-CHANGE-COUNT OF TEMP-TO-ACCOUNT-RECORD
           MOVE WS-PROGRAM-NAME TO ACCT-LAST-MODIFIED-BY OF TEMP-TO-ACCOUNT-RECORD
           
           REWRITE ACCOUNT-RECORD FROM TEMP-TO-ACCOUNT-RECORD
           IF ACCOUNT-STATUS NOT = '00'
               PERFORM LOG-ERROR
               DISPLAY 'ERROR UPDATING TO ACCOUNT'
           END-IF.
       
       CREATE-TRANSACTION-RECORD.
           ADD 1 TO WS-TRANSACTION-SEQUENCE
           
           MOVE SPACES TO TEMP-TRANSACTION-RECORD
           MOVE FUNCTION CONCATENATE('TXN', FUNCTION RANDOM) TO TRANS-ID
           MOVE WS-TRANSACTION-SEQUENCE TO TRANS-SEQUENCE
           MOVE IN-TRANSACTION-TYPE TO TRANS-TYPE
           MOVE 'C' TO TRANS-STATUS
           MOVE IN-FROM-ACCOUNT TO TRANS-FROM-ACCOUNT
           MOVE IN-TO-ACCOUNT TO TRANS-TO-ACCOUNT
           
           IF IN-FROM-ACCOUNT NOT = SPACES
               MOVE ACCT-TYPE OF TEMP-FROM-ACCOUNT-RECORD TO TRANS-ACCOUNT-TYPE
           ELSE
               MOVE ACCT-TYPE OF TEMP-TO-ACCOUNT-RECORD TO TRANS-ACCOUNT-TYPE
           END-IF
           
           MOVE IN-AMOUNT TO TRANS-AMOUNT
           MOVE CALC-FEE-AMOUNT TO TRANS-FEE-AMOUNT
           MOVE CALC-TAX-AMOUNT TO TRANS-TAX-AMOUNT
           MOVE CALC-NET-AMOUNT TO TRANS-NET-AMOUNT
           MOVE WS-CURRENT-DATE TO TRANS-CREATE-DATE
           MOVE WS-CURRENT-TIME TO TRANS-CREATE-TIME
           MOVE WS-CURRENT-DATE TO TRANS-POST-DATE
           MOVE WS-CURRENT-DATE TO TRANS-VALUE-DATE
           MOVE WS-CURRENT-DATE TO TRANS-EFFECTIVE-DATE
           MOVE IN-DESCRIPTION TO TRANS-DESCRIPTION-1
           MOVE SPACES TO TRANS-DESCRIPTION-2
           MOVE IN-REFERENCE TO TRANS-REFERENCE
           MOVE IN-CHECK-NUMBER TO TRANS-CHECK-NUMBER
           MOVE IN-CHANNEL-TYPE TO TRANS-CHANNEL-TYPE
           MOVE IN-TELLER-ID TO TRANS-TELLER-ID
           MOVE IN-TERMINAL-ID TO TRANS-TERMINAL-ID
           MOVE 'N' TO TRANS-OVERRIDE-FLAG
           MOVE 1 TO TRANS-APPROVAL-LEVEL
           MOVE WS-PROGRAM-NAME TO TRANS-APPROVED-BY
           MOVE '000' TO TRANS-REASON-CODE
           MOVE WS-PROGRAM-NAME TO TRANS-CREATED-BY
           MOVE WS-PROGRAM-NAME TO TRANS-LAST-MODIFIED-BY
           MOVE 1 TO TRANS-VERSION
           MOVE 0 TO TRANS-CHANGE-COUNT
           MOVE SPACES TO TRANS-IP-ADDRESS
           MOVE SPACES TO TRANS-SESSION-ID
           
           WRITE TRANSACTION-RECORD FROM TEMP-TRANSACTION-RECORD
           IF TRANSACTION-STATUS NOT = '00'
               PERFORM LOG-ERROR
               DISPLAY 'ERROR WRITING TRANSACTION RECORD'
           END-IF.
       
       UPDATE-STATISTICS.
           ADD IN-AMOUNT TO WS-TOTAL-AMOUNT
           ADD CALC-FEE-AMOUNT TO WS-TOTAL-FEES.
       
       DISPLAY-VALIDATION-ERRORS.
           IF VAL-FROM-ACCOUNT-EXISTS = 'N' AND IN-FROM-ACCOUNT NOT = SPACES
               DISPLAY ERR-MSG-01
           END-IF
           
           IF VAL-TO-ACCOUNT-EXISTS = 'N' AND IN-TO-ACCOUNT NOT = SPACES
               DISPLAY ERR-MSG-02
           END-IF
           
           IF VAL-SUFFICIENT-FUNDS = 'N'
               DISPLAY ERR-MSG-03
           END-IF
           
           IF VAL-FROM-ACCOUNT-ACTIVE = 'N' OR VAL-TO-ACCOUNT-ACTIVE = 'N'
               DISPLAY ERR-MSG-04
           END-IF
           
           IF VAL-WITHIN-LIMITS = 'N'
               DISPLAY ERR-MSG-05
           END-IF
           
           IF VAL-AMOUNT-VALID = 'N'
               DISPLAY ERR-MSG-07
           END-IF
           
           IF VAL-BUSINESS-RULES-OK = 'N'
               DISPLAY ERR-MSG-08
           END-IF.
       
       LOG-ERROR.
           ADD 1 TO WS-ERROR-COUNT
           MOVE FUNCTION CONCATENATE(WS-CURRENT-DATE, ' ', WS-CURRENT-TIME) 
                TO ERROR-TIMESTAMP
           MOVE WS-PROGRAM-NAME TO ERROR-PROGRAM
           MOVE 'ERROR OCCURRED DURING TRANSACTION PROCESSING' TO ERROR-MESSAGE
           MOVE 'FILE STATUS: ' TO ERROR-DETAILS
           
           EVALUATE TRUE
               WHEN CUSTOMER-STATUS NOT = '00'
                   MOVE FUNCTION CONCATENATE(ERROR-DETAILS, 'CUSTOMER: ', CUSTOMER-STATUS)
                        TO ERROR-DETAILS
               WHEN ACCOUNT-STATUS NOT = '00'
                   MOVE FUNCTION CONCATENATE(ERROR-DETAILS, 'ACCOUNT: ', ACCOUNT-STATUS)
                        TO ERROR-DETAILS
               WHEN TRANSACTION-STATUS NOT = '00'
                   MOVE FUNCTION CONCATENATE(ERROR-DETAILS, 'TRANSACTION: ', TRANSACTION-STATUS)
                        TO ERROR-DETAILS
               WHEN OTHER
                   MOVE FUNCTION CONCATENATE(ERROR-DETAILS, 'UNKNOWN ERROR')
                        TO ERROR-DETAILS
           END-EVALUATE
           
           WRITE ERROR-RECORD.
       
       CLEANUP.
           PERFORM CLOSE-FILES
           PERFORM DISPLAY-SUMMARY.
       
       CLOSE-FILES.
           CLOSE CUSTOMER-FILE
           CLOSE ACCOUNT-FILE
           CLOSE TRANSACTION-FILE
           CLOSE RATE-TABLE
           CLOSE ERROR-LOG.
       
       DISPLAY-SUMMARY.
           DISPLAY SPACES
           DISPLAY 'TRANSACTION PROCESSING SUMMARY'
           DISPLAY '================================'
           DISPLAY 'SUCCESS COUNT: ' WS-SUCCESS-COUNT
           DISPLAY 'ERROR COUNT: ' WS-ERROR-COUNT
           DISPLAY 'TOTAL AMOUNT: ' WS-TOTAL-AMOUNT
           DISPLAY 'TOTAL FEES: ' WS-TOTAL-FEES
           DISPLAY 'RETURN CODE: ' WS-RETURN-CODE.
