# Lab 2A: Linux Endpoint Hardening & Security Audit

## Scenario & Objective
Audit a newly provisioned Ubuntu Linux server for common endpoint misconfigurations—including weak SSH settings, excessive file permissions, unauthorized privileged users, and unnecessary open services—and apply CIS-aligned hardening controls.

## Tools & Environment
* **OS:** Ubuntu Linux
* **Utilities:** `sshd`, `chmod`/`chown`, `ss`, `systemctl`, `ufw`, Bash

## Hardening Workflow

```mermaid
graph LR
    A[Baseline System Audit] --> B[Harden SSH Configuration]
    B --> C[Audit Users & Sudoers]
    C --> D[Fix Sensitive File Permissions]
    D --> E[Disable Unused Services]
    E --> F[Re-run Audit Script]
