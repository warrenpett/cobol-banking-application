      * TRANSACTION COPYBOOK - Transaction data structures
      * This copybook defines the transaction record structure used throughout
      * the banking system. It includes various transaction types and
      * comprehensive audit information.
      
       01  TRANSACTION-RECORD.
           05  TRANS-KEY.
               10  TRANS-ID                  PIC X(20).
               10  TRANS-SEQUENCE            PIC 9(10).
           05  TRANS-INFO.
               10  TRANS-TYPE                PIC X(02).
                   88  TRANS-DEPOSIT          VALUE 'DP'.
                   88  TRANS-WITHDRAWAL       VALUE 'WD'.
                   88  TRANS-TRANSFER         VALUE 'TR'.
                   88  TRANS-PAYMENT          VALUE 'PM'.
                   88  TRANS-FEE              VALUE 'FE'.
                   88  TRANS-INTEREST         VALUE 'IN'.
                   88  TRANS-ADJUSTMENT       VALUE 'AD'.
               10  TRANS-STATUS              PIC X(01).
                   88  TRANS-PENDING          VALUE 'P'.
                   88  TRANS-COMPLETED        VALUE 'C'.
                   88  TRANS-FAILED           VALUE 'F'.
                   88  TRANS-CANCELLED        VALUE 'X'.
                   88  TRANS-REVERSED         VALUE 'R'.
           05  TRANS-ACCOUNTS.
               10  TRANS-FROM-ACCOUNT        PIC X(16).
               10  TRANS-TO-ACCOUNT          PIC X(16).
               10  TRANS-ACCOUNT-TYPE        PIC X(02).
           05  TRANS-AMOUNTS.
               10  TRANS-AMOUNT              PIC 9(12)V99.
               10  TRANS-FEE-AMOUNT          PIC 9(05)V99.
               10  TRANS-TAX-AMOUNT          PIC 9(05)V99.
               10  TRANS-NET-AMOUNT          PIC 9(12)V99.
           05  TRANS-DATES.
               10  TRANS-CREATE-DATE         PIC X(08).
               10  TRANS-CREATE-TIME         PIC X(06).
               10  TRANS-POST-DATE           PIC X(08).
               10  TRANS-VALUE-DATE          PIC X(08).
               10  TRANS-EFFECTIVE-DATE      PIC X(08).
           05  TRANS-DESCRIPTION.
               10  TRANS-DESCRIPTION-1      PIC X(40).
               10  TRANS-DESCRIPTION-2      PIC X(40).
               10  TRANS-REFERENCE           PIC X(20).
               10  TRANS-CHECK-NUMBER        PIC X(10).
           05  TRANS-CHANNEL.
               10  TRANS-CHANNEL-TYPE        PIC X(02).
                   88  TRANS-BRANCH           VALUE 'BR'.
                   88  TRANS-ATM              VALUE 'AT'.
                   88  TRANS-ONLINE           VALUE 'OL'.
                   88  TRANS-MOBILE           VALUE 'MB'.
                   88  TRANS-PHONE            VALUE 'PH'.
                   88  TRANS-MAIL             VALUE 'ML'.
               10  TRANS-TELLER-ID           PIC X(08).
               10  TRANS-TERMINAL-ID         PIC X(08).
           05  TRANS-BUSINESS-RULES.
               10  TRANS-OVERRIDE-FLAG       PIC X(01).
                   88  TRANS-OVERRIDE-YES     VALUE 'Y'.
                   88  TRANS-OVERRIDE-NO      VALUE 'N'.
               10  TRANS-APPROVAL-LEVEL      PIC 9(02).
               10  TRANS-APPROVED-BY         PIC X(08).
               10  TRANS-REASON-CODE         PIC X(03).
           05  TRANS-AUDIT.
               10  TRANS-CREATED-BY          PIC X(08).
               10  TRANS-LAST-MODIFIED-BY    PIC X(08).
               10  TRANS-VERSION             PIC 9(03).
               10  TRANS-CHANGE-COUNT        PIC 9(05).
               10  TRANS-IP-ADDRESS          PIC X(15).
               10  TRANS-SESSION-ID          PIC X(20).
