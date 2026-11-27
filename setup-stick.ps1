# One-time setup for Windows: run FROM the stick, in PowerShell.
$ErrorActionPreference = 'Stop'
$stick = $PSScriptRoot
New-Item -ItemType Directory -Force "$stick\bin", "$stick\claude-config" | Out-Null

$installed = "$env:USERPROFILE\.local\bin\claude.exe"
if (-not (Test-Path $installed)) {
    Write-Host "Installing Claude Code on this PC to grab the binary..."
    irm https://claude.ai/install.ps1 | iex
}
Copy-Item $installed "$stick\bin\claude-windows-x64.exe" -Force

$settings = "$stick\claude-config\settings.json"
if (-not (Test-Path $settings)) {
    Set-Content $settings "{`n  `"env`": {`n    `"DISABLE_AUTOUPDATER`": `"1`"`n  }`n}`n" -Encoding ascii
}
Write-Host "Done. Now run:  .\claude.cmd   and log in once."
