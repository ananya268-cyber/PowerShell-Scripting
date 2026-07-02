#process consuming high CPU

$processes = Get-Process | Sort-Object CPU -Descending | Select-Object -First 5

foreach ($p in $processes) {
    Write-Output "Process: $($p.ProcessName) CPU Usage: $($p.CPU)"
}