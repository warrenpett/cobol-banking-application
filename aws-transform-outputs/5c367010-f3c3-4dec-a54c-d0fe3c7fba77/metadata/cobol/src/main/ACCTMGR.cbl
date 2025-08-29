<Summary>

<ProgramName>
<![CDATA[
ACCTMGR
]]>
</ProgramName>

<MainPurpose>
<![CDATA[
The ACCTMGR program is a customer account management system that provides comprehensive functionality for handling banking account operations. It enables users to create new customer accounts, update existing account information, delete accounts, and query account details through an interactive menu-driven interface.
]]>
</MainPurpose>

<BusinessContext>
<![CDATA[
This program operates within the banking and financial services domain as part of a COBOL Banking System. It serves as a core component of the account management workflow, allowing bank personnel to maintain customer account records and perform essential account administration tasks. The program supports the day-to-day operations of account management in a banking environment.
]]>
</BusinessContext>

<KeyFeatures>
<![CDATA[
1. Interactive Menu System: Provides a user-friendly menu interface with options for Create, Update, Delete, Query, and Exit operations
2. Account Creation: Allows creation of new customer accounts with validation of customer existence, account details entry including account number, name, type (checking or savings), and initial balance
3. Account Updates: Enables modification of existing account information with account validation and external Python script integration for actual file updates
4. Account Deletion: Provides secure account deletion functionality with confirmation prompts and account validation
5. Account Query: Offers comprehensive account information retrieval and display capabilities
6. Customer Validation: Validates customer existence before account operations through sequential file processing
7. Account Validation: Verifies account existence and retrieves account details for update, delete, and query operations
8. File Management: Handles sequential file operations for both customer and account data files with proper error handling
]]>
</KeyFeatures>

<InputOutput>
<![CDATA[
Input Tables:
N/A

Output Tables:
N/A

Input Files:
N/A

Output Files:
N/A

Miscellaneous Input:
1. User Menu Selections: Interactive input for selecting operations (Create, Update, Delete, Query, Exit) through the main menu interface
2. Customer ID Input: User-provided customer identification for account creation and validation purposes
3. Account Details Input: User-entered account information including account number, account name, account type, and initial balance for account creation and updates
4. Confirmation Input: User confirmation for account deletion operations to ensure intentional deletion

Miscellaneous Output:
1. Menu Display: Interactive menu options and prompts displayed to guide user through available operations
2. Status Messages: Success and error messages for account operations including creation, update, deletion confirmations and validation failures
3. Account Information Display: Formatted display of account details including account number, customer ID, account name, account type, and balance for query operations
4. Program Summary: Final program completion status including total accounts processed and return code information
]]>
</InputOutput>

<Integration>
<![CDATA[
This program integrates with an external Python script (update_account.py) through system calls to perform actual account file updates. The program constructs command-line parameters and executes the Python script to handle the physical file modification process. No other external systems are integrated with this program.
]]>
</Integration>



</Summary>