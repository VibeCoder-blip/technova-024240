# Module 6: Security Hardening Evidence (TechNova Secure Solutions)

## 1. Standard User (opsuser)
Commands (Administrator PowerShell):
  net user opsuser * /add
  net localgroup Administrators
Status: Confirm opsuser is NOT in the Administrators group.

## 2. Password Policy (net accounts)
Commands:
  net accounts
  net accounts /minpwlen:8 /maxpwage:90
  net accounts
Target: Minimum password length 8, maximum password age 90 days.

## 3. Firewall Rules (Suspicious IP + Port 23)
Commands:
  netsh advfirewall firewall add rule name="Block 203.0.113.45" dir=in action=block remoteip=203.0.113.45
  netsh advfirewall firewall add rule name="Block TCP 23" dir=in action=block protocol=TCP localport=23
  netsh advfirewall firewall show rule name="Block 203.0.113.45"
  netsh advfirewall firewall show rule name="Block TCP 23"

## 4. File Share (TechNova_Share) & Defender Scan
Commands:
  mkdir C:\TechNova_Share
  net share
  Start-MpScan -ScanType QuickScan
  Get-MpComputerStatus | Select-Object QuickScanEndTime, AntivirusEnabled
Note: Set Advanced Sharing permissions so opsuser has Read and Admin has Full Control.

## Defender Scan Note
Windows Defender (WinDefend / MpCmdRun.exe / MSFT_MpScan) is not installed or is disabled on this host OS (HRESULT 0x80041010 / ObjectNotFound). Screenshots captured as evidence.
