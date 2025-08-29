# COBOL Banking System - Migration Test Project

This is an intermediate complexity COBOL project designed to test migration tools and techniques for converting COBOL code to other programming languages.

## Project Overview

The project implements a simplified banking system with the following components:
- Customer account management
- Transaction processing
- Interest calculations
- Report generation
- Data validation and error handling

## Project Structure

```
cobol/
├── src/                    # Source COBOL programs
│   ├── main/              # Main business logic programs
│   ├── utils/             # Utility and helper programs
│   └── reports/           # Report generation programs
├── data/                  # Sample data files
├── copybooks/             # COBOL copybooks (data definitions)
├── jcl/                   # Job Control Language scripts
├── docs/                  # Documentation
└── tests/                 # Test scenarios
```

## Programs

### Main Programs
1. **ACCTMGR.cbl** - Account management (create, update, delete accounts)
2. **TRANPROC.cbl** - Transaction processing (deposits, withdrawals, transfers)
3. **INTCALC.cbl** - Interest calculation and posting
4. **REPORTGEN.cbl** - Report generation for various banking reports

### Utility Programs
1. **DATAVAL.cbl** - Data validation utilities
2. **ERRORHDL.cbl** - Error handling and logging
3. **FILEOPS.cbl** - File operation utilities

### Report Programs
1. **ACCTRPT.cbl** - Account summary reports
2. **TRANRPT.cbl** - Transaction history reports
3. **INTRPT.cbl** - Interest calculation reports

## Data Structures

- Customer records with multiple address types
- Account records with various account types
- Transaction records with audit trails
- Interest rate tables
- Error log records

## Complexity Features

This project includes several features that make it suitable for testing migration tools:

- **Multiple file formats**: Sequential, indexed, and relative files
- **Complex data structures**: Nested records, arrays, and tables
- **Business logic**: Interest calculations, validation rules, and business workflows
- **Error handling**: Comprehensive error handling with logging
- **Report generation**: Multiple report formats and calculations
- **Data relationships**: Foreign key relationships between entities
- **Performance considerations**: Efficient file access patterns

## Migration Challenges

This project will test migration tools' ability to handle:

1. **COBOL-specific constructs**: PERFORM loops, EVALUATE statements, file operations
2. **Data file handling**: Sequential, indexed, and relative file access
3. **Business logic translation**: Complex calculations and business rules
4. **Data structure mapping**: Converting COBOL record structures to target language
5. **Error handling patterns**: COBOL error handling to exception handling
6. **Report generation**: Converting COBOL report logic to modern reporting

## Running the Project

### Prerequisites
- COBOL compiler (GnuCOBOL, Micro Focus, IBM Enterprise COBOL)
- JCL support (for mainframe environments)

### Compilation
```bash
# Using GnuCOBOL
cobc -x ACCTMGR.cbl -o ACCTMGR
cobc -x TRANPROC.cbl -o TRANPROC
# ... etc
```

### Execution
```bash
./ACCTMGR
./TRANPROC
# ... etc
```

## Testing Migration

To test migration tools:

1. **Analyze the codebase** for COBOL-specific patterns
2. **Map data structures** to target language equivalents
3. **Convert business logic** while preserving functionality
4. **Test data file handling** in the target language
5. **Verify business rules** are correctly translated
6. **Performance testing** to ensure efficiency is maintained

## Notes

- This project uses standard COBOL syntax compatible with most compilers
- File operations are designed to work with both mainframe and PC environments
- Business logic is realistic but simplified for demonstration purposes
- Error handling follows COBOL best practices
- Data structures are designed to be representative of real banking systems
