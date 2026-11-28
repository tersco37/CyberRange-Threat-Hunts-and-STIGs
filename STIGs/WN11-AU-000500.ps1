<#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows Application event log is at least 32768 KB (32 MB).

.NOTES
    Author          : Terrance Scott
    LinkedIn        : linkedin.com/in/terrance-scott-cybersecurity
    GitHub          : https://github.com/tersco37
    Date Created    : 2026-11-28
    Last Modified   : 2026-11-28
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000500
    Documentation   : https://stigaview.com/products/win11/v2r7/WN11-AU-000500/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\STIG-ID-WN11-AU-000500).ps1 
#>

# YOUR CODE GOES HERE


# Configure Windows Application Event Log Maximum Size
# Registry: HKLM\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application
# MaxSize: 32768 KB (32 MB)

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"
$ValueName = "MaxSize"
$ValueData = 0x8000

try {
    # Create registry key if it does not exist
    if (-not (Test-Path -Path $RegistryPath)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null
    }

    # Set DWORD registry value
    New-ItemProperty -Path $RegistryPath `
        -Name $ValueName `
        -Value $ValueData `
        -PropertyType DWord `
        -Force `
        -ErrorAction Stop | Out-Null

    # Verify registry configuration
    $ConfiguredValue = Get-ItemPropertyValue `
        -Path $RegistryPath `
        -Name $ValueName `
        -ErrorAction Stop

    if ($ConfiguredValue -eq $ValueData) {
        Write-Host "SUCCESS: Application Event Log maximum size configured." -ForegroundColor Green
        Write-Host "Registry Path: $RegistryPath"
        Write-Host "Value Name: $ValueName"
        Write-Host "Value Type: DWORD"
        Write-Host "Value Data: $ConfiguredValue (32 MB)"
    }
    else {
        throw "Registry verification failed."
    }
}
catch {
    Write-Error "FAILED: $($_.Exception.Message)"
}
