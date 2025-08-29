#!/usr/bin/env python3

def update_account_name(account_number, new_name):
    """Update an account name in the ACCOUNT.DAT file"""
    
    # Read all accounts
    accounts = []
    try:
        with open('ACCOUNT.DAT', 'r') as f:
            for line in f:
                line = line.strip()
                if line:
                    # Parse the fixed-length record
                    acct_num = line[0:16]
                    cust_id = line[16:26]
                    acct_name = line[26:66]
                    acct_type = line[66:68]
                    acct_balance = line[68:82]
                    acct_status = line[82:83]
                    acct_date = line[83:91]
                    
                    # Update the account name if this is the target account
                    if acct_num == account_number:
                        acct_name = new_name.ljust(40)  # Ensure 40 characters
                        print(f"Updating account {account_number} name to: {new_name}")
                    
                    # Reconstruct the record
                    record = acct_num + cust_id + acct_name + acct_type + acct_balance + acct_status + acct_date
                    accounts.append(record)
    
    except FileNotFoundError:
        print("ACCOUNT.DAT file not found")
        return False
    
    # Write back all accounts
    try:
        with open('ACCOUNT.DAT', 'w') as f:
            for record in accounts:
                f.write(record + '\n')
        print("Account file updated successfully")
        return True
    except Exception as e:
        print(f"Error writing file: {e}")
        return False

if __name__ == "__main__":
    import sys
    if len(sys.argv) != 3:
        print("Usage: python update_account.py <account_number> <new_name>")
        sys.exit(1)
    
    account_number = sys.argv[1]
    new_name = sys.argv[2]
    
    if update_account_name(account_number, new_name):
        print("Update completed successfully")
    else:
        print("Update failed")
        sys.exit(1)
