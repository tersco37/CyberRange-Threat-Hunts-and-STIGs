
# STIG Remediation
# Requirement: Block Non-Domain Network Connections
# Windows 11 | Windows PowerShell 5.1
# Run as Administrator

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WcmSvc\GroupPolicy"
$ValueName = "fBlockNonDomain"
$ValueData = 1

try {
    # Create registry path if it does not exist
    if (-not (Test-Path $RegistryPath)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null
    }

    # Configure registry value
    New-ItemProperty -Path $RegistryPath `
        -Name $ValueName `
        -Value $ValueData `
        -PropertyType DWord `
        -Force `
        -ErrorAction Stop | Out-Null

    # Verify remediation
    $ActualValue = Get-ItemPropertyValue `
        -Path $RegistryPath `
        -Name $ValueName `
        -ErrorAction Stop

    if ($ActualValue -eq $ValueData) {
        Write-Host "`nSTIG remediation successful." -ForegroundColor Green
        Write-Host "Registry Path: $RegistryPath"
        Write-Host "Value Name:    $ValueName"
        Write-Host "Value Type:    REG_DWORD"
        Write-Host "Expected:      $ValueData"
        Write-Host "Actual:        $ActualValue"
    }
    else {
        throw "Verification failed. Expected $ValueData but found $ActualValue."
    }
}
catch {
    Write-Error "STIG remediation failed: $($_.Exception.Message)"
}
