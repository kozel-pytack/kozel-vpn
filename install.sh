#!/bin/bash
# Autoscript Kozel - installer
# Download paket dari Releases lalu jalankan installer di dalamnya.
set -e
if [ "$(id -u)" -ne 0 ]; then echo "Jalankan sebagai root"; exit 1; fi
apt update && apt install -y wget unzip
cd /root
wget -O autoscript-kozel-v1.zip https://github.com/kozel-pytack/kozel-vpn/releases/download/v1/autoscript-kozel-v1.zip
rm -rf autoscript-kozel && mkdir autoscript-kozel
unzip -o autoscript-kozel-v1.zip -d autoscript-kozel
cd autoscript-kozel
bash install.sh
