```markdown
# Security Incident Report — [INC-YYYY-MMDD-001]

| Field | Details |
| :--- | :--- |
| **Incident ID** | `INC-2026-1218-001` |
| **Severity** | High |
| **Category** | Phishing / Credential Compromise (`MITRE T1566.002`) |
| **Status** | Contained / Resolved |
| **Analyst** | Neeraj Kumar |

## 1. Executive Summary
Brief 2–3 sentence overview of what happened, which assets/users were impacted, and current containment status.

## 2. Timeline of Events (UTC)
* **09:12 UTC:** Phishing email delivered to target mailbox.
* **09:18 UTC:** User clicked embedded credential-harvesting link.
* **09:24 UTC:** Unauthorized login detected from anomalous external IP.
* **09:30 UTC:** SOC analyst alerted; sessions revoked and IP blocked.

## 3. Indicators of Compromise (IOCs)
* **Malicious URL:** `hxxps://login-verify-example[.]com/auth`
* **Attacker IP:** `198.51.100.45`
* **Sender Address:** `support@example-security-alert[.]com`

## 4. Actions Taken
1. Revoked active user sessions and reset credentials.
2. Blocked attacker IP and domain at firewall/DNS.
3. Purged matching emails from 14 other user mailboxes.

## 5. Recommendations
* Enforce phishing-resistant MFA (FIDO2/WebAuthn).
* Tighten DMARC policy to `p=reject`.
