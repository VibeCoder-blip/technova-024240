# Module 2: Network Design & IP Plan (192.168.20.0/24)

## 1. VLSM Subnetting Table
| Group | Hosts Needed | Network Address | Subnet Mask (Prefix) | First Host (Gateway) | Last Host | Broadcast | Usable IPs |
| :--- | :---: | :--- | :--- | :--- | :--- | :--- | :---: |
| **Staff** | 50 | `192.168.20.0` | `255.255.255.192` (`/26`) | `192.168.20.1` | `192.168.20.62` | `192.168.20.63` | 62 |
| **Developers** | 25 | `192.168.20.64` | `255.255.255.224` (`/27`) | `192.168.20.65` | `192.168.20.94` | `192.168.20.95` | 30 |
| **Guests** | 10 | `192.168.20.96` | `255.255.255.240` (`/28`) | `192.168.20.97` | `192.168.20.110` | `192.168.20.111` | 14 |

- **Remaining Unused Space:** `192.168.20.112` – `192.168.20.255` (reserved for servers/future growth).

## 2. Topology & Cabling
- **Topology:** Star Topology (Developers subnet: 1 Switch + 3 PCs + 1 Server).
  - **Advantage:** Easy to troubleshoot; one failed PC cable does not affect others.
  - **Disadvantage:** Single point of failure if the central switch fails.
- **Cable Types:**
  - PC/Server to Switch: **Copper Straight-Through (Cat6)** — connects unlike devices (host to switch).
  - Switch to Router: **Copper Straight-Through (Cat6)** — connects unlike devices.
  - Core Uplink / Long Runs (optional): **Fibre Optic** — immune to EMI and supports longer distances.
