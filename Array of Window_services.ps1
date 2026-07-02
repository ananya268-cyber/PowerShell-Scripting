#Array of Windows Services

#Array of service names
$services = @("wuauserv","WinDefend","Spooler","Dhcp","EventLog")

#using foreach loop thru each service
foreach ($service in $services){

$s = Get-Service $service

Write-Output "Service Name: $($s.Name)"
Write-Output "status: $($s.Status)"

}