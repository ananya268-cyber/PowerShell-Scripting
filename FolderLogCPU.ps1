#Lab 11: Basic Automation

#Create multiple folders
$folders = "Folder1","Folder2","Folder3"

foreach($folder in $folders) {
    New-Item -Path "D:\PowerShell Scripting\culko_programs\$folder" -ItemType Directory -Force

}

#Collecting system logs
Get-WinEvent -LogName System -MaxEvents 10 | Out-File "D:\PowerShell Scripting\culko_programs\system_logs.txt"

#Monitor CPU usage

while($true) {

    $cpu = (Get-Counter '\Processor(_Total)\% Processor Time').CounterSamples.CookedValue
    if ($cpu -gt 70){
        "High CPU detected $cpu at $(Get-Date)" | Out-File "D:\PowerShell Scripting\culko_programs\cpu_log.txt"
    }

    Start-Sleep -Seconds 5
}