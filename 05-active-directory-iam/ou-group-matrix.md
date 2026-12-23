# OU & Group Matrix (`corp.lab`)

| OU Path | Role / Purpose | Example Group | Membership Policy |
| :--- | :--- | :--- | :--- |
| `OU=Tier0,DC=corp,DC=lab` | Domain & identity admins | `GG-Tier0-Admins` | Dedicated admin accounts only; no daily browsing |
| `OU=SOC,DC=corp,DC=lab` | Monitoring & triage | `GG-SOC-Analysts` | Read-only log/SIEM access; no Domain Admins rights |
| `OU=IT,DC=corp,DC=lab` | Helpdesk & workstation ops | `GG-IT-Helpdesk` | Scoped ticket/endpoint tasks; least privilege |
| `OU=Users,DC=corp,DC=lab` | Standard staff | `GG-Dept-Finance` | Department access via RBAC groups |
| `OU=ServiceAccounts,DC=corp,DC=lab` | Non-interactive services | `GG-Svc-Accounts` | Block interactive logon; no privileged group nesting |
