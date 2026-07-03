# Lab 12: Simple Deployment

# Define paths
$source = "D:\PowerShell Scripting\culko_programs\sample.txt"
$destination = "\\localhost\C$\Temp\sample.txt"

# Create sample file if it doesn't exist
if (!(Test-Path $source)) {
    "This is a sample file" | Out-File $source
}

# Ensure destination folder exists
$destFolder = "\\localhost\C$\Temp"
if (!(Test-Path $destFolder)) {
    New-Item -Path $destFolder -ItemType Directory -Force
}

# Copy file
Copy-Item -Path $source -Destination $destination -Force

# Restart service
$service = "wuauserv"

try {
    Restart-Service -Name $service -ErrorAction Stop
    "Deployment successful at $(Get-Date)" | Out-File "D:\PowerShell Scripting\culko_programs\deploy_log.txt" -Append
}
catch {
    "Deployment failed: $_" | Out-File "D:\PowerShell Scripting\culko_programs\deploy_log.txt" -Append
}