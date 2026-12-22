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