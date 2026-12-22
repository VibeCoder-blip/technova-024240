# Module 1: Hardware and Operating System Plan — TechNova Secure Solutions

## 1. Current Lab PC Hardware Specifications
Retrieved via PowerShell (`Get-CimInstance Win32_BaseBoard`, `Win32_Processor`, `Win32_ComputerSystem`, and `Get-PhysicalDisk`):

| Component | Specification |
| :--- | :--- |
| **Motherboard** | Dell Inc. `0PC5F7` |
| **CPU** | Intel(R) Core(TM) i7-4770 CPU @ 3.40GHz (4 Cores, 8 Threads) |
| **RAM** | 21.9 GB DDR3 |
| **Primary Storage (SSD)** | Kingston `SA400S37240G` (224 GB SATA SSD) |
| **Secondary Storage (HDD)** | WDC `WD5000AAKX-75U6AA0` (466 GB) & WDC `WD1600AAJS-08L7A0` (149 GB) |

---

## 2. Staff Workstation Build (Budget: Up to PKR 120,000)

| Component | Your Choice | Reason | Approximate Price (PKR) |
| :--- | :--- | :--- | :--- |
| **CPU** | Intel Core i3-12100 (4C/8T) | Great single-core performance for office apps, browsers, and multitasking with integrated graphics. | 32,000 |
| **Motherboard** | MSI PRO H610M-E DDR4 | Reliable LGA1700 entry-level board with M.2 NVMe slot and Gigabit LAN. | 24,000 |
| **RAM** | 16 GB (2x8 GB) DDR4 3200MHz | Dual-channel memory keeps daily office workflows smooth with room for future apps. | 11,500 |
| **Storage** | 512 GB NVMe M.2 SSD (WD SN570 / Lexar NM620) | Fast boot and application loading times compared to traditional HDDs. | 10,500 |
| **Power Supply** | Corsair CV450 / Cooler Master 450W 80+ Bronze | Stable, efficient power delivery with surge protection for long office hours. | 11,000 |
| **Casing & Misc.** | Standard Mid-Tower ATX + Basic Cooler | Good airflow and cable management within budget. | 9,000 |
| **Total** | | **Under PKR 120,000 budget** | **PKR 98,000** |

---

## 3. Small Office Server Build (Budget: Up to PKR 300,000)

| Component | Your Choice | Reason | Approximate Price (PKR) |
| :--- | :--- | :--- | :--- |
| **CPU** | Intel Core i5-13500 (14C/20T) or AMD Ryzen 7 5700X | High core/thread count for running multiple Docker containers, web services, and log analysis simultaneously. | 78,000 |
| **Motherboard** | ASUS Prime B760M-A WiFi DDR4 | Sturdy VRM cooling, 4 RAM slots for expansion, dual M.2 slots, and 2.5G Ethernet. | 45,000 |
| **RAM** | 32 GB (2x16 GB) DDR4 3200MHz | Essential for hosting Nginx, Ubuntu containers, file shares, and future VMs without swapping. | 22,000 |
| **Storage** | 1 TB NVMe SSD (OS/Docker) + 2 TB WD Red/Seagate IronWolf HDD (Data/Backups) | Fast SSD for containers/OS and reliable high-capacity HDD for SMB shares and backups. | 36,000 |
| **Power Supply** | Corsair CX650 / Seasonic 650W 80+ Bronze | High reliability for 24/7 operation with headroom for extra drives. | 18,000 |
| **Casing & UPS** | Airflow Server Chassis + 1kVA Basic UPS | Protects server from power outages and overheating during continuous uptime. | 42,000 |
| **Total** | | **Under PKR 300,000 budget** | **PKR 241,000** |

---

## 4. Operating System Plan for Developers
**Chosen Plan:** **Windows 11 Pro with Linux Virtual Machine / WSL 2 (Docker Desktop)**

**Justification:**
Developers at TechNova need to build and test Linux-based services (Bash scripts, Nginx containers, and Docker workloads) while still using familiar Windows productivity tools, Cisco Packet Tracer, and Microsoft Office. Using Windows as the host OS with a Linux VM/WSL 2 gives them the best of both worlds without rebooting, and integrates cleanly with Docker Desktop for containerized development.

**Key Risk & Mitigation:**
The primary risk of this approach is **higher RAM and CPU overhead** from running both Windows and a Linux environment simultaneously, which can slow down systems with less than 16 GB RAM. To mitigate this, we allocate 32 GB RAM on the server and 16 GB RAM on developer workstations, and cap WSL 2 memory usage via `.wslconfig` if needed.