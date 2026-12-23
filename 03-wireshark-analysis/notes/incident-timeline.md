# Incident Timeline — Lab 03 Wireshark Analysis

## Scope
- **Capture File:** `wireshark_eth0HOHT03.pcapng`
- **Capture Interface:** `eth0` (Kali Linux VirtualBox NAT)
- **Date:** December 22, 2026
- **Total Packets Captured:** 54 (0% dropped)
- **Source Host:** `10.0.2.15` (IPv4) / `fd17:625c:f037:2:bc1d:1d6e:ba9:4fad` (IPv6)
- **DNS Server:** `192.168.43.71`

## Event Timeline

### 1. DNS Triage (`dns.flags.rcode == 3 || dns.qry.name contains "google"`)
*Note: DNS timestamps are recorded as relative seconds since capture start.*

| Packet No. | Relative Time (s) | Protocol | Source → Destination | Observation |
| :--- | :--- | :--- | :--- | :--- |
| **6** | `85.096003671` | DNS | `10.0.2.15 → 192.168.43.71` | Baseline `A` record query for `google.com` |
| **7** | `85.500114766` | DNS | `192.168.43.71 → 10.0.2.15` | Normal response returning `172.217.22.46` |
| **9** | `202.583222918` | DNS | `192.168.43.71 → 10.0.2.15` | `NXDOMAIN` (`No such name`) response for `this-domain-does-not-exist-soc-lab.test` |


### 2. TCP SYN Activity (`tcp.flags.syn == 1 && tcp.flags.ack == 0`)

| Packet No. | Timestamp (UTC) | Source IP | Destination IP | Observation |
| :--- | :--- | :--- | :--- | :--- |
| **15** | `2026-12-22 19:01:21.629038186` | `fd17:625c:f037:2:bc1d:1d6e:ba9:4fad` | `2606:4700:10::ac42:...` | TCP `41210 → 80 [SYN]` |
| **17** | `2026-12-22 19:01:21.646929990` | `fd17:625c:f037:2:bc...` | `2606:4700:10::6814:...` | TCP `45814 → 80 [SYN]` |
| **20** | `2026-12-22 19:01:21.685151185` | `10.0.2.15` | `172.66.147.243` | TCP `47168 → 80 [SYN]` |
| **37** | `2026-12-22 19:02:52.457749219` | `fd17:625c:f037:2:bc...` | `2606:4700:10::6814:...` | TCP `35004 → 80 [SYN]` |
| **39** | `2026-12-22 19:02:52.459187977` | `10.0.2.15` | `104.20.23.154` | TCP `49316 → 80 [SYN]` |


## Analyst Assessment
- **Likely Activity:** Controlled DNS baseline vs. `NXDOMAIN` anomaly test, followed by outbound HTTP (port 80) TCP `SYN` connection initiations over IPv4 and IPv6.
- **Evidence:** Screenshots saved under `../screenshots/`:
![DNS Query and NXDOMAIN Capture](../screenshots/dns-query-anomaly.png)
![TCP SYN Scan Stream](../screenshots/syn-scan-stream.png)

## Key Takeaways
- **Display filters cut triage time:** Using targeted filters like `dns.flags.rcode == 3` and `tcp.flags.syn == 1 && tcp.flags.ack == 0` immediately isolated anomalous DNS lookups and connection initiations from background noise.
- **Timezone normalization matters:** Always switch Wireshark to **UTC** (`View → Time Display Format → UTC Date and Time of Day`) before documenting timelines so packet timestamps align cleanly with SIEM, firewall, and host logs.
- **Dual-stack awareness:** Observing outbound port `80` `SYN` packets across both IPv4 (`10.0.2.15`) and IPv6 (`fd17:...`) highlighted the importance of monitoring both stacks during investigations.
- **Context prevents false positives:** Packet captures alone show *what* happened on the wire, but correlating them with endpoint process logs confirms *whether* the activity was authorized testing or malicious reconnaissance.
  
## Status
Completed
