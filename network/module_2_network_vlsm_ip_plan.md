# Module 2: Network Design & VLSM IP Plan — TechNova Secure Solutions

## 1. VLSM Subnetting Table (`192.168.20.0/24`)
The base block `192.168.20.0/24` is divided using Variable Length Subnet Masking (VLSM), allocating the largest subnet first to prevent address overlap. The **first usable host address** in each subnet is reserved as the Default Gateway.

| Subnet | Required Hosts | Network Address | Subnet Mask (Prefix) | First Host (Gateway) | Last Host | Broadcast Address | Usable Hosts |
| :--- | :---: | :--- | :--- | :--- | :--- | :--- | :---: |
| **Staff** | 50 | `192.168.20.0` | `255.255.255.192` (`/26`) | `192.168.20.1` | `192.168.20.62` | `192.168.20.63` | 62 |
| **Developers** | 25 | `192.168.20.64` | `255.255.255.224` (`/27`) | `192.168.20.65` | `192.168.20.94` | `192.168.20.95` | 30 |
| **Guests** | 10 | `192.168.20.96` | `255.255.255.240` (`/28`) | `192.168.20.97` | `192.168.20.110` | `192.168.20.111` | 14 |

---

## 2. Developers Subnet Device Addressing (`network/office.pkt`)

| Device | IPv4 Address | Subnet Mask | Default Gateway | Switch Connection |
| :--- | :--- | :--- | :--- | :--- |
| **PC4 (Dev PC 1)** | `192.168.20.66` | `255.255.255.224` | `192.168.20.65` | FastEthernet0 → Switch (`2960`) |
| **PC1 (Dev PC 2)** | `192.168.20.67` | `255.255.255.224` | `192.168.20.65` | FastEthernet0 → Switch (`2960`) |
| **PC2 (Dev PC 3)** | `192.168.20.68` | `255.255.255.224` | `192.168.20.65` | FastEthernet0 → Switch (`2960`) |
| **Server1 (Dev Server)** | `192.168.20.69` | `255.255.255.224` | `192.168.20.65` | FastEthernet0 → Switch (`2960`) |

---

## 3. Cable Types & Topology Justification

### Cable Type
- **PCs ↔ Switch (`2960`):** **Copper Straight-Through** cable — used because end devices (PCs/Servers) and networking devices (Switches) are *unlike* devices.
- **Server ↔ Switch (`2960`):** **Copper Straight-Through** cable — same reason (unlike devices).

### Topology Chosen: **Star Topology**
- **Advantage:** Easy to install, manage, and troubleshoot. If one PC or its cable fails, the rest of the office network stays online.
- **Disadvantage:** The central switch is a single point of failure; if the `2960` switch loses power or fails, all connected devices lose connectivity.

---

## 4. Connectivity Verification
Verified in Cisco Packet Tracer (`network/office.pkt`) by pinging `Server1` from `PC4`:
- Command: `ping 192.168.20.69`
- Result: `Packets: Sent = 4, Received = 4, Lost = 0 (0% loss), TTL=128, time<1ms`.