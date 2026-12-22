#!/bin/bash
# nftables Çok Bölgeli Güvenlik Duvarı Doğrulama Betiği

echo "1) Port Taraması (Kali Linux üzerinden):"
echo "nmap -Pn -p 22,80,443,8080 192.168.100.1"

echo "2) DNAT Web Erişimi Kontrolü (Kali Linux üzerinden):"
echo "curl -I http://192.168.100.1"

echo "3) SYN Flood Saldırı Simülasyonu (Kali Linux üzerinden):"
echo "sudo hping3 -S -p 80 --flood 192.168.100.1"
echo "curl -I --max-time 3 http://192.168.100.1"

echo "4) Kara Liste Kontrolü (Ubuntu-Firewall üzerinden):"
echo "sudo nft list set inet filter syn_flood_blocklist"

echo "5) DMZ -> LAN İzolasyonu (Ubuntu-DMZ-Server üzerinden):"
echo "ping -c 3 10.10.0.10"