# DOH Application Loadout Script

This batch script automates the installation of core applications, drivers, and system configurations for **Florida Department of Health** workstations. It detects the Windows version, enables required features (like **.NET Framework 3.5**), maps a shared network drive, and performs a standardized software deployment.

## Features
- Detects **Windows 11** version (23H2 or 24H2) automatically  
- Installs required software packages:
  - Java Runtime
  - HP Universal Print Drivers
  - AutoHotKey
  - Dymo LabelWriter
  - Zebra Printer Drivers
  - Fujitsu ScanSnap
- Enables **.NET Framework 3.5** if missing (Required for ScanSnap software)
- Creates public desktop shortcuts
- Refreshes group policies and reboots upon completion
- Supports **county selection** to have various configurations, and file retrieval on LAN rather than WAN

## Usage
1. Run the script as **Administrator**.  
2. Choose your **county or site** from the numbered list.  
3. The script will:
   - Map to the appropriate application server  
   - Install software in sequence  
   - Update system policies and restart automatically  

## Notes
- Internal server paths and Active Directory references have been **sanitized**.  
- Designed for **64-bit Windows 11 systems only**.  
- Created originally by *Adam Page (2014)* and maintained by *Joshua Bee (2025)*.
