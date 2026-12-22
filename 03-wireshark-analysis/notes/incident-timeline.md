# Incident Timeline — Lab 03 Wireshark Analysis

## Scope
- **Capture Interface:** `<e.g., eth0 / vboxnet0>`
- **Duration:** `<e.g., 5 minutes>`
- **Source Host:** `<192.168.56.x>`
- **Target Host:** `<192.168.56.y>`

## Event Timeline

| Timestamp (UTC) | Protocol | Source → Destination | Observation |
|-----------------|----------|----------------------|-------------|
| `HH:MM:SS` | DNS | `src → dst` | Baseline query for legitimate domain; normal `A` record response |
| `HH:MM:SS` | DNS | `src → dst` | Burst of lookups / unusual query pattern |
| `HH:MM:SS` | TCP | `src → dst` | High volume of `SYN` packets across sequential ports |
| `HH:MM:SS` | TCP | `dst → src` | Multiple `RST` responses indicating closed ports |
| `HH:MM:SS` | HTTP | `src → dst` | `GET` / `POST` requests returning `404` or `401` |

## Analyst Assessment
- **Likely Activity:** Controlled reconnaissance / port scan + web enumeration.
- **Evidence:** Screenshot saved under `../screenshots/`.
- **Recommended Next Step:** Correlate source IP against firewall/auth logs and confirm if the host is authorized for scanning.
