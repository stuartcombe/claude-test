<#
.SYNOPSIS
    Reports uptime and last boot time for the local device.

.DESCRIPTION
    Sample script for the Claude GitHub test. Flags devices that have not
    rebooted within the threshold, which usually means patches are pending.

.PARAMETER ThresholdDays
    Number of days without a reboot before the device is flagged. Default 14.

.EXAMPLE
    .\Get-DeviceUptime.ps1 -ThresholdDays 7
#>
[CmdletBinding()]
param(
    [int]$ThresholdDays = 14
)

$os       = Get-CimInstance -ClassName Win32_OperatingSystem
$lastBoot = $os.LastBootUpTime
$uptime   = (Get-Date) - $lastBoot

$result = [PSCustomObject]@{
    ComputerName = $env:COMPUTERNAME
    LastBoot     = $lastBoot
    UptimeDays   = [math]::Round($uptime.TotalDays, 1)
    NeedsReboot  = $uptime.TotalDays -gt $ThresholdDays
}

$result

if ($result.NeedsReboot) {
    Write-Warning "$($env:COMPUTERNAME) has not rebooted in $($result.UptimeDays) days - reboot recommended."
    exit 1
}
exit 0
