#enabled user accounts on the system

$users = Get-LocalUser

foreach ($user in $users) {
    if ($user.Enabled -eq $true) {
        Write-Output "Active User: $($user.Name)"
    }
}