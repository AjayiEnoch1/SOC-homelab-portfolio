<#
.SYNOPSIS
    Exports sanitized Active Directory IAM and privileged group audit artifacts.
.NOTES
    Run on a lab Domain Controller or RSAT host. Review output before committing.
#>

param(
    [string]$OutDir = ".\audit-output"
)

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$PrivilegedGroups = @(
    "Domain Admins",
    "Enterprise Admins",
    "Schema Admins",
    "Administrators",
    "Account Operators",
    "Backup Operators"
)

$GroupReport = foreach ($Group in $PrivilegedGroups) {
    try {
        Get-ADGroupMember -Identity $Group -Recursive -ErrorAction Stop |
            Select-Object @{Name="Group";Expression={$Group}}, SamAccountName, ObjectClass
    }
    catch {
        [PSCustomObject]@{
            Group            = $Group
            SamAccountName = "N/A"
            ObjectClass      = "ErrorOrEmpty"
        }
    }
}

$GroupReport | Export-Csv -Path (Join-Path $OutDir "privileged-groups.csv") -NoTypeInformation

Get-ADUser -Filter * -Properties Enabled, LastLogonDate, PasswordNeverExpires, MemberOf |
    Select-Object SamAccountName, Enabled, PasswordNeverExpires, LastLogonDate |
    Export-Csv -Path (Join-Path $OutDir "users-summary.csv") -NoTypeInformation

Write-Host "Exported AD IAM audit files to $OutDir"
