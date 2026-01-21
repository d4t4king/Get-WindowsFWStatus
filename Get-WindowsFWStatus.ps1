<#

    .SYNOPSIS
    Gets the FW status of the current Windows device.

#>

[CmdletBinding()]
Param(
    [parameter(Mandatory = $false,
        ValueFromPipeline = $false,
        ValueFromPipelineByPropertyName = $false,
        HelpMessage = "Specifies the profile to retrieve")]
    [string] $Profile
)

$FWProfiles = (Get-NetFirewallProfile -PolicyStore ActiveStore);
Write-Host "Windows Firewall Profile Statuses" -ForegroundColor Yellow;
$FWProfiles | ForEach-Object {
    If($_.Enabled -eq $True){
        Write-Host "The Windows Firewall $($_.Name) profile is enabled" -ForegroundColor Green
    }Else{
        Write-Host "The Windows Firewall $($_.Name) profile is disabled" -ForegroundColor Red
    }
}
