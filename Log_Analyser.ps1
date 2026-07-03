#Lab 9 - Task 17 - Log Analyser

#ASKING USER FOR A LOG FILE

$path = Read-Host "Enter the log file path"
$content = Get-Content $path

$errorCount = ($content | Select-String "error").Count
$failCount = ($content | Select-String "fail" ).Count
$criticalCount = ($content | Select-String "critical").Count

Write-Output "Error count: $errorCount"
Write-Output "Fail count: $failCount"
Write-Output "Critical count: $criticalCount"