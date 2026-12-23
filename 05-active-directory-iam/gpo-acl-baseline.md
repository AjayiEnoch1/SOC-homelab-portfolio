# GPO & ACL Baseline (`corp.lab`)

## 1. Group Policy Baseline

| GPO Name | Linked OU | Core Setting | SOC Purpose |
| :--- | :--- | :--- | :--- |
| `GPO-Password-Lockout` | Domain Root (`DC=corp,DC=lab`) | Min 14-char password; lockout after 5 failed attempts for 15 min | Slows brute-force and password-spraying attacks |
| `GPO-Audit-Logging` | Domain Root (`DC=corp,DC=lab`) | Enable Logon/Logoff, Account Management, and PowerShell Script Block logging | Ensures SIEM/SOC gets actionable telemetry |
| `GPO-Svc-Hardening` | `OU=ServiceAccounts` | Deny logon locally & via RDP | Stops stolen service credentials from interactive use |
| `GPO-Tier0-Restrictions` | `OU=Tier0` | Restrict admin logon to Tier-0 hosts only | Limits credential theft blast radius |

## 2. Shared Folder ACL Baseline (`\\fileserver\FinanceDocs`)

Use **RBAC security groups**, never individual usernames or `Everyone`.

| Principal | Share Permission | NTFS Permission | Rationale |
| :--- | :--- | :--- | :--- |
| `GG-Dept-Finance` | Change | Modify | Day-to-day department read/write access |
| `GG-SOC-Analysts` | Read | Read & Execute | Read-only review for investigations |
| `GG-Tier0-Admins` | Full Control | Full Control | Break-glass / administrative recovery |
| `Everyone` | *Removed* | *Removed* | Eliminates overly broad access |

## 3. Triage Red Flags to Watch For
- Any new or modified GPO linked to the Domain Root or `OU=Tier0`.
- `Everyone` or `Authenticated Users` suddenly granted Write/Modify on a sensitive share.
- Direct user accounts added to folder ACLs instead of a `GG-` group.
