
# STIG Remediation
# Registry Setting: MSAOptional = 1
# Windows 11 | Windows PowerShell 5.1

$RegistryPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
$ValueName   = "MSAOptional"
$ValueData   = 1

try {
    # Create registry key if it does not exist
    if (-not (Test-Path -Path $RegistryPath)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null
    }

    # Set the DWORD value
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
        Write-Host "`nSTIG remediation successful." -ForegroundColor Green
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
