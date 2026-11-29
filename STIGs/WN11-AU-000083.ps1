
# STIG: WN11-SO-000030
# Requirement: Audit Other Object Access Events - Success
# Windows 11 native audit policy configuration

$Subcategory = "Other Object Access Events"

try {
    # Enable Success auditing for the specified subcategory
    & auditpol.exe /set /subcategory:"$Subcategory" /success:enable

    if ($LASTEXITCODE -ne 0) {
        throw "AuditPol failed to configure the subcategory."
    }

    # Verify the audit policy configuration
    $AuditResult = & auditpol.exe /get /subcategory:"$Subcategory"

    Write-Host "`nAudit Policy Verification:" -ForegroundColor Cyan
    $AuditResult

    # Confirm Success auditing is enabled
    if ($AuditResult -match "Success") {
        Write-Host "`nSTIG remediation successful: Success auditing is enabled." -ForegroundColor Green
    }
    else {
        throw "Verification failed: Success auditing is not enabled."
    }
}
catch {
    Write-Error "STIG remediation failed: $($_.Exception.Message)"
}
