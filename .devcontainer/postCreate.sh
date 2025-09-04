#!/usr/bin/env bash
set -euo pipefail

# Install Dart (Google apt repo)
sudo apt-get update
sudo apt-get install -y apt-transport-https wget gnupg
wget -qO- https://dl-ssl.google.com/linux/linux_signing_key.pub | sudo gpg --dearmor -o /usr/share/keyrings/dart.gpg
echo "deb [signed-by=/usr/share/keyrings/dart.gpg arch=$(dpkg --print-architecture)] https://storage.googleapis.com/download.dartlang.org/linux/debian stable main" | sudo tee /etc/apt/sources.list.d/dart_stable.list
sudo apt-get update
sudo apt-get install -y dart

# Show versions to confirm
echo "dart version:"
dart --version || true

# Optional: helpful folders
mkdir -p ~/work/classroom
