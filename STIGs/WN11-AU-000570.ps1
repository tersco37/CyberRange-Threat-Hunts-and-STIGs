
# STIG Remediation
# Requirement: Object Access >> Detailed File Share - Failure
# Windows 11 | Windows PowerShell 5.1

$Subcategory = "Detailed File Share"

try {
    # Enable Failure auditing
    & auditpol.exe /set /subcategory:"$Subcategory" /failure:enable

    if ($LASTEXITCODE -ne 0) {
        throw "Failed to enable Failure auditing."
    }

    # Verify the configuration
    Write-Host "`nVerifying audit policy..." -ForegroundColor Cyan

    & auditpol.exe /get /subcategory:"$Subcategory"

    if ($LASTEXITCODE -ne 0) {
        throw "Unable to retrieve audit policy."
    }

    Write-Host "`nAudit policy command completed." -ForegroundColor Green
}
catch {
    Write-Error "STIG remediation failed: $($_.Exception.Message)"
}
