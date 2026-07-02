# Backup Script

$source = "C:\Data"
$destination = "D:\Backup"

try {
    Copy-Item $source $destination -Recurse -ErrorAction Stop
    Write-Output "Backup completed successfully."
}
catch {
    Write-Output "Backup failed. Please check source or destination path."
}