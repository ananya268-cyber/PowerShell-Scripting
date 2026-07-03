#Lab 6: PowerShell Remoting

Write-Host "Enabling PowerShell Remoting..."
#This command configures the system to accept remote commands.
Enable-PSRemoting -Force

#Test-WSMan checks whether the target machine is reachable
Write-Host "Testing WSMan connectivity..."
#localhost is used to  test on the same machine
Test-WSMan localhost

#Execute Remote Command
Write-Host "Running remote command"
#Invoke-Command runs a script block on a remote computer
try {
    Invoke-Command -ComputerName localhost -ScriptBlock { Get-Date } -ErrorAction Stop
}
catch {
    Write-Host "Remote execution failed: $_"
}