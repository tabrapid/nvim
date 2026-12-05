#!/usr/bin/env bash
set -euo pipefail

if ! command -v apt >/dev/null 2>&1; then
  echo "This script is for Debian/Ubuntu systems."
  exit 1
fi

sudo apt update
sudo apt install -y \
  git curl unzip ripgrep fd-find build-essential \
  clangd python3 python3-venv python3-pip

echo
echo "Installed base tools and clangd."
echo "Python LSP tools (basedpyright, ruff) are provisioned by Mason on first Neovim launch."
if command -v nvim >/dev/null 2>&1; then
  nvim --version | head -n 1
else
  echo "Neovim not found. Install Neovim >= 0.11.2 from https://neovim.io/doc/install/"
fi
echo "GCC/G++ are not installed or changed by this script."
echo "Ubuntu may expose fd as 'fdfind'."
