
# STIG Remediation
# Requirement: Audit Removable Storage - Success
# Windows 11 | Windows PowerShell 5.1
#
# Enables Success auditing for the Removable Storage subcategory.
# Failure auditing is left unchanged.

$SubcategoryGuid = "{0CCE9245-69AE-11D9-BED3-505054503030}"

try {
    # Enable Success auditing for Removable Storage
    & auditpol.exe /set /subcategory:$SubcategoryGuid /success:enable

    if ($LASTEXITCODE -ne 0) {
        throw "AuditPol failed to configure Removable Storage auditing."
    }

    # Retrieve the current audit configuration
    $AuditResult = & auditpol.exe /get /subcategory:$SubcategoryGuid

    if ($LASTEXITCODE -ne 0) {
        throw "Failed to retrieve the Removable Storage audit configuration."
    }

    # Display verification results
    Write-Host "`nAudit Policy Verification:" -ForegroundColor Cyan
    $AuditResult

    # Verify Success auditing is enabled
    if ($AuditResult -match "Success") {
        Write-Host "`nSTIG remediation successful." -ForegroundColor Green
        Write-Host "Removable Storage - Success auditing is enabled."
    }
    else {
        throw "Verification failed: Success auditing is not enabled."
    }
}
catch {
    Write-Error "STIG remediation failed: $($_.Exception.Message)"
}
