#Lab 7: Background Jobs

Write-Host "Starting background job"

#Starting the job
$job = Start-Job -ScriptBlock{
    Start-Sleep 10
    "Job Completed"
}

#Checking job status
Write-Host "Checking job status"
Get-Job

#Waiting and recieving output
Start-Sleep 12

Write-Host "Receiving job output"
Receive-Job -Id $job.Id

#Cleaning up the job
Remove-Job -Id $job.Id