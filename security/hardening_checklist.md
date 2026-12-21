# Module 6: Security Hardening Checklist (TechNova Secure Solutions)

- [x] **Network Segmentation:** Separate VLANs for Staff (10), Developers (20), Guests (30), and Servers/Admin (40).
- [x] **Guest Wi-Fi Isolation:** Internet-only access; internal LAN traffic blocked.
- [x] **Firewall Baseline:** Default-deny incoming policy with only required ports open (22, 80, 443).
- [x] **SSH Hardening:** `PermitRootLogin no`, `MaxAuthTries 3`, `LoginGraceTime 30`.
- [x] **Least-Privilege Permissions:** Group-based directory access (`2770` for Staff/Dev shares, `2750` for IT Admin backups/logs).
- [x] **Log Monitoring:** Python authentication log analyzer (`python/analyze_logs.py`) flagging IPs with ≥ 3 failed logins.
- [x] **Password & MFA Policy:** Minimum 12-character passwords and MFA on admin portals.
- [x] **Backups:** Automated daily backups stored on isolated VLAN 40 storage.
