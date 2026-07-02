# 1. Create an array with three items from user input and print each item

#Initialize an empty array
$myArray = @()

for ($i = 1; $i -le 3; $i++) {
    $inputItem = Read-Host "Enter item $i for the array"

    #Add the entered item to the array
    $myArray += $inputItem
}


#Display the array items entered by the user
Write-Output "You entered the following array items:"
foreach ($item in $myArray) {
    Write-Output $item
}


