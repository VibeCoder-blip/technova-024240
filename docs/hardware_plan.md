# Module 1: Hardware and OS Plan (TechNova Secure Solutions)

## 1. Lab / Reference PC Specs
- **CPU:** Intel Core i7-4770 @ 3.40 GHz (4C/8T)
- **RAM:** 22.0 GB DDR3
- **Motherboard:** Dell OptiPlex 9020 (OEM)
- **Storage:** 224 GB SSD (Kingston SA400S37240G), 466 GB HDD (WD), 149 GB HDD (WD)
- **PSU:** 290W

## 2. Staff Workstation (Budget ≤ PKR 120,000)
| Component | Your Choice | Reason | Approximate Price (PKR) |
| :--- | :--- | :--- | :---: |
| CPU | Intel Core i5-12400 (6C/12T) | Reliable multitasking for office apps | 42,000 |
| Motherboard | H610M DDR4 (ASUS / Gigabyte) | Budget-friendly, LGA1700 compatible | 25,000 |
| RAM | 16 GB DDR4 3200 MHz (2x8 GB) | Smooth browser & office workload | 13,000 |
| Storage | 512 GB NVMe M.2 SSD | Fast boot and app loading | 12,500 |
| Power Supply | 500W 80+ Bronze (DeepCool/Corsair) | Safe headroom & efficiency | 13,500 |
| **Total** | — | **Within PKR 120,000 budget** | **106,000** |

## 3. Small Office Server (Budget ≤ PKR 300,000)
| Component | Your Choice | Reason | Approximate Price (PKR) |
| :--- | :--- | :--- | :---: |
| CPU | AMD Ryzen 7 5700X / Intel i7-12700 | Strong multi-core for VMs & containers | 78,000 |
| Motherboard | B550 / B660 ATX (4 RAM slots) | Future RAM/storage expansion | 42,000 |
| RAM | 64 GB DDR4 (2x32 GB) | Handles multiple services & Docker | 48,000 |
| Storage | 1 TB NVMe SSD + 4 TB HDD (RAID 1 later) | Fast OS + bulk backups | 48,000 |
| Power Supply | 650W 80+ Gold | Stable 24/7 operation | 28,000 |
| **Total** | — | **Within PKR 300,000 budget** | **244,000** |

## 4. Developer OS Plan
**Choice:** Windows 11 with a Linux Virtual Machine (VirtualBox / WSL2 Ubuntu).  
Developers get native Windows support for office tools and design apps, while running Linux servers, Docker, and Bash scripts inside an isolated Ubuntu environment. It avoids dual-boot partitioning risk and lets devs test safely without risking the host OS. **Risk:** Running a VM consumes extra RAM and CPU overhead compared to native Linux.
