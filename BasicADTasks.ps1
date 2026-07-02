#Lab 5: Basic AD Tasks(Simulated using local users)

Write-Host "Creating test users"

#creating three test user
$password = ConvertTo-SecureString "Pass@123" -AsPlainText -Force

#creating 3 local users
New-LocalUser -Name "TestUser1" -Password $password -FullName "Test User 1"
New-LocalUser -Name "TestUser2" -Password $password -FullName "Test User 2"
New-LocalUser -Name "TestUser3" -Password $password -FullName "Test User 3"

Write-Host "Users created successfully."

#add users to a group
Write-Host "Adding users to group"
Add-LocalGroupMember -Group "Users" -Member "TestUser1","TestUser2","TestUser3"

#List all the users
Write-Host "Listing all local users"
Get-LocalUser

#Disable one user - the third user
Write-Host "Disabling TestUser3..."
Disable-LocalUser -Name "TestUser3"

Write-Host "Lab-5 completed"