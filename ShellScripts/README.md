# Shell Scripts

This directory contains Bash scripts created and tested as part of the CSE103 Developer Ecosystem Portfolio.

## Scripts

| Script | Description |
|---|---|
| `script1_hello.sh` | Basic Bash introduction script |
| `script2_loops.sh` | Demonstrates loops in Bash |
| `script4_backup.sh` | Backup script from Lab 2 |
| `script5_organizer.sh` | File organizer script |
| `script6_sysreport.sh` | Generates a system report |
| `sysinfo.sh` | Displays OS, kernel, CPU, memory, disk and uptime information |
| `backup.sh` | Creates timestamped compressed backups and maintains a log |
| `calculator.sh` | Performs basic arithmetic operations |

## How to Run

Make a script executable:

    chmod +x script_name.sh

Run a script:

    ./script_name.sh

## System Information

    ./sysinfo.sh

The output is saved in `sysinfo_output.txt`.

## Backup Utility

    ./backup.sh ~/DeveloperPortfolio

Backups are stored in `~/DeveloperPortfolio_Backups/`. The `backup.log` file records backup activity.

## Calculator

    ./calculator.sh

Enter two integers and an operator (+, -, *, /). Division by zero is handled with an error message.

## Testing

The scripts were tested in Ubuntu running under WSL2. The backup utility was tested with missing input, an invalid directory and a valid project directory. The calculator was tested with multiplication and division by zero.
