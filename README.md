# Autoscript Kozel

Autoscript tunneling buat VPS Ubuntu 22.04 / 24.04. Sekali install langsung jadi:
SSH, Xray (VMess/VLess/Trojan/Shadowsocks WS + gRPC), SlowDNS 3 mode,
WS-ePro, UDP Custom, menu akun lengkap.

## Fitur

- SSH + Dropbear 2019.78 + SSH WebSocket
- Xray VMess / VLess / Trojan / Shadowsocks (WS & gRPC)
- SlowDNS 3 varian: HC (HTTP Custom), 1F (DNSTT), ST (SuryaVPN)
- SlowDNS mode Xray (tunnel bawa akun Xray WS/gRPC)
- Mode Turbo KFD (SlowDNS cepat, aplikasi KOZEL VPN)
- Mode Turbo KFD (SlowDNS cepat, aplikasi KOZEL VPN)
- Mode Turbo KFD (SlowDNS cepat, aplikasi KOZEL VPN)
- UDP Custom + UDP Mini
- Menu akun: buat/hapus/renew/trial, limit IP, limit quota, autokill
- Backup/restore akun lokal, auto backup harian
- Domain, NS, pubkey SlowDNS, dan sertifikat TLS dibuat baru tiap install

## Syarat

- VPS Ubuntu 22.04 / 24.04 (fresh), akses root
- Domain yang A record-nya mengarah ke IP VPS
- NS record di panel domain:
  - ns.domainkamu -> domainkamu
  - ns.1f.domainkamu -> domainkamu
  - ns.st.domainkamu -> domainkamu

## Cara install

~~~bash
apt update && apt install -y wget unzip && wget -q https://github.com/kozel-pytack/kozel-vpn/releases/download/v6/autoscript-kozel-v6.zip && unzip -o autoscript-kozel-v6.zip && bash autoscript-kozel/install.sh
~~~

Installer akan nanya domain, lalu NS. Selesai install, ketik menu.

## Catatan

- Akun mulai dari kosong, bikin akun dari menu.
- Pubkey HC/1F/ST ditampilkan di akhir install, simpan baik-baik.
- Backup akun ada di menu BCKP/RSTR.

Script by Kozel.
