# Backup script for the Staff Directory Document.
# Version 1.0
# Date 11/04/2020

try {
    # Define variables
    $user = $env:USERNAME
    $source = "C:\Users\$user\Documents"
    $destination = "D:\Backups\$user\"
    $logFile = "$destination\backup_log.txt"

    # Run robocopy to mirror directories and log results
    robocopy $source $destination /E /LOG:$logFile
}
catch {
    Write-Output "Error when running backup"
}
