# Module 2: Network Design & VLSM Plan (TechNova Secure Solutions)

## 1. Base Network
- **Base Address Block:** `192.168.10.0/24` (256 total IPs)
- **Target Capacity:** 85 devices (50 Staff + 25 Developers + 10 Guests) + reserved Server/Admin VLAN

## 2. VLSM Subnetting Table

| VLAN ID | Department | Required Hosts | Subnet (CIDR) | Subnet Mask | Usable IP Range | Gateway | Broadcast | Usable IPs |
| :---: | :--- | :---: | :--- | :--- | :--- | :--- | :--- | :---: |
| **VLAN 10** | Staff | 50 | `192.168.10.0/26` | `255.255.255.192` | `192.168.10.1` – `192.168.10.62` | `192.168.10.1` | `192.168.10.63` | 62 |
| **VLAN 20** | Developers | 25 | `192.168.10.64/27` | `255.255.255.224` | `192.168.10.65` – `192.168.10.94` | `192.168.10.65` | `192.168.10.95` | 30 |
| **VLAN 30** | Guests (Wi-Fi) | 10 | `192.168.10.96/28` | `255.255.255.240` | `192.168.10.97` – `192.168.10.110` | `192.168.10.97` | `192.168.10.111` | 14 |
| **VLAN 40** | Servers / Admin | Reserved | `192.168.10.112/28` | `255.255.255.240` | `192.168.10.113` – `192.168.10.126` | `192.168.10.113` | `192.168.10.127` | 14 |

- **Remaining Address Space:** `192.168.10.128/25` (128 IPs reserved for future expansion).

## 3. Basic Segmentation & Security Rules
- **Guest Isolation (VLAN 30):** Internet-only access; block traffic to Staff, Developers, and Server VLANs.
- **Developer Access (VLAN 20):** Allowed access to local build/test servers on VLAN 40; restricted from Staff shares unless required.
- **Staff Access (VLAN 10):** Standard access to office apps, printers, and internet via NAT.
- **Core Hardware:** Router-on-a-stick or L3 Core Switch + Managed L2 Access Switches + Dedicated Firewall + Dual-band Wi-Fi APs.
