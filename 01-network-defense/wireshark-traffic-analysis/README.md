# Lab 1A: Network Traffic & Packet Analysis (Wireshark)

## Scenario & Objective
Investigate anomalous network traffic on a Linux host to identify potential reconnaissance (port scanning), suspicious DNS queries, and unauthorized outbound connections.

## Tools & Environment
* **Analyzer:** Wireshark
* **Protocols Analyzed:** TCP/IP, DNS, HTTP/HTTPS, SSH
* **OS:** Linux (Ubuntu)

## Investigation Workflow

```mermaid
graph LR
    A[Capture Traffic] --> B[Filter TCP SYN Flood / Scans]
    B --> C[Inspect DNS & HTTP Requests]
    C --> D{Malicious IOCs Found?}
    D -- Yes --> E[Document IOCs & Block Source IP]
    D -- No --> F[Close as False Positive]
