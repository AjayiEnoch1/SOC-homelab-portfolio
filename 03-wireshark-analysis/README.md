# Lab 03: Network Traffic Analysis with Wireshark

## Objective
Capture and analyze controlled lab network traffic across DNS, HTTP, and TCP scanning behavior to build repeatable SOC triage notes and display filters.

## Lab Environment
- **Capture Host:** Kali Linux (isolated lab network)
- **Target / Peer Hosts:** Internal lab VM(s)
- **Tools:** Wireshark, `tshark`, `tcpdump`

## Scenarios Captured
1. **DNS Triage:** Baseline lookups vs. burst/anomalous query patterns.
2. **HTTP Inspection:** Request methods, status codes, and response headers.
3. **TCP Scan Behavior:** SYN bursts, `SYN-ACK` responses, and `RST` tear-downs.

## Key Display Filters
See [`filters/soc-triage-filters.txt`](filters/soc-triage-filters.txt).

## Findings & Timeline
See [`notes/incident-timeline.md`](notes/incident-timeline.md).

## Lessons Learned
- Filtering by conversation/stream speeds up root-cause isolation.
- Pairing packet timestamps with host logs prevents false positives.
