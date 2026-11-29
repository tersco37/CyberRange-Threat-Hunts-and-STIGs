# STIG: WN11-CC-000366
# Requirement: Prevent Windows apps from being activated by voice.
# Value 2 = Force Deny

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy"
$ValueName   = "LetAppsActivateWithVoice"
$ValueData   = 2

try {
    # Create the registry key if it does not exist
    if (-not (Test-Path $RegistryPath)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null
    }

    # Set the registry value as a DWORD
    New-ItemProperty -Path $RegistryPath `
        -Name $ValueName `
        -Value $ValueData `
        -PropertyType DWord `
        -Force `
        -ErrorAction Stop | Out-Null

    # Verify the configured value
    $ActualValue = Get-ItemPropertyValue `
        -Path $RegistryPath `
        -Name $ValueName `
        -ErrorAction Stop

    if ($ActualValue -eq $ValueData) {
        Write-Host "STIG remediation successful." -ForegroundColor Green
        Write-Host "Registry Path: $RegistryPath"
        Write-Host "Value Name:   $ValueName"
        Write-Host "Type:        REG_DWORD"
        Write-Host "Value:       $ActualValue (Force Deny)"
    }
    else {
        throw "Verification failed. Expected $ValueData but found $ActualValue."
    }
}
catch {
    Write-Error "STIG remediation failed: $($_.Exception.Message)"
}
