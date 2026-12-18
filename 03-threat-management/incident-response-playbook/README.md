# Lab 3A: Incident Response Playbook (Phishing & Credential Compromise)

## Scenario & Objective
Develop a standardized, NIST SP 800-61–aligned Incident Response (IR) playbook for triaging, containing, eradicating, and recovering from a suspected phishing email that resulted in credential harvesting and suspicious outbound traffic.

## Framework & Tools
* **Framework:** NIST SP 800-61 (Incident Handling Lifecycle), MITRE ATT&CK
* **Tools:** SIEM Log Analysis, Email Header Analyzer, Endpoint Detection & Response (EDR), Firewall/Proxy Logs

## Incident Response Lifecycle

```mermaid
graph LR
    A[1. Preparation] --> B[2. Detection & Analysis]
    B --> C[3. Containment]
    C --> D[4. Eradication]
    D --> E[5. Recovery]
    E --> F[6. Lessons Learned]
