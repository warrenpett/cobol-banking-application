      * ACCOUNT COPYBOOK - Account data structures
      * This copybook defines the account record structure used throughout
      * the banking system. It includes various account types and status
      * information.
      
       01  ACCOUNT-RECORD.
           05  ACCT-KEY.
               10  ACCT-NUMBER               PIC X(16).
               10  ACCT-TYPE                 PIC X(02).
                   88  ACCT-CHECKING          VALUE 'CH'.
                   88  ACCT-SAVINGS           VALUE 'SV'.
                   88  ACCT-LOAN              VALUE 'LN'.
                   88  ACCT-CREDIT            VALUE 'CR'.
                   88  ACCT-INVESTMENT        VALUE 'IN'.
           05  ACCT-INFO.
               10  ACCT-CUSTOMER-ID          PIC X(10).
               10  ACCT-NAME                 PIC X(40).
               10  ACCT-OPEN-DATE            PIC X(08).
               10  ACCT-CLOSE-DATE           PIC X(08).
               10  ACCT-STATUS               PIC X(01).
                   88  ACCT-OPEN              VALUE 'O'.
                   88  ACCT-CLOSED            VALUE 'C'.
                   88  ACCT-FROZEN            VALUE 'F'.
                   88  ACCT-DORMANT           VALUE 'D'.
           05  ACCT-BALANCE.
               10  ACCT-CURRENT-BALANCE      PIC 9(12)V99.
               10  ACCT-AVAILABLE-BALANCE    PIC 9(12)V99.
               10  ACCT-HOLD-AMOUNT          PIC 9(12)V99.
               10  ACCT-LAST-ACTIVITY        PIC X(08).
           05  ACCT-LIMITS.
               10  ACCT-DAILY-LIMIT          PIC 9(12)V99.
               10  ACCT-MONTHLY-LIMIT        PIC 9(12)V99.
               10  ACCT-OVERDRAFT-LIMIT      PIC 9(12)V99.
               10  ACCT-TRANSFER-LIMIT       PIC 9(12)V99.
           05  ACCT-RATES.
               10  ACCT-INTEREST-RATE        PIC 9(03)V9999.
               10  ACCT-ANNUAL-PERCENTAGE    PIC 9(03)V9999.
               10  ACCT-MINIMUM-BALANCE      PIC 9(12)V99.
               10  ACCT-MAINTENANCE-FEE      PIC 9(05)V99.
           05  ACCT-FEATURES.
               10  ACCT-DEBIT-CARD           PIC X(01).
                   88  ACCT-DEBIT-YES         VALUE 'Y'.
                   88  ACCT-DEBIT-NO          VALUE 'N'.
               10  ACCT-ONLINE-BANKING       PIC X(01).
                   88  ACCT-ONLINE-YES        VALUE 'Y'.
                   88  ACCT-ONLINE-NO         VALUE 'N'.
               10  ACCT-MOBILE-BANKING       PIC X(01).
                   88  ACCT-MOBILE-YES        VALUE 'Y'.
                   88  ACCT-MOBILE-NO         VALUE 'N'.
               10  ACCT-ALERTS               PIC X(01).
                   88  ACCT-ALERTS-YES        VALUE 'Y'.
                   88  ACCT-ALERTS-NO         VALUE 'N'.
           05  ACCT-AUDIT.
               10  ACCT-CREATED-BY           PIC X(08).
               10  ACCT-LAST-MODIFIED-BY     PIC X(08).
               10  ACCT-VERSION              PIC 9(03).
               10  ACCT-CHANGE-COUNT         PIC 9(05).
               10  ACCT-LAST-STATEMENT       PIC X(08).
