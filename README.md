# VPN Connectivity & Security Checker

This tool checks VPN connectivity and security status, generating reports in both CSV and text formats.

## Features

- VPN connection status detection
- Intranet resource accessibility check
- Encryption method verification
- Report generation (CSV and text formats)
- Cross-platform support (Windows PowerShell and Python)

## Requirements

### For Python Version
- Python 3.7 or higher
- Required packages listed in `requirements.txt`

### For PowerShell Version
- Windows PowerShell 5.1 or higher

## Installation

### Python Version
1. Clone this repository
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

## Usage

### Python Version
Run the script:
```bash
python vpn_checker.py
```

### PowerShell Version
Run the script:
```powershell
.\vpn_checker.ps1
```

## Reports

Reports are generated in the `reports` directory with the following naming convention:
- CSV: `vpn_report_YYYY-MM-DD_HH-MM-SS.csv`
- Text: `vpn_report_YYYY-MM-DD_HH-MM-SS.txt`

## Note

The current implementation includes mock functions for VPN status and encryption method detection. In a production environment, these should be replaced with actual system checks.
