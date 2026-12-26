#!/bin/bash
# Autoscript Kozel v7 - installer
# Download paket dari Releases lalu jalankan installer di dalamnya.
set -e
if [ "$(id -u)" -ne 0 ]; then echo "Jalankan sebagai root"; exit 1; fi
apt update && apt install -y wget unzip
cd /root
wget -O autoscript-kozel-v7.zip https://github.com/kozel-pytack/kozel-vpn/releases/download/v7/autoscript-kozel-v7.zip
unzip -o autoscript-kozel-v7.zip
bash autoscript-kozel/install.sh
