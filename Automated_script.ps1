#automated script

$failed = Get-EventLog -LogName Security -InstanceId 4625

if ($failed.Count -gt 0) {
    Write-Host "ALERT: Failed login attempts detected!"
}