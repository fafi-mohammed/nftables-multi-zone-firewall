# nftables Çok Bölgeli Linux Güvenlik Duvarı (4-Zone Isolation)

Linux çekirdeği üzerinde **nftables** (`inet` tablosu, **Verdict Map**, **dinamik SYN Flood kara listesi** ve **DNAT/SNAT**) kullanılarak geliştirilmiş 4 bölgeli izole ağ güvenlik duvarı laboratuvarı ve tarayıcı tabanlı simülasyonudur.

## Ağ Topolojisi ve Bölge İzolasyonu

| Bölge | Arayüz | Alt Ağ / IP | Rol |
| :--- | :--- | :--- | :--- |
| **WAN** | `enp0s3` | `192.168.100.1/24` | Dış ağ / Kali Linux saldırgan (`192.168.100.50`) |
| **LAN** | `enp0s8` | `10.10.0.1/24` | Korunan iç ağ istemcisi (`10.10.0.10`) |
| **DMZ** | `enp0s9` | `10.20.0.1/24` | Dışa açık Nginx web sunucusu (`10.20.0.10`) |
| **Mgmt** | `enp0s10` | `192.168.56.102/24` | İzole Host-Only SSH yönetim ağı |

## Öne Çıkan Özellikler
- **Zero-Trust Mimari:** `input` ve `forward` zincirlerinde varsayılan `policy drop`.
- **Verdict Map (`zone_policy`):** Giriş/çıkış arayüz çiftine göre tek adımda yönlendirme ($O(1)/O(\log n)$).
- **Çekirdek İçi SYN Flood Koruması:** Saniyede 25'ten fazla SYN (`burst 50`) gönderen IP'ler otomatik olarak 10 dakika boyunca `syn_flood_blocklist` kümesine alınır.
- **Tam DMZ → LAN İzolasyonu:** Web sunucusundan iç ağa yeni bağlantı kesinlikle yasaktır (`%100 packet loss`).

## Depo Yapısı
- `configs/nftables.conf` — `Ubuntu-Firewall` üzerindeki gerçek kural dosyası.
- `simulation/firewall_simulator.html` — Kurulum gerektirmeyen interaktif tarayıcı simülatörü.
- `docs/` — Proje raporu, sunum PDF'i ve doğrulama ekran görüntüleri.
- `results/` — `100` ve `5.000` kural `iperf3` performans verileri.

## Canlı Simülasyonu Çalıştırma
`simulation/firewall_simulator.html` dosyasını bilgisayarınıza indirip herhangi bir web tarayıcısında çift tıklayarak açabilirsiniz.

## Proje Sunum linki
(https://canva.link/nva38po239lxvmz)

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

# nftables Multi-Zone Linux Firewall (with 4-Zone Isolation)

A 4-zone isolated network firewall laboratory and browser-based simulation, built on the Linux kernel using **nftables** (featuring an `inet` table, **Verdict Maps**, a **dynamic SYN flood blacklist**, and **DNAT/SNAT**).

## Network Topology and Zone Isolation

| Zone | Interface | Subnet / IP | Role |
| :--- | :--- | :--- | :--- |
| **WAN** | `enp0s3` | `192.168.100.1/24` | External network / Kali Linux attacker (`192.168.100.50`) |
| **LAN** | `enp0s8` | `10.10.0.1/24` | Protected internal network client (`10.10.0.10`) |
| **DMZ** | `enp0s9` | `10.20.0.1/24` | Public-facing Nginx web server (`10.20.0.10`) |
| **Mgmt** | `enp0s10` | `192.168.56.102/24` | Isolated Host-Only SSH management network |

## Key Features
- **Zero-Trust Architecture:** Default `policy drop` applied to `input` and `forward` chains.
- **Verdict Map (`zone_policy`):** Single-step routing based on input/output interface pairs ($O(1)/O(\log n)$ complexity). - **In-Kernel SYN Flood Protection:** IPs sending more than 25 SYN packets per second (`burst 50`) are automatically added to the `syn_flood_blocklist` set for 10 minutes.
- **Complete DMZ → LAN Isolation:** New connections originating from the web server toward the internal network are strictly prohibited (`100% packet loss`).

## Repository Structure
- `configs/nftables.conf` — The actual rule file used on the `Ubuntu-Firewall`.
- `simulation/firewall_simulator.html` — An interactive, browser-based simulator that requires no installation.
- `docs/` — Project report, presentation PDF, and verification screenshots.
- `results/` — `iperf3` performance data for `100` and `5,000` rules.

## Running the Live Simulation
You can download the `simulation/firewall_simulator.html` file to your computer and open it by double-clicking it in any web browser.

## Project Presentation link
(https://canva.link/nva38po239lxvmz)
