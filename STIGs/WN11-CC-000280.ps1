
# STIG Remediation
# Requirement: Prompt for password when connecting to Remote Desktop
# Registry Value: fPromptForPassword = 1

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services"
$ValueName   = "fPromptForPassword"
$ValueData   = 1

try {
    # Create the registry key if it does not exist
    if (-not (Test-Path -Path $RegistryPath)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null
    }

    # Configure the DWORD registry value
    New-ItemProperty -Path $RegistryPath `
        -Name $ValueName `
        -Value $ValueData `
        -PropertyType DWord `
        -Force `
        -ErrorAction Stop | Out-Null

    # Verify the configuration
    $ActualValue = Get-ItemPropertyValue `
        -Path $RegistryPath `
        -Name $ValueName `
        -ErrorAction Stop

    if ($ActualValue -eq $ValueData) {
        Write-Host "STIG remediation successful." -ForegroundColor Green
        Write-Host "Registry Path: $RegistryPath"
        Write-Host "Value Name:   $ValueName"
        Write-Host "Type:        REG_DWORD"
        Write-Host "Value:       $ActualValue"
    }
    else {
        throw "Verification failed. Expected $ValueData but found $ActualValue."
    }
}
catch {
    Write-Error "STIG remediation failed: $($_.Exception.Message)"
}
