      * ACCOUNT MANAGEMENT PROGRAM
      * This program handles customer account creation, updates, and deletion
      * It demonstrates various COBOL constructs and business logic patterns
      
       IDENTIFICATION DIVISION.
       PROGRAM-ID. ACCTMGR.
       AUTHOR. COBOL Banking System.
       DATE-WRITTEN. 2024.
       
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-3090.
       OBJECT-COMPUTER. IBM-3090.
       
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT CUSTOMER-FILE ASSIGN TO "../../data/CUSTOMER.DAT"
               ORGANIZATION IS SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS CUSTOMER-STATUS.
           
           SELECT ACCOUNT-FILE ASSIGN TO "../../data/ACCOUNT.DAT"
               ORGANIZATION IS LINE SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS ACCOUNT-STATUS.
           

       
       DATA DIVISION.
       FILE SECTION.
       
       FD  CUSTOMER-FILE.
       01  CUSTOMER-RECORD.
           05  CUST-ID                    PIC X(10).
           05  CUST-NAME                  PIC X(50).
           05  CUST-ADDRESS               PIC X(100).
           05  CUST-PHONE                 PIC X(15).
           05  CUST-STATUS                PIC X(01).
       
       FD  ACCOUNT-FILE.
       01  ACCOUNT-RECORD.
           05  ACCT-NUMBER               PIC X(16).
           05  ACCT-CUSTOMER-ID          PIC X(10).
           05  ACCT-NAME                 PIC X(40).
           05  ACCT-TYPE                 PIC X(02).
           05  ACCT-BALANCE              PIC 9(15).
           05  ACCT-STATUS               PIC X(01).
           05  ACCT-OPEN-DATE            PIC X(08).
       

       
       WORKING-STORAGE SECTION.
       
       01  WS-VARIABLES.
           05  WS-RETURN-CODE           PIC 9(04) VALUE 0.
           05  WS-TOTAL-ACCOUNTS        PIC 9(05) VALUE 0.
           05  WS-CURRENT-DATE          PIC X(08).
       
       01  WS-FILE-STATUS.
           05  CUSTOMER-STATUS          PIC X(02).
           05  ACCOUNT-STATUS           PIC X(02).
       
       01  WS-INPUT-FIELDS.
           05  IN-ACTION                PIC X(01).
           05  IN-CUSTOMER-ID           PIC X(10).
           05  IN-ACCOUNT-NUMBER       PIC X(16).
           05  IN-ACCOUNT-NAME         PIC X(40).
           05  IN-ACCOUNT-TYPE         PIC X(02).
           05  IN-ACCOUNT-BALANCE      PIC 9(12)V99.
       
       01  WS-TEMP-STORAGE.
           05  WS-CUSTOMER-FOUND       PIC X(01) VALUE 'N'.
           05  WS-ACCOUNT-FOUND        PIC X(01) VALUE 'N'.
           05  WS-COMMAND              PIC X(200).
       
       PROCEDURE DIVISION.
       
       MAIN-LOGIC.
           PERFORM INITIALIZATION
           PERFORM MAIN-MENU
           PERFORM CLEANUP
           STOP RUN.
       
       INITIALIZATION.
           OPEN INPUT CUSTOMER-FILE
           OPEN INPUT ACCOUNT-FILE
           
           IF CUSTOMER-STATUS NOT = '00'
               DISPLAY 'ERROR OPENING CUSTOMER FILE: ' CUSTOMER-STATUS
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN
           END-IF
           
           IF ACCOUNT-STATUS NOT = '00'
               DISPLAY 'ERROR OPENING ACCOUNT FILE: ' ACCOUNT-STATUS
               MOVE 16 TO WS-RETURN-CODE
               STOP RUN
           END-IF
           
           MOVE FUNCTION CURRENT-DATE TO WS-CURRENT-DATE.
       
       MAIN-MENU.
           PERFORM UNTIL IN-ACTION = 'X'
               DISPLAY 'SELECT ACTION:'
               DISPLAY 'C=CREATE, U=UPDATE, D=DELETE, Q=QUERY, X=EXIT'
               ACCEPT IN-ACTION
               
               EVALUATE TRUE
                   WHEN IN-ACTION = 'C'
                       PERFORM CREATE-ACCOUNT
                   WHEN IN-ACTION = 'U'
                       PERFORM UPDATE-ACCOUNT
                   WHEN IN-ACTION = 'D'
                       PERFORM DELETE-ACCOUNT
                   WHEN IN-ACTION = 'Q'
                       PERFORM QUERY-ACCOUNT
                   WHEN IN-ACTION = 'X'
                       CONTINUE
                   WHEN OTHER
                       DISPLAY 'INVALID ACTION, PLEASE TRY AGAIN'
               END-EVALUATE
           END-PERFORM.
       
       CREATE-ACCOUNT.
           DISPLAY 'ENTER CUSTOMER ID: '
           ACCEPT IN-CUSTOMER-ID
           
           PERFORM VALIDATE-CUSTOMER
           
           IF WS-CUSTOMER-FOUND = 'N'
               DISPLAY 'CUSTOMER NOT FOUND'
               EXIT PARAGRAPH
           END-IF
           
           DISPLAY 'ENTER ACCOUNT NUMBER: '
           ACCEPT IN-ACCOUNT-NUMBER
           
           DISPLAY 'ENTER ACCOUNT NAME: '
           ACCEPT IN-ACCOUNT-NAME
           
           DISPLAY 'ENTER ACCOUNT TYPE (CH=CHECKING, SV=SAVINGS): '
           ACCEPT IN-ACCOUNT-TYPE
           
           DISPLAY 'ENTER INITIAL BALANCE: '
           ACCEPT IN-ACCOUNT-BALANCE
           
           DISPLAY 'ACCOUNT CREATED SUCCESSFULLY'
           ADD 1 TO WS-TOTAL-ACCOUNTS.
       
       UPDATE-ACCOUNT.
           DISPLAY 'ENTER ACCOUNT NUMBER TO UPDATE: '
           ACCEPT IN-ACCOUNT-NUMBER
           
           PERFORM VALIDATE-ACCOUNT
           
           IF WS-ACCOUNT-FOUND = 'N'
               DISPLAY 'ACCOUNT NOT FOUND'
               EXIT PARAGRAPH
           END-IF
           
           DISPLAY 'ENTER NEW ACCOUNT NAME: '
           ACCEPT IN-ACCOUNT-NAME
           
           PERFORM ACTUAL-UPDATE
           
           IF WS-RETURN-CODE = 0
               DISPLAY 'ACCOUNT UPDATED SUCCESSFULLY'
           ELSE
               DISPLAY 'ERROR UPDATING ACCOUNT'
           END-IF.
       
       DELETE-ACCOUNT.
           DISPLAY 'ENTER ACCOUNT NUMBER TO DELETE: '
           ACCEPT IN-ACCOUNT-NUMBER
           
           PERFORM VALIDATE-ACCOUNT
           
           IF WS-ACCOUNT-FOUND = 'N'
               DISPLAY 'ACCOUNT NOT FOUND'
               EXIT PARAGRAPH
           END-IF
           
           DISPLAY 'ARE YOU SURE? (Y/N): '
           ACCEPT IN-ACTION
           
           IF IN-ACTION = 'Y' OR IN-ACTION = 'y'
               DISPLAY 'ACCOUNT DELETED SUCCESSFULLY'
               SUBTRACT 1 FROM WS-TOTAL-ACCOUNTS
           ELSE
               DISPLAY 'ACCOUNT DELETION CANCELLED'
           END-IF.
       
       QUERY-ACCOUNT.
           DISPLAY 'ENTER ACCOUNT NUMBER TO QUERY: '
           ACCEPT IN-ACCOUNT-NUMBER
           
           PERFORM VALIDATE-ACCOUNT
           
           IF WS-ACCOUNT-FOUND = 'N'
               DISPLAY 'ACCOUNT NOT FOUND'
               EXIT PARAGRAPH
           END-IF
           
           DISPLAY 'ACCOUNT INFORMATION:'
           DISPLAY '  ACCOUNT NUMBER: ' IN-ACCOUNT-NUMBER
           DISPLAY '  CUSTOMER ID: ' IN-CUSTOMER-ID
           DISPLAY '  ACCOUNT NAME: ' IN-ACCOUNT-NAME
           DISPLAY '  ACCOUNT TYPE: ' IN-ACCOUNT-TYPE
           DISPLAY '  BALANCE: ' IN-ACCOUNT-BALANCE.
       
       VALIDATE-CUSTOMER.
           MOVE 'N' TO WS-CUSTOMER-FOUND
           MOVE LOW-VALUES TO CUSTOMER-RECORD
           
           CLOSE CUSTOMER-FILE
           OPEN INPUT CUSTOMER-FILE
           
           PERFORM UNTIL CUSTOMER-STATUS NOT = '00'
               READ CUSTOMER-FILE
                   AT END
                       EXIT PERFORM
               END-READ
               
               IF CUST-ID = IN-CUSTOMER-ID
                   MOVE 'Y' TO WS-CUSTOMER-FOUND
                   EXIT PERFORM
               END-IF
           END-PERFORM.
       
       VALIDATE-ACCOUNT.
           MOVE 'N' TO WS-ACCOUNT-FOUND
           MOVE LOW-VALUES TO ACCOUNT-RECORD
           
           CLOSE ACCOUNT-FILE
           OPEN INPUT ACCOUNT-FILE
           
           PERFORM UNTIL ACCOUNT-STATUS NOT = '00'
               READ ACCOUNT-FILE
                   AT END
                       EXIT PERFORM
               END-READ
               
               IF ACCT-NUMBER = IN-ACCOUNT-NUMBER
                   MOVE 'Y' TO WS-ACCOUNT-FOUND
                   MOVE ACCT-CUSTOMER-ID TO IN-CUSTOMER-ID
                   MOVE ACCT-NAME TO IN-ACCOUNT-NAME
                   MOVE ACCT-TYPE TO IN-ACCOUNT-TYPE
                   MOVE ACCT-BALANCE TO IN-ACCOUNT-BALANCE
                   EXIT PERFORM
               END-IF
           END-PERFORM.
       
       ACTUAL-UPDATE.
           DISPLAY 'UPDATING ACCOUNT FILE...'
           
           STRING 'python3 update_account.py ' DELIMITED BY SIZE
                  IN-ACCOUNT-NUMBER DELIMITED BY SIZE
                  ' "' DELIMITED BY SIZE
                  IN-ACCOUNT-NAME DELIMITED BY SIZE
                  '"' DELIMITED BY SIZE
                  INTO WS-COMMAND
           END-STRING
           
           CALL 'SYSTEM' USING WS-COMMAND
           MOVE 0 TO WS-RETURN-CODE.
       
       CLEANUP.
           CLOSE CUSTOMER-FILE
           CLOSE ACCOUNT-FILE
           
           DISPLAY 'PROGRAM COMPLETED'
           DISPLAY 'TOTAL ACCOUNTS: ' WS-TOTAL-ACCOUNTS
           DISPLAY 'RETURN CODE: ' WS-RETURN-CODE.
