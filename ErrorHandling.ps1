#Lab 7 — Error Handling & Help System

#task11 - Try and Catch (Error/Exception Handling)

$path = Read-Host "Enter the file path"

try{
Get-Content $path -ErrorAction Stop
}
catch{
Write-Output "File not found. Please check the file path"
}