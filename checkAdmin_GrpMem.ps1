#user and privilege auditing

$admins = Get-LocalGroupMember -Group "Administrators"

foreach ($admin in $admins) {
    Write-Output "Administrator account: $($admin.Name)"
}