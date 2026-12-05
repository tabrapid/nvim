#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required: https://brew.sh/"
  exit 1
fi

brew update
brew install git curl ripgrep fd llvm python

echo
echo "Installed LLVM (includes clangd) and Python."
echo "If clangd is not found, add Homebrew's LLVM bin directory to PATH:"
echo '  echo '\''export PATH="$(brew --prefix llvm)/bin:$PATH"'\'' >> ~/.zshrc'
echo "Python LSP tools (basedpyright, ruff) are provisioned by Mason."
if command -v nvim >/dev/null 2>&1; then
  nvim --version | head -n 1
else
  echo "Install Neovim with: brew install neovim"
fi
echo "GCC/Clang compiler selection is not changed by this script."
