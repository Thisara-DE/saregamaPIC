# Start backend (FastAPI :8000) and frontend (Vite :5173) for development.
# Run from anywhere:  powershell -File scripts\dev.ps1 [-Lan]
# Stop with Ctrl+C (stops Vite), then the backend window closes on its own exit.
#
# -Lan  Let a phone/tablet on the same network reach the dev server (sets
#       VITE_LAN=1). Without it, Vite listens on localhost only. Only use -Lan
#       on a network you trust: it exposes the app and the /api proxy to it.

param([switch]$Lan)

$repo = Split-Path -Parent $PSScriptRoot

# Backend in its own window so logs stay separate.
Start-Process powershell -ArgumentList @(
  "-NoExit", "-Command",
  "Set-Location '$repo\backend'; uv run uvicorn app.main:app --reload --port 8000"
)

# Frontend in this window.
if ($Lan) { $env:VITE_LAN = "1" } else { Remove-Item Env:VITE_LAN -ErrorAction SilentlyContinue }
Set-Location "$repo\frontend"
npm run dev
