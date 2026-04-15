
# Environnement de développement local

Environnement Docker prêt à l’emploi pour développer un frontend statique, un backend PHP et une base MariaDB, avec phpMyAdmin pour l’administration.

## Contenu du projet

```
.
├── backend/
│   ├── Dockerfile
│   └── src/
│       ├── index.php
│       └── host-info.php
├── frontend/
│   ├── Dockerfile
│   ├── nginx.conf
│   └── src/
│       ├── index.html
│       ├── css/
│       └── webfonts/
├── docker-compose.yml
├── start.ps1
└── stop.ps1
```

## Prérequis

- Docker Desktop
- Docker Compose v2
- PowerShell sur Windows

## Démarrage rapide

### Sur Windows

Le script `start.ps1` génère automatiquement un fichier `.env` avec des ports adaptés à votre utilisateur Windows, puis lance les conteneurs.

```powershell
./start.ps1
```

Vous pouvez aussi préciser un autre nom d’utilisateur si besoin :

```powershell
./start.ps1 -User testuser
```

### Stop Sur Windows

```powershell
./stop.ps1
```

## Accès aux services

Les ports sont définis dans le fichier `.env` généré par `start.ps1`.

| Service | URL | Description |
| --- | --- | --- |
| Frontend | http://localhost:<PORT_FRONTEND> | Interface principale servie par Nginx |
| phpMyAdmin | http://localhost:<PORT_PMA> | Administration de la base MariaDB |
| MariaDB | localhost:<PORT_DB> | Accès direct depuis un client SQL |

Si vous lancez Docker Compose manuellement, veillez à définir les variables `PORT_FRONTEND`, `PORT_PMA` et `PORT_DB` dans `.env`.

## Identifiants de la base

- Base : `mediaschooldb`
- Utilisateur : `mediaschooluser`
- Mot de passe : `mediaschoolpass`
- Mot de passe root : `rootpass`

## Architecture technique

- Frontend : Nginx + fichiers statiques dans `frontend/src`
- Backend : PHP 8.2 FPM dans `backend/src`
- Base de données : MariaDB 11.5
- Administration : phpMyAdmin

Le frontend est servi par Nginx et relaie les requêtes PHP vers le conteneur backend via FastCGI. Le backend fournit notamment `index.php` pour le ping et `host-info.php` pour les informations système.

## Workflow de développement

1. Modifiez les fichiers dans `frontend/src` ou `backend/src`.
2. Sauvegardez.
3. Rafraîchissez le navigateur.

Les volumes Docker montent directement les sources locales, donc les changements sont visibles immédiatement.

## Commandes utiles

```bash
docker compose ps
docker compose logs -f backend
docker compose logs -f frontend
docker compose logs -f db
```

## Dépannage rapide

- Si les conteneurs ne démarrent pas, vérifiez que Docker Desktop est lancé.
- Si les ports sont déjà utilisés, supprimez `.env` puis relancez `start.ps1` pour en régénérer un autre.
- Si vous modifiez `docker-compose.yml`, `frontend/Dockerfile` ou `backend/Dockerfile`, relancez avec `docker compose up -d --build`.

## Auteur

Tiago Q
