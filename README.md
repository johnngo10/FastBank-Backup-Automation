# FastBank IT Department: Backup Automation & Policy

## 📋 Overview
This project focuses on automating data protection for the FastBank IT Department. It includes a custom **PowerShell backup script** and a standardized **implementation framework** using Windows Task Scheduler to ensure data integrity across the organization.

## 🛠️ Technical Components
*   **Automation:** PowerShell script utilizing `robocopy` for efficient, mirrored file transfers.
*   **Scheduling:** Windows Task Scheduler integration for daily automated execution.
*   **Security:** High-privilege execution policy to ensure backups run regardless of user login status.

---

## 🚀 The Backup Script
The script targets the user's `Documents` folder and mirrors it to a dedicated backup drive, generating a log file for audit purposes.

```powershell
# Backup script for the Staff Directory Document.
# Version 1.0
try {
    $user = $env:USERNAME
    $source = "C:\Users\$user\Documents"
    $destination = "D:\Backups\$user\"
    $logFile = "$destination\backup_log.txt"

    # Execute robocopy with /E (subdirectories) and /LOG (output log)
    robocopy $source $destination /E /LOG:$logFile
}
catch {
    Write-Output "Error when running backup"
}
