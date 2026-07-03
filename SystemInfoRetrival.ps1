#Lab 9: Advanced Function

#defining a function to get system information
function Get-SystemInfo {
    [CmdletBinding()]
    param(
        [ValidateSet("CPU", "Memory", "Disk")]
        [string]$Type
    )

    #Returning the data based on the input type

    switch ($Type){
        "CPU" {
            Get-CimInstance Win32_Processor
        }
        
        "Memory" {
            Get-CimInstance Win32_OperatingSystem
        } 

        "Disk" {
            Get-CimInstance Win32_LogicalDisk
        }
    }
}

Get-SystemInfo -Type CPU