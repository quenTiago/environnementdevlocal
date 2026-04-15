# start.ps1 — Lancement pour Windows (utilise le compte Windows courant)
# Usage : .\start.ps1
# Usage avec un autre user : .\start.ps1 -User testuser
param(
    [string]$User = $env:USERNAME
)

# Récupère le nom de compte Windows (ex: "jdupont")
$USERNAME = $User.ToLower() -replace '[^a-z0-9]', ''

# Génère des ports uniques basés sur un hash du username
# pour éviter les conflits entre utilisateurs
$hash = 0
foreach ($c in $USERNAME.ToCharArray()) { $hash += [int][char]$c }
$base = 3000 + ($hash % 1000)   # plage 3000-3999

$PORT_FRONTEND = $base
$PORT_PMA      = $base + 1000   # plage 4000-4999
$PORT_DB       = $base + 2000   # plage 5000-5999

# Ecrit le fichier .env
"USERNAME=$USERNAME`nCOMPOSE_PROJECT_NAME=$USERNAME`nPORT_FRONTEND=$PORT_FRONTEND`nPORT_PMA=$PORT_PMA`nPORT_DB=$PORT_DB" | Set-Content -Encoding UTF8 .env

Write-Host ""
Write-Host "=== Environnement Dev - $USERNAME ===" -ForegroundColor Cyan
Write-Host "  Frontend  : http://localhost:$PORT_FRONTEND" -ForegroundColor Green
Write-Host "  phpMyAdmin: http://localhost:$PORT_PMA" -ForegroundColor Green
Write-Host "  MariaDB   : localhost:$PORT_DB" -ForegroundColor Green
Write-Host ""

# Lance Docker Compose
docker compose up -d --build
