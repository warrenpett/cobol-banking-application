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
