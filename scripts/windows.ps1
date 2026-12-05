$ErrorActionPreference = "Stop"

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Error "winget is required. Install/update App Installer from Microsoft Store."
    exit 1
}

winget install --id Git.Git --exact --accept-package-agreements --accept-source-agreements
winget install --id BurntSushi.ripgrep.MSVC --exact --accept-package-agreements --accept-source-agreements
winget install --id sharkdp.fd --exact --accept-package-agreements --accept-source-agreements
winget install --id LLVM.LLVM --exact --accept-package-agreements --accept-source-agreements
winget install --id Python.Python.3.13 --exact --accept-package-agreements --accept-source-agreements

if (Get-Command nvim -ErrorAction SilentlyContinue) {
    nvim --version | Select-Object -First 1
} else {
    Write-Host "Install Neovim with: winget install Neovim.Neovim"
}

Write-Host "LLVM provides clangd; ensure LLVM\bin is on PATH if Neovim cannot find it."
Write-Host "Mason installs basedpyright and ruff when Neovim starts."
Write-Host "Your existing GCC/G++ toolchain is not removed."
