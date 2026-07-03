#log monitoring script(failed logins)

$failedLogins = Get-EventLog -LogName Security -InstanceId 4625

foreach ($event in $failedLogins) {
    Write-Output "Failed login detected at $($event.TimeGenerated)"
}