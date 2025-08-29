       01  INTEREST-RECORD.
           05  INT-TIMESTAMP                 PIC X(20).
           05  INT-ACCOUNT-NUMBER            PIC X(16).
           05  INT-ACCOUNT-TYPE              PIC X(02).
           05  INT-OLD-BALANCE               PIC 9(12)V99.
           05  INT-NEW-BALANCE               PIC 9(12)V99.
           05  INT-INTEREST-AMOUNT           PIC 9(12)V99.
           05  INT-DAYS-CALCULATED           PIC 9(03).
           05  INT-RATE-USED                 PIC 9(03)V9999.
           05  INT-CALCULATION-DATE          PIC X(08).
