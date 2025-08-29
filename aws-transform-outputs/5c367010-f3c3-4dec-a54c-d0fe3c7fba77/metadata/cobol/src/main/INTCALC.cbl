<Summary>

<ProgramName>
<![CDATA[
INTCALC
]]>
</ProgramName>

<MainPurpose>
<![CDATA[
The INTCALC program calculates interest for eligible bank accounts by reading account data from a sequential file, validating account eligibility based on status and type, computing interest amounts using predefined rates and parameters, and providing summary statistics of the processing results.
]]>
</MainPurpose>

<BusinessContext>
<![CDATA[
This program operates within the banking and financial services domain as part of the account management and interest calculation workflow. It supports the bank's periodic interest calculation process for customer accounts, ensuring that only active savings and investment accounts with positive balances receive appropriate interest calculations based on established business rules and minimum thresholds.
]]>
</BusinessContext>

<KeyFeatures>
<![CDATA[
1. Account File Processing: Reads and processes account records from a sequential data file containing customer account information
2. Account Validation: Validates accounts for interest eligibility based on account status (active), account type (savings or investment), and positive balance requirements
3. Interest Calculation: Computes interest amounts using configurable parameters including interest rate, calculation period, and minimum interest thresholds
4. Error Handling: Tracks and reports processing errors and successful calculations with comprehensive error counting
5. Summary Reporting: Provides detailed processing statistics including total accounts processed, successful calculations, errors encountered, and total interest calculated
6. File Management: Handles file operations including opening, reading, and closing of account data files with status checking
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
1. ACCOUNT.DAT file: Sequential data file containing account records with account numbers, customer IDs, names, account types, current balances, account status, and open dates used for interest calculation processing
2. System current date: Retrieved using COBOL CURRENT-DATE function to timestamp the interest calculation process

Miscellaneous Output:
1. Console display messages: Status messages, processing progress indicators, account details during processing, and final summary statistics including total accounts processed, successful calculations, errors encountered, and total interest calculated
2. Processing summary report: Comprehensive summary displaying total accounts processed, successful interest calculations, error counts, and total interest amount calculated
]]>
</InputOutput>

<Integration>
<![CDATA[
This program operates as a standalone batch processing application and does not integrate with external systems. It functions independently to process account data and calculate interest without requiring interaction with other systems or external components.
]]>
</Integration>



</Summary>