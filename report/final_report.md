# Lab 14 Final Report — TechNova Secure Solutions (Digital Office in a Box)

- **Student:** Abdul Hadi (Roll No: 024240)
- **Repository:** https://github.com/VibeCoder-blip/technova-024240
- **Scope:** 85-device office IT setup (50 Staff, 25 Developers, 10 Guests)

## Summary of Deliverables
1. **Hardware Plan (`docs/hardware_plan.md`):** Documented reference workstation (Dell OptiPlex 9020, i7-4770, 22 GB RAM, GTX 1050 Ti, 838 GB storage, 290W PSU) and role mapping for all 85 devices.
2. **Network & VLSM Design (`network/vlsm_plan.md`):** Subnetted `192.168.10.0/24` into VLAN 10 (Staff `/26`), VLAN 20 (Developers `/27`), VLAN 30 (Guests `/28`), and VLAN 40 (Servers/Admin `/28`).
3. **Internal Office Web Portal (`web/index.html`):** Clean portal displaying network segments, IT policies, and helpdesk info.
4. **Linux Server Automation (`linux/setup_office.sh`):** Automated groups, directories, least-privilege permissions, UFW baseline, and SSH hardening.
5. **Python Log Analyzer (`python/analyze_logs.py`):** Parses `python/auth_log.csv` to flag brute-force IPs and targeted usernames.
6. **Security Hardening (`security/hardening_checklist.md`):** Verified baseline controls across network, OS, access, and monitoring.

## Incident Findings (Sample `auth_log.csv`)
- **Total Entries:** 11 | **Failed Logins:** 8
- **Flagged IPs (≥ 3 failures):** `203.0.113.45` (4 failures — `admin`, `root`) and `198.51.100.22` (3 failures — `admin`).
- **Recommendation:** Block flagged external IPs at the firewall and enforce fail2ban / SSH key authentication.
