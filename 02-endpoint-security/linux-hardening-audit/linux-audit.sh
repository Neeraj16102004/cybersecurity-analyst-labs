```bash
#!/bin/bash
# Baseline Linux Endpoint Security Audit Script

echo "=========================================="
echo "  Linux Endpoint Security Baseline Audit  "
echo "=========================================="

echo -e "\n[+] 1. Checking UID 0 (Root-Equivalent) Accounts:"
awk -F: '($3 == 0) {print $1}' /etc/passwd

echo -e "\n[+] 2. Checking SSH Security Settings:"
grep -E "^(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)" /etc/ssh/sshd_config 2>/dev/null || echo "Check /etc/ssh/sshd_config manually"

echo -e "\n[+] 3. Checking Permissions on Critical Files:"
ls -l /etc/passwd /etc/shadow /etc/group

echo -e "\n[+] 4. Checking Active Listening Ports:"
ss -tulnp 2>/dev/null | head -n 20

echo -e "\n[+] 5. Checking Recent Failed Login Attempts (last 10):"
grep "Failed password" /var/log/auth.log 2>/dev/null | tail -n 10 || echo "No auth.log entries found or insufficient permissions"
