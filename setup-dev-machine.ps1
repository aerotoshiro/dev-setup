# =========================================
# Minimal VS Code Setup
# =========================================

Write-Host "Installing applications..." -ForegroundColor Cyan

winget install --id Microsoft.VisualStudioCode -e
winget install --id Microsoft.PowerToys -e

Write-Host "Waiting for VS Code..." -ForegroundColor Yellow
Start-Sleep -Seconds 15

$env:Path += ";C:\Program Files\Microsoft VS Code\bin"

Write-Host "Installing extensions..." -ForegroundColor Cyan

# Theme
code --install-extension Catppuccin.catppuccin-vsc
code --install-extension Catppuccin.catppuccin-vsc-icons

# Vim
code --install-extension vscodevim.vim

# Utilities
code --install-extension eamodio.gitlens
code --install-extension usernamehw.errorlens
code --install-extension esbenp.prettier-vscode

# VS Code Settings
$settingsDir = "$env:APPDATA\Code\User"

New-Item -ItemType Directory -Force -Path $settingsDir | Out-Null

@'
{
    "workbench.colorTheme": "Catppuccin Frappé",
    "workbench.iconTheme": "catppuccin-frappe",

    "editor.lineNumbers": "relative",
    "editor.minimap.enabled": false,
    "editor.smoothScrolling": true,
    "editor.cursorBlinking": "smooth",

    "vim.useSystemClipboard": true,
    "vim.hlsearch": true,
    "vim.smartRelativeLine": true,

    "telemetry.telemetryLevel": "off",
    "extensions.ignoreRecommendations": true,

    "workbench.startupEditor": "none",
    "window.zoomLevel": 1
}
'@ | Set-Content "$settingsDir\settings.json"

Write-Host ""
Write-Host "Setup Complete!" -ForegroundColor Green
