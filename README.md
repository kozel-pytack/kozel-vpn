# Autoscript Kozel

Autoscript tunneling buat VPS Ubuntu 24.04. Sekali install langsung jadi:
SSH, Xray (VMess/VLess/Trojan/Shadowsocks WS + gRPC), SlowDNS 3 mode,
WS-ePro, UDP Custom, menu akun lengkap.

## Fitur

- SSH + Dropbear + SSH WebSocket
- Xray VMess / VLess / Trojan / Shadowsocks (WS & gRPC)
- SlowDNS 3 varian: **HC** (HTTP Custom), **1F** (DNSTT), **ST** (SuryaVPN)
- SlowDNS mode Xray (tunnel bawa akun Xray WS/gRPC)
- UDP Custom + UDP Mini
- Menu akun: buat/hapus/renew/trial, limit IP, limit quota, autokill
- Backup/restore akun lokal, auto backup harian
- Domain, NS, pubkey SlowDNS, dan sertifikat TLS dibuat baru tiap install

## Syarat

- VPS Ubuntu 24.04 (fresh), akses root
- Domain yang A record-nya mengarah ke IP VPS
- NS record di panel domain:
  - `ns.domainkamu` -> `domainkamu`
  - `ns.1f.domainkamu` -> `domainkamu`
  - `ns.st.domainkamu` -> `domainkamu`

## Cara install

```bash
apt update && apt install -y wget && wget -qO- https://raw.githubusercontent.com/kozel-pytack/kozel-vpn/main/install.sh | bash
```

Atau manual dari Releases:

```bash
apt update && apt install -y wget unzip
wget https://github.com/kozel-pytack/kozel-vpn/releases/download/v1/autoscript-kozel-v1.zip
unzip autoscript-kozel-v1.zip
bash install.sh
```

Installer akan nanya domain baru, lalu generate NS + pubkey SlowDNS baru
dan sertifikat TLS. Selesai install, ketik `menu`.

## Catatan

- Akun mulai dari kosong, bikin akun dari menu.
- Pubkey HC/1F/ST ditampilkan di akhir install, simpan baik-baik.
- Backup akun ada di menu BCKP/RSTR, file zip lokal di `/root/backup-kozel`.

Script by Kozel.
