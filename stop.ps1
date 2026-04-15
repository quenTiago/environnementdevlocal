# stop.ps1 — Arrêt propre pour Windows
# Usage : .\stop.ps1

docker compose down
Write-Host "Conteneurs down." -ForegroundColor Yellow
