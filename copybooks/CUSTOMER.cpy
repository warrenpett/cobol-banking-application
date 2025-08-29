      * CUSTOMER COPYBOOK - Customer data structures
      * This copybook defines the customer record structure used throughout
      * the banking system. It includes nested records for addresses and
      * contact information.
      
       01  CUSTOMER-RECORD.
           05  CUST-KEY.
               10  CUST-ID                    PIC X(10).
               10  CUST-TYPE                  PIC X(02).
           05  CUST-INFO.
               10  CUST-NAME.
                   15  CUST-LAST-NAME         PIC X(30).
                   15  CUST-FIRST-NAME        PIC X(20).
                   15  CUST-MIDDLE-NAME       PIC X(20).
               10  CUST-ADDRESS.
                   15  CUST-STREET-ADDR       PIC X(40).
                   15  CUST-CITY              PIC X(25).
                   15  CUST-STATE             PIC X(02).
                   15  CUST-ZIP-CODE          PIC X(10).
                   15  CUST-COUNTRY           PIC X(02).
               10  CUST-CONTACT.
                   15  CUST-PHONE             PIC X(15).
                   15  CUST-EMAIL             PIC X(50).
                   15  CUST-FAX               PIC X(15).
           05  CUST-STATUS.
               10  CUST-ACTIVE-FLAG          PIC X(01).
                   88  CUST-ACTIVE            VALUE 'Y'.
                   88  CUST-INACTIVE          VALUE 'N'.
               10  CUST-CREATE-DATE          PIC X(08).
               10  CUST-LAST-UPDATE          PIC X(08).
               10  CUST-CREDIT-RATING        PIC 9(03).
           05  CUST-ACCOUNTS.
               10  CUST-ACCOUNT-COUNT        PIC 9(03).
               10  CUST-TOTAL-BALANCE        PIC 9(12)V99.
               10  CUST-ACCOUNT-LIST         OCCURS 10 TIMES.
                   15  CUST-ACCT-NUMBER      PIC X(16).
                   15  CUST-ACCT-TYPE        PIC X(02).
                   15  CUST-ACCT-BALANCE     PIC 9(12)V99.
           05  CUST-AUDIT.
               10  CUST-CREATED-BY           PIC X(08).
               10  CUST-LAST-MODIFIED-BY     PIC X(08).
               10  CUST-VERSION              PIC 9(03).
               10  CUST-CHANGE-COUNT         PIC 9(05).
