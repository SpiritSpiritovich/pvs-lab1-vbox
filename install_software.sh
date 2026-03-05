#!/usr/bin/env bash

set -euo pipefail



echo "[1/6] Updating packages..."

sudo apt-get update -y

sudo apt-get upgrade -y



echo "[2/6] Installing base tools..."

sudo apt-get install -y \

  curl wget git htop vim \

  build-essential ca-certificates gnupg lsb-release



echo "[3/6] Installing apps (Chromium, Okular)..."

sudo apt-get install -y chromium-browser okular || sudo apt-get install -y chromium okular



echo "[4/6] Installing VS Code..."

# Add Microsoft repo (official method)

wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > microsoft.gpg

sudo install -o root -g root -m 644 microsoft.gpg /etc/apt/trusted.gpg.d/

rm -f microsoft.gpg



sudo sh -c 'echo "deb [arch=amd64,arm64,armhf] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'

sudo apt-get update -y

sudo apt-get install -y code



echo "[5/6] Cleanup..."

sudo apt-get autoremove -y



echo "[6/6] Done! Installed: Chromium/Okular/VSCode + tools."
