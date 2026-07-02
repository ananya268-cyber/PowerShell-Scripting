#This is an age check script

#asking a user for age
$age = Read-Host "Enter your age"

#Converting age (the input that I took) to Number
$age = [int]$age

#checking condition
if ($age -lt 18){
Write-Output "You are a minor"
}
else{
Write-Output "You are an Adult"
}