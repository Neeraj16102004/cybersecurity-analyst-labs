# Lab 2B: Windows Event Log Triage & Threat Investigation

## Scenario & Objective
Investigate a Windows endpoint following an alert for suspicious authentication activity. Analyze Windows Security and System Event Logs to identify brute-force login attempts, unauthorized account creation, and potential persistence mechanisms.

## Tools & Environment
* **OS:** Windows 10 / Windows Server
* **Tools:** Windows Event Viewer, PowerShell (`Get-WinEvent`)
* **Log Channels:** `Security`, `System`

## High-Priority Windows Event IDs Monitored

| Event ID | Log Channel | Description | Security Relevance |
| :--- | :--- | :--- | :--- |
| `4625` | Security | Failed logon attempt | Indicator of brute-force or password spraying (`T1110`) |
| `4624` | Security | Successful logon | Confirms whether brute-force succeeded (check Logon Type `3` or `10`) |
| `4720` | Security | Local user account created | Potential attacker persistence (`T1136.001`) |
| `4732` | Security | Member added to security-enabled local group | Privilege escalation to `Administrators` (`T1098`) |
| `7045` | System | New service installed | Malicious service persistence (`T1543.003`) |
| `1102` | Security | Audit log was cleared | Defense evasion / anti-forensics (`T1070.001`) |

## Triage Findings (Simulated Incident)
1. **Brute-Force Detection:** Identified 45+ `Event ID 4625` entries targeting the `Administrator` account within 3 minutes from source IP `10.10.20.42` (Logon Type 3 — Network).
2. **Initial Access:** Observed a single `Event ID 4624` (Logon Type 10 — RemoteInteractive/RDP) from the same IP immediately following the failed attempts.
3. **Persistence Attempt:** Detected `Event ID 4720` creating an unauthorized local account (`svc_backup_01`) followed by `Event ID 4732` adding it to the local `Administrators` group.

## PowerShell Triage Script
See reusable log-hunting queries here: [`triage-queries.ps1`](./triage-queries.ps1)

## Containment & Remediation
1. **Disable Unauthorized Account:** Disabled `svc_backup_01` and removed it from `Administrators`.
2. **Block Source IP:** Blocked `10.10.20.42` via Windows Defender Firewall.
3. **Enforce Account Lockout Policy:** Configured account lockout threshold (5 invalid attempts) and restricted RDP access via Network Level Authentication (NLA) and VPN.
