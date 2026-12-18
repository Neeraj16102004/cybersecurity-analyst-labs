# Lab 1B: Host Firewall & ACL Hardening

## Scenario & Objective
Harden a Linux server by implementing a default-deny inbound firewall policy using `iptables`, allowing only essential services (SSH from trusted management IPs, HTTP, and HTTPS) while blocking unauthorized traffic.

## Tools & Environment
* **Firewall:** `iptables` (Linux Netfilter)
* **Verification:** `iptables -L -v -n`, `ss -tulnp`

## Hardening Steps
1. **Flush Existing Rules:** Cleared legacy permissive rules to establish a clean baseline.
2. **Allow Loopback & Established Sessions:** Prevented active connections and local system processes from breaking.
3. **Restrict Management Access:** Allowed SSH (`TCP/22`) strictly from the trusted admin subnet (`10.0.0.0/24`).
4. **Permit Required Web Traffic:** Allowed inbound HTTP (`80`) and HTTPS (`443`).
5. **Enforce Default-Deny:** Set the default `INPUT` and `FORWARD` chain policies to `DROP`.

## Configuration File
See the sanitized rule script here: [`configs/iptables-rules.sh`](./configs/iptables-rules.sh)

## Verification
```bash
# Verify active rules and packet counters
sudo iptables -L -v -n

# Confirm only authorized ports are listening
sudo ss -tulnp
