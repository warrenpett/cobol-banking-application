      * REPORT GENERATION PROGRAM
      * This program generates various banking reports including
      * account summaries, transaction reports, and customer reports.
      * It demonstrates COBOL reporting techniques including sorting,
      * grouping, and formatting.
      
       IDENTIFICATION DIVISION.
       PROGRAM-ID. REPORTGEN.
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
               
           SELECT WORK-FILE ASSIGN TO "WORK.TMP"
               ORGANIZATION IS SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS WORK-STATUS.
               
           SELECT REPORT-FILE ASSIGN TO "BANKRPT.RPT"
               ORGANIZATION IS SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS REPORT-STATUS.
       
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
       
       FD  WORK-FILE.
       01  WORK-RECORD.
           05  WR-CUSTOMER-ID                PIC X(10).
           05  WR-CUSTOMER-NAME              PIC X(70).
           05  WR-ACCOUNT-NUMBER             PIC X(16).
           05  WR-ACCOUNT-TYPE               PIC X(02).
           05  WR-ACCOUNT-BALANCE            PIC 9(12)V99.
           05  WR-TRANSACTION-COUNT          PIC 9(05).
           05  WR-TOTAL-DEPOSITS             PIC 9(12)V99.
           05  WR-TOTAL-WITHDRAWALS          PIC 9(12)V99.
           05  WR-TOTAL-TRANSFERS            PIC 9(12)V99.
           05  WR-TOTAL-FEES                 PIC 9(05)V99.
           05  WR-LAST-ACTIVITY              PIC X(08).
       
       FD  REPORT-FILE.
       01  REPORT-RECORD                     PIC X(132).
       
       WORKING-STORAGE SECTION.
       
       01  FILE-STATUS-FIELDS.
           05  CUSTOMER-STATUS               PIC X(02).
           05  ACCOUNT-STATUS                PIC X(02).
           05  TRANSACTION-STATUS            PIC X(02).
           05  WORK-STATUS                   PIC X(02).
           05  REPORT-STATUS                 PIC X(02).
       
       01  WORKING-VARIABLES.
           05  WS-CURRENT-DATE               PIC X(08).
           05  WS-CURRENT-TIME               PIC X(06).
           05  WS-PROGRAM-NAME               PIC X(08) VALUE 'REPORTGEN'.
           05  WS-RETURN-CODE                PIC 9(02) VALUE 0.
           05  WS-REPORT-TYPE                PIC X(02).
               88  WS-ACCOUNT-SUMMARY        VALUE 'AS'.
               88  WS-TRANSACTION-REPORT     VALUE 'TR'.
               88  WS-CUSTOMER-REPORT        VALUE 'CR'.
               88  WS-EXIT                   VALUE 'XX'.
           05  WS-PAGE-NUMBER                PIC 9(03) VALUE 0.
           05  WS-LINE-COUNT                 PIC 9(02) VALUE 0.
           05  WS-MAX-LINES-PER-PAGE         PIC 9(02) VALUE 60.
           05  WS-TOTAL-CUSTOMERS            PIC 9(05) VALUE 0.
           05  WS-TOTAL-ACCOUNTS             PIC 9(05) VALUE 0.
           05  WS-TOTAL-TRANSACTIONS         PIC 9(05) VALUE 0.
           05  WS-TOTAL-BALANCE              PIC 9(12)V99 VALUE 0.
       
       01  TEMPORARY-STORAGE.
           05  TEMP-CUSTOMER-RECORD.
               COPY CUSTOMER.
           05  TEMP-ACCOUNT-RECORD.
               COPY ACCOUNT.
           05  TEMP-TRANSACTION-RECORD.
               COPY TRANSACTION.
           05  TEMP-WORK-RECORD.
               COPY WORK-FILE.
       
       01  SORT-KEYS.
           05  SK-CUSTOMER-ID                PIC X(10).
           05  SK-ACCOUNT-TYPE               PIC X(02).
           05  SK-BALANCE                    PIC 9(12)V99.
           05  SK-LAST-ACTIVITY              PIC X(08).
       
       01  ACCUMULATORS.
           05  ACC-CUSTOMER-COUNT            PIC 9(05) VALUE 0.
           05  ACC-ACCOUNT-COUNT             PIC 9(05) VALUE 0.
           05  ACC-TRANSACTION-COUNT         PIC 9(05) VALUE 0.
           05  ACC-TOTAL-BALANCE             PIC 9(12)V99 VALUE 0.
           05  ACC-TOTAL-DEPOSITS            PIC 9(12)V99 VALUE 0.
           05  ACC-TOTAL-WITHDRAWALS         PIC 9(12)V99 VALUE 0.
           05  ACC-TOTAL-TRANSFERS           PIC 9(12)V99 VALUE 0.
           05  ACC-TOTAL-FEES                PIC 9(05)V99 VALUE 0.
       
       01  REPORT-HEADERS.
           05  RPT-HEADER-1.
               10  FILLER                   PIC X(20) VALUE SPACES.
               10  FILLER                   PIC X(20) VALUE 'BANKING SYSTEM'.
               10  FILLER                   PIC X(20) VALUE 'REPORTS'.
               10  FILLER                   PIC X(72) VALUE SPACES.
           05  RPT-HEADER-2.
               10  FILLER                   PIC X(20) VALUE 'DATE: '.
               10  RPT-DATE                 PIC X(08).
               10  FILLER                   PIC X(20) VALUE 'TIME: '.
               10  RPT-TIME                 PIC X(06).
               10  FILLER                   PIC X(78) VALUE SPACES.
           05  RPT-HEADER-3.
               10  FILLER                   PIC X(20) VALUE 'PAGE: '.
               10  RPT-PAGE                 PIC 9(03).
               10  FILLER                   PIC X(109) VALUE SPACES.
       
       01  ACCOUNT-SUMMARY-HEADERS.
           05  AS-HEADER-1.
               10  FILLER                   PIC X(20) VALUE SPACES.
               10  FILLER                   PIC X(20) VALUE 'ACCOUNT SUMMARY'.
               10  FILLER                   PIC X(20) VALUE 'REPORT'.
               10  FILLER                   PIC X(72) VALUE SPACES.
           05  AS-HEADER-2.
               10  FILLER                   PIC X(10) VALUE 'CUST ID'.
               10  FILLER                   PIC X(16) VALUE 'ACCOUNT NUMBER'.
               10  FILLER                   PIC X(02) VALUE 'TY'.
               10  FILLER                   PIC X(40) VALUE 'CUSTOMER NAME'.
               10  FILLER                   PIC X(12) VALUE 'BALANCE'.
               10  FILLER                   PIC X(08) VALUE 'STATUS'.
               10  FILLER                   PIC X(44) VALUE SPACES.
       
       01  TRANSACTION-REPORT-HEADERS.
           05  TR-HEADER-1.
               10  FILLER                   PIC X(20) VALUE SPACES.
               10  FILLER                   PIC X(20) VALUE 'TRANSACTION'.
               10  FILLER                   PIC X(20) VALUE 'REPORT'.
               10  FILLER                   PIC X(72) VALUE SPACES.
           05  TR-HEADER-2.
               10  FILLER                   PIC X(20) VALUE 'TRANSACTION ID'.
               10  FILLER                   PIC X(02) VALUE 'TY'.
               10  FILLER                   PIC X(16) VALUE 'FROM ACCOUNT'.
               10  FILLER                   PIC X(16) VALUE 'TO ACCOUNT'.
               10  FILLER                   PIC X(12) VALUE 'AMOUNT'.
               10  FILLER                   PIC X(08) VALUE 'STATUS'.
               10  FILLER                   PIC X(58) VALUE SPACES.
       
       01  CUSTOMER-REPORT-HEADERS.
           05  CR-HEADER-1.
               10  FILLER                   PIC X(20) VALUE SPACES.
               10  FILLER                   PIC X(20) VALUE 'CUSTOMER'.
               10  FILLER                   PIC X(20) VALUE 'REPORT'.
               10  FILLER                   PIC X(72) VALUE SPACES.
           05  CR-HEADER-2.
               10  FILLER                   PIC X(10) VALUE 'CUSTOMER ID'.
               10  FILLER                   PIC X(30) VALUE 'CUSTOMER NAME'.
               10  FILLER                   PIC X(25) VALUE 'CITY'.
               10  FILLER                   PIC X(02) VALUE 'ST'.
               10  FILLER                   PIC X(10) VALUE 'ZIP CODE'.
               10  FILLER                   PIC X(05) VALUE 'ACCTS'.
               10  FILLER                   PIC X(12) VALUE 'TOTAL BALANCE'.
               10  FILLER                   PIC X(38) VALUE SPACES.
       
       01  REPORT-FOOTERS.
           05  RPT-FOOTER-1.
               10  FILLER                   PIC X(20) VALUE 'TOTAL CUSTOMERS: '.
               10  RPT-TOTAL-CUSTOMERS      PIC 9(05).
               10  FILLER                   PIC X(20) VALUE 'TOTAL ACCOUNTS: '.
               10  RPT-TOTAL-ACCOUNTS       PIC 9(05).
               10  FILLER                   PIC X(20) VALUE 'TOTAL BALANCE: '.
               10  RPT-TOTAL-BALANCE        PIC 9(12)V99.
               10  FILLER                   PIC X(38) VALUE SPACES.
       
       PROCEDURE DIVISION.
       
       MAIN-PROGRAM.
           PERFORM INITIALIZATION
           PERFORM PROCESS-REPORTS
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
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN INPUT ACCOUNT-FILE
           IF ACCOUNT-STATUS NOT = '00'
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN INPUT TRANSACTION-FILE
           IF TRANSACTION-STATUS NOT = '00'
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN OUTPUT WORK-FILE
           IF WORK-STATUS NOT = '00'
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
           
           OPEN OUTPUT REPORT-FILE
           IF REPORT-STATUS NOT = '00'
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN.
       
       DISPLAY-HEADER.
           DISPLAY 'BANKING SYSTEM REPORT GENERATOR'
           DISPLAY '================================'
           DISPLAY 'DATE: ' WS-CURRENT-DATE
           DISPLAY 'TIME: ' WS-CURRENT-TIME
           DISPLAY SPACES.
       
       PROCESS-REPORTS.
           PERFORM UNTIL WS-EXIT
               PERFORM GET-REPORT-TYPE
               
               EVALUATE TRUE
                   WHEN WS-ACCOUNT-SUMMARY
                       PERFORM GENERATE-ACCOUNT-SUMMARY
                   WHEN WS-TRANSACTION-REPORT
                       PERFORM GENERATE-TRANSACTION-REPORT
                   WHEN WS-CUSTOMER-REPORT
                       PERFORM GENERATE-CUSTOMER-REPORT
                   WHEN WS-EXIT
                       CONTINUE
                   WHEN OTHER
                       DISPLAY 'INVALID REPORT TYPE SELECTED'
               END-EVALUATE
           END-PERFORM.
       
       GET-REPORT-TYPE.
           DISPLAY 'SELECT REPORT TYPE:'
           DISPLAY 'AS = ACCOUNT SUMMARY'
           DISPLAY 'TR = TRANSACTION REPORT'
           DISPLAY 'CR = CUSTOMER REPORT'
           DISPLAY 'XX = EXIT'
           DISPLAY 'ENTER CHOICE: '
           ACCEPT WS-REPORT-TYPE.
       
       GENERATE-ACCOUNT-SUMMARY.
           DISPLAY 'GENERATING ACCOUNT SUMMARY REPORT...'
           PERFORM INITIALIZE-REPORT
           PERFORM BUILD-ACCOUNT-WORK-FILE
           PERFORM SORT-WORK-FILE
           PERFORM WRITE-ACCOUNT-REPORT
           PERFORM DISPLAY-REPORT-SUMMARY.
       
       GENERATE-TRANSACTION-REPORT.
           DISPLAY 'GENERATING TRANSACTION REPORT...'
           PERFORM INITIALIZE-REPORT
           PERFORM BUILD-TRANSACTION-WORK-FILE
           PERFORM SORT-WORK-FILE
           PERFORM WRITE-TRANSACTION-REPORT
           PERFORM DISPLAY-REPORT-SUMMARY.
       
       GENERATE-CUSTOMER-REPORT.
           DISPLAY 'GENERATING CUSTOMER REPORT...'
           PERFORM INITIALIZE-REPORT
           PERFORM BUILD-CUSTOMER-WORK-FILE
           PERFORM SORT-WORK-FILE
           PERFORM WRITE-CUSTOMER-REPORT
           PERFORM DISPLAY-REPORT-SUMMARY.
       
       INITIALIZE-REPORT.
           MOVE 0 TO WS-PAGE-NUMBER
           MOVE 0 TO WS-LINE-COUNT
           MOVE 0 TO WS-TOTAL-CUSTOMERS
           MOVE 0 TO WS-TOTAL-ACCOUNTS
           MOVE 0 TO WS-TOTAL-TRANSACTIONS
           MOVE 0 TO WS-TOTAL-BALANCE
           MOVE 0 TO ACC-CUSTOMER-COUNT
           MOVE 0 TO ACC-ACCOUNT-COUNT
           MOVE 0 TO ACC-TRANSACTION-COUNT
           MOVE 0 TO ACC-TOTAL-BALANCE
           MOVE 0 TO ACC-TOTAL-DEPOSITS
           MOVE 0 TO ACC-TOTAL-WITHDRAWALS
           MOVE 0 TO ACC-TOTAL-TRANSFERS
           MOVE 0 TO ACC-TOTAL-FEES.
       
       BUILD-ACCOUNT-WORK-FILE.
           MOVE LOW-VALUES TO ACCT-NUMBER
           START ACCOUNT-FILE KEY >= ACCT-NUMBER
               INVALID KEY
                   CONTINUE
           END-START
           
           PERFORM UNTIL ACCOUNT-STATUS NOT = '00'
               READ ACCOUNT-FILE NEXT RECORD
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       PERFORM PROCESS-ACCOUNT-FOR-REPORT
               END-READ
           END-PERFORM.
       
       PROCESS-ACCOUNT-FOR-REPORT.
           MOVE ACCOUNT-RECORD TO TEMP-ACCOUNT-RECORD
           
           PERFORM LOOKUP-CUSTOMER-INFO
           PERFORM CALCULATE-ACCOUNT-STATISTICS
           PERFORM WRITE-WORK-RECORD
           
           ADD 1 TO WS-TOTAL-ACCOUNTS
           ADD ACCT-CURRENT-BALANCE OF TEMP-ACCOUNT-RECORD TO WS-TOTAL-BALANCE.
       
       LOOKUP-CUSTOMER-INFO.
           MOVE ACCT-CUSTOMER-ID OF TEMP-ACCOUNT-RECORD TO CUST-ID
           READ CUSTOMER-FILE
               INVALID KEY
                   MOVE SPACES TO CUST-LAST-NAME OF TEMP-CUSTOMER-RECORD
                   MOVE SPACES TO CUST-FIRST-NAME OF TEMP-CUSTOMER-RECORD
               NOT INVALID KEY
                   MOVE CUSTOMER-RECORD TO TEMP-CUSTOMER-RECORD
           END-READ.
       
       CALCULATE-ACCOUNT-STATISTICS.
           MOVE 0 TO WR-TRANSACTION-COUNT
           MOVE 0 TO WR-TOTAL-DEPOSITS
           MOVE 0 TO WR-TOTAL-WITHDRAWALS
           MOVE 0 TO WR-TOTAL-TRANSFERS
           MOVE 0 TO WR-TOTAL-FEES
           
           PERFORM COUNT-ACCOUNT-TRANSACTIONS.
       
       COUNT-ACCOUNT-TRANSACTIONS.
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
                       IF TRANS-FROM-ACCOUNT = ACCT-NUMBER OF TEMP-ACCOUNT-RECORD OR
                          TRANS-TO-ACCOUNT = ACCT-NUMBER OF TEMP-ACCOUNT-RECORD
                           ADD 1 TO WR-TRANSACTION-COUNT
                           PERFORM ACCUMULATE-TRANSACTION-AMOUNTS
                       END-IF
               END-READ
           END-PERFORM.
       
       ACCUMULATE-TRANSACTION-AMOUNTS.
           EVALUATE TRANS-TYPE
               WHEN 'DP'
                   ADD TRANS-AMOUNT TO WR-TOTAL-DEPOSITS
               WHEN 'WD'
                   ADD TRANS-AMOUNT TO WR-TOTAL-WITHDRAWALS
               WHEN 'TR'
                   ADD TRANS-AMOUNT TO WR-TOTAL-TRANSFERS
           END-EVALUATE
           
           ADD TRANS-FEE-AMOUNT TO WR-TOTAL-FEES.
       
       WRITE-WORK-RECORD.
           MOVE ACCT-CUSTOMER-ID OF TEMP-ACCOUNT-RECORD TO WR-CUSTOMER-ID
           MOVE FUNCTION CONCATENATE(
               CUST-LAST-NAME OF TEMP-CUSTOMER-RECORD, ', ',
               CUST-FIRST-NAME OF TEMP-CUSTOMER-RECORD) TO WR-CUSTOMER-NAME
           MOVE ACCT-NUMBER OF TEMP-ACCOUNT-RECORD TO WR-ACCOUNT-NUMBER
           MOVE ACCT-TYPE OF TEMP-ACCOUNT-RECORD TO WR-ACCOUNT-TYPE
           MOVE ACCT-CURRENT-BALANCE OF TEMP-ACCOUNT-RECORD TO WR-ACCOUNT-BALANCE
           MOVE ACCT-LAST-ACTIVITY OF TEMP-ACCOUNT-RECORD TO WR-LAST-ACTIVITY
           
           WRITE WORK-RECORD FROM TEMP-WORK-RECORD.
       
       BUILD-TRANSACTION-WORK-FILE.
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
                       PERFORM PROCESS-TRANSACTION-FOR-REPORT
               END-READ
           END-PERFORM.
       
       PROCESS-TRANSACTION-FOR-REPORT.
           MOVE TRANSACTION-RECORD TO TEMP-TRANSACTION-RECORD
           
           PERFORM LOOKUP-ACCOUNT-INFO
           PERFORM WRITE-TRANSACTION-WORK-RECORD
           
           ADD 1 TO WS-TOTAL-TRANSACTIONS.
       
       LOOKUP-ACCOUNT-INFO.
           IF TRANS-FROM-ACCOUNT NOT = SPACES
               MOVE TRANS-FROM-ACCOUNT TO ACCT-NUMBER
               READ ACCOUNT-FILE
                   INVALID KEY
                       CONTINUE
                   NOT INVALID KEY
                       MOVE ACCOUNT-RECORD TO TEMP-ACCOUNT-RECORD
               END-READ
           END-IF.
       
       WRITE-TRANSACTION-WORK-RECORD.
           MOVE TRANS-ID TO WR-CUSTOMER-ID
           MOVE TRANS-TYPE TO WR-ACCOUNT-TYPE
           MOVE TRANS-FROM-ACCOUNT TO WR-ACCOUNT-NUMBER
           MOVE TRANS-TO-ACCOUNT TO WR-CUSTOMER-NAME
           MOVE TRANS-AMOUNT TO WR-ACCOUNT-BALANCE
           MOVE TRANS-STATUS TO WR-LAST-ACTIVITY
           
           WRITE WORK-RECORD FROM TEMP-WORK-RECORD.
       
       BUILD-CUSTOMER-WORK-FILE.
           MOVE LOW-VALUES TO CUST-ID
           START CUSTOMER-FILE KEY >= CUST-ID
               INVALID KEY
                   CONTINUE
           END-START
           
           PERFORM UNTIL CUSTOMER-STATUS NOT = '00'
               READ CUSTOMER-FILE NEXT RECORD
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       PERFORM PROCESS-CUSTOMER-FOR-REPORT
               END-READ
           END-PERFORM.
       
       PROCESS-CUSTOMER-FOR-REPORT.
           MOVE CUSTOMER-RECORD TO TEMP-CUSTOMER-RECORD
           
           PERFORM CALCULATE-CUSTOMER-STATISTICS
           PERFORM WRITE-CUSTOMER-WORK-RECORD
           
           ADD 1 TO WS-TOTAL-CUSTOMERS.
       
       CALCULATE-CUSTOMER-STATISTICS.
           MOVE 0 TO WR-TRANSACTION-COUNT
           MOVE 0 TO WR-TOTAL-DEPOSITS
           MOVE 0 TO WR-TOTAL-WITHDRAWALS
           MOVE 0 TO WR-TOTAL-TRANSFERS
           MOVE 0 TO WR-TOTAL-FEES
           
           PERFORM COUNT-CUSTOMER-ACCOUNTS.
       
       COUNT-CUSTOMER-ACCOUNTS.
           MOVE LOW-VALUES TO ACCT-NUMBER
           START ACCOUNT-FILE KEY >= ACCT-NUMBER
               INVALID KEY
                   CONTINUE
           END-START
           
           PERFORM UNTIL ACCOUNT-STATUS NOT = '00'
               READ ACCOUNT-FILE NEXT RECORD
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       IF ACCT-CUSTOMER-ID = CUST-ID OF TEMP-CUSTOMER-RECORD
                           ADD 1 TO WR-TRANSACTION-COUNT
                           ADD ACCT-CURRENT-BALANCE TO WR-TOTAL-DEPOSITS
                       END-IF
               END-READ
           END-PERFORM.
       
       WRITE-CUSTOMER-WORK-RECORD.
           MOVE CUST-ID OF TEMP-CUSTOMER-RECORD TO WR-CUSTOMER-ID
           MOVE FUNCTION CONCATENATE(
               CUST-LAST-NAME OF TEMP-CUSTOMER-RECORD, ', ',
               CUST-FIRST-NAME OF TEMP-CUSTOMER-RECORD) TO WR-CUSTOMER-NAME
           MOVE SPACES TO WR-ACCOUNT-NUMBER
           MOVE SPACES TO WR-ACCOUNT-TYPE
           MOVE CUST-TOTAL-BALANCE OF TEMP-CUSTOMER-RECORD TO WR-ACCOUNT-BALANCE
           MOVE CUST-LAST-UPDATE OF TEMP-CUSTOMER-RECORD TO WR-LAST-ACTIVITY
           
           WRITE WORK-RECORD FROM TEMP-WORK-RECORD.
       
       SORT-WORK-FILE.
           CLOSE WORK-FILE
           OPEN INPUT WORK-FILE.
       
       WRITE-ACCOUNT-REPORT.
           PERFORM WRITE-REPORT-HEADERS
           PERFORM WRITE-ACCOUNT-SUMMARY-HEADERS
           
           PERFORM UNTIL WORK-STATUS NOT = '00'
               READ WORK-FILE
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       PERFORM WRITE-ACCOUNT-REPORT-LINE
               END-READ
           END-PERFORM
           
           PERFORM WRITE-REPORT-FOOTERS.
       
       WRITE-ACCOUNT-REPORT-LINE.
           IF WS-LINE-COUNT >= WS-MAX-LINES-PER-PAGE
               PERFORM WRITE-REPORT-HEADERS
               PERFORM WRITE-ACCOUNT-SUMMARY-HEADERS
           END-IF
           
           MOVE SPACES TO REPORT-RECORD
           MOVE WR-CUSTOMER-ID TO REPORT-RECORD(1:10)
           MOVE WR-ACCOUNT-NUMBER TO REPORT-RECORD(12:16)
           MOVE WR-ACCOUNT-TYPE TO REPORT-RECORD(29:2)
           MOVE WR-CUSTOMER-NAME TO REPORT-RECORD(32:40)
           MOVE WR-ACCOUNT-BALANCE TO REPORT-RECORD(73:12)
           MOVE 'O' TO REPORT-RECORD(86:1)
           
           WRITE REPORT-RECORD
           ADD 1 TO WS-LINE-COUNT.
       
       WRITE-TRANSACTION-REPORT.
           PERFORM WRITE-REPORT-HEADERS
           PERFORM WRITE-TRANSACTION-REPORT-HEADERS
           
           PERFORM UNTIL WORK-STATUS NOT = '00'
               READ WORK-FILE
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       PERFORM WRITE-TRANSACTION-REPORT-LINE
               END-READ
           END-PERFORM
           
           PERFORM WRITE-REPORT-FOOTERS.
       
       WRITE-TRANSACTION-REPORT-LINE.
           IF WS-LINE-COUNT >= WS-MAX-LINES-PER-PAGE
               PERFORM WRITE-REPORT-HEADERS
               PERFORM WRITE-TRANSACTION-REPORT-HEADERS
           END-IF
           
           MOVE SPACES TO REPORT-RECORD
           MOVE WR-CUSTOMER-ID TO REPORT-RECORD(1:20)
           MOVE WR-ACCOUNT-TYPE TO REPORT-RECORD(22:2)
           MOVE WR-ACCOUNT-NUMBER TO REPORT-RECORD(25:16)
           MOVE WR-CUSTOMER-NAME TO REPORT-RECORD(42:16)
           MOVE WR-ACCOUNT-BALANCE TO REPORT-RECORD(59:12)
           MOVE WR-LAST-ACTIVITY TO REPORT-RECORD(72:8)
           
           WRITE REPORT-RECORD
           ADD 1 TO WS-LINE-COUNT.
       
       WRITE-CUSTOMER-REPORT.
           PERFORM WRITE-REPORT-HEADERS
           PERFORM WRITE-CUSTOMER-REPORT-HEADERS
           
           PERFORM UNTIL WORK-STATUS NOT = '00'
               READ WORK-FILE
                   AT END
                       EXIT PERFORM
                   NOT AT END
                       PERFORM WRITE-CUSTOMER-REPORT-LINE
               END-READ
           END-PERFORM
           
           PERFORM WRITE-REPORT-FOOTERS.
       
       WRITE-CUSTOMER-REPORT-LINE.
           IF WS-LINE-COUNT >= WS-MAX-LINES-PER-PAGE
               PERFORM WRITE-REPORT-HEADERS
               PERFORM WRITE-CUSTOMER-REPORT-HEADERS
           END-IF
           
           MOVE SPACES TO REPORT-RECORD
           MOVE WR-CUSTOMER-ID TO REPORT-RECORD(1:10)
           MOVE WR-CUSTOMER-NAME TO REPORT-RECORD(12:30)
           MOVE SPACES TO REPORT-RECORD(43:25)
           MOVE SPACES TO REPORT-RECORD(69:2)
           MOVE SPACES TO REPORT-RECORD(72:10)
           MOVE WR-TRANSACTION-COUNT TO REPORT-RECORD(83:5)
           MOVE WR-ACCOUNT-BALANCE TO REPORT-RECORD(89:12)
           
           WRITE REPORT-RECORD
           ADD 1 TO WS-LINE-COUNT.
       
       WRITE-REPORT-HEADERS.
           ADD 1 TO WS-PAGE-NUMBER
           MOVE 0 TO WS-LINE-COUNT
           
           MOVE WS-CURRENT-DATE TO RPT-DATE
           MOVE WS-CURRENT-TIME TO RPT-TIME
           MOVE WS-PAGE-NUMBER TO RPT-PAGE
           
           WRITE REPORT-RECORD FROM RPT-HEADER-1
           WRITE REPORT-RECORD FROM RPT-HEADER-2
           WRITE REPORT-RECORD FROM RPT-HEADER-3
           WRITE REPORT-RECORD FROM SPACES.
       
       WRITE-ACCOUNT-SUMMARY-HEADERS.
           WRITE REPORT-RECORD FROM AS-HEADER-1
           WRITE REPORT-RECORD FROM AS-HEADER-2
           WRITE REPORT-RECORD FROM SPACES.
       
       WRITE-TRANSACTION-REPORT-HEADERS.
           WRITE REPORT-RECORD FROM TR-HEADER-1
           WRITE REPORT-RECORD FROM TR-HEADER-2
           WRITE REPORT-RECORD FROM SPACES.
       
       WRITE-CUSTOMER-REPORT-HEADERS.
           WRITE REPORT-RECORD FROM CR-HEADER-1
           WRITE REPORT-RECORD FROM CR-HEADER-2
           WRITE REPORT-RECORD FROM SPACES.
       
       WRITE-REPORT-FOOTERS.
           WRITE REPORT-RECORD FROM SPACES
           
           MOVE WS-TOTAL-CUSTOMERS TO RPT-TOTAL-CUSTOMERS
           MOVE WS-TOTAL-ACCOUNTS TO RPT-TOTAL-ACCOUNTS
           MOVE WS-TOTAL-BALANCE TO RPT-TOTAL-BALANCE
           
           WRITE REPORT-RECORD FROM RPT-FOOTER-1.
       
       DISPLAY-REPORT-SUMMARY.
           DISPLAY SPACES
           DISPLAY 'REPORT GENERATION COMPLETED'
           DISPLAY '==========================='
           DISPLAY 'TOTAL CUSTOMERS: ' WS-TOTAL-CUSTOMERS
           DISPLAY 'TOTAL ACCOUNTS: ' WS-TOTAL-ACCOUNTS
           DISPLAY 'TOTAL TRANSACTIONS: ' WS-TOTAL-TRANSACTIONS
           DISPLAY 'TOTAL BALANCE: ' WS-TOTAL-BALANCE
           DISPLAY SPACES.
       
       CLEANUP.
           PERFORM CLOSE-FILES
           PERFORM DISPLAY-SUMMARY.
       
       CLOSE-FILES.
           CLOSE CUSTOMER-FILE
           CLOSE ACCOUNT-FILE
           CLOSE TRANSACTION-FILE
           CLOSE WORK-FILE
           CLOSE REPORT-FILE.
       
       DISPLAY-SUMMARY.
           DISPLAY SPACES
           DISPLAY 'PROCESSING SUMMARY'
           DISPLAY '================='
           DISPLAY 'TOTAL CUSTOMERS: ' WS-TOTAL-CUSTOMERS
           DISPLAY 'TOTAL ACCOUNTS: ' WS-TOTAL-ACCOUNTS
           DISPLAY 'TOTAL TRANSACTIONS: ' WS-TOTAL-TRANSACTIONS
           DISPLAY 'TOTAL BALANCE: ' WS-TOTAL-BALANCE
           DISPLAY 'RETURN CODE: ' WS-RETURN-CODE.
