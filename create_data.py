#!/usr/bin/env python3

def create_account_record(acct_num, cust_id, name, acct_type, balance, status, date):
    """Create a fixed-length account record with exact field sizes"""
    # Field definitions from COBOL
    acct_num_field = acct_num.ljust(16)      # PIC X(16)
    cust_id_field = cust_id.ljust(10)        # PIC X(10)
    name_field = name.ljust(40)              # PIC X(40)
    type_field = acct_type.ljust(2)          # PIC X(02)
    # For PIC 9(12)V99, we need 12 digits + 2 decimal places = 14 total digits
    balance_field = f"{int(balance * 100):014d}"  # Convert to cents and format as 14 digits
    status_field = status.ljust(1)           # PIC X(01)
    date_field = date.ljust(8)               # PIC X(08)
    
    record = acct_num_field + cust_id_field + name_field + type_field + balance_field + status_field + date_field
    return record

def create_customer_record(cust_id, name, address, phone, status):
    """Create a fixed-length customer record with exact field sizes"""
    # Field definitions from COBOL
    cust_id_field = cust_id.ljust(10)        # PIC X(10)
    name_field = name.ljust(50)              # PIC X(50)
    address_field = address.ljust(100)       # PIC X(100)
    phone_field = phone.ljust(15)            # PIC X(15)
    status_field = status.ljust(1)           # PIC X(01)
    
    record = cust_id_field + name_field + address_field + phone_field + status_field
    return record

# Create account records
accounts = [
    ("ACCT001234567890", "CUST000001", "John Smith Checking Account", "CH", 1000.00, "O", "20240101"),
    ("ACCT001234567891", "CUST000002", "Jane Doe Savings Account", "SV", 5000.00, "O", "20240102"),
    ("ACCT001234567892", "CUST000003", "Bob Johnson Investment Account", "IN", 2500.00, "O", "20240103")
]

# Create customer records
customers = [
    ("CUST000001", "John Smith", "123 Main Street, Anytown, CA 90210, US", "555-123-4567", "Y"),
    ("CUST000002", "Jane Doe", "456 Oak Avenue, Somewhere, NY 10001, US", "555-987-6543", "Y"),
    ("CUST000003", "Bob Johnson", "789 Pine Road, Nowhere, TX 75001, US", "555-456-7890", "Y")
]

# Write account file
with open('ACCOUNT.DAT', 'w') as f:
    for account in accounts:
        record = create_account_record(*account)
        print(f"Account record length: {len(record)}")
        print(f"Field breakdown: 16+10+40+2+14+1+8 = {16+10+40+2+14+1+8}")
        f.write(record + '\n')

# Write customer file
with open('CUSTOMER.DAT', 'w') as f:
    for customer in customers:
        record = create_customer_record(*customer)
        print(f"Customer record length: {len(record)}")
        f.write(record + '\n')

print("Data files created successfully!")
print("Account record length should be 91 characters")
print("Customer record length should be 176 characters")
