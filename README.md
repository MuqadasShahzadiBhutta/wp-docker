# Secure WordPress on Docker (Nginx + WordPress + MySQL + phpMyAdmin)

Semester project for **Virtual Systems and Services (ITL-422)**, Bahria University Islamabad Campus, Fall 2026.

A WordPress online store (WooCommerce) deployed as four Docker containers with Docker Compose, with an Nginx reverse proxy, network segmentation, secrets in an environment file, a database health check and a backup script.

## Architecture

| Container | Image | Role | Access |
|---|---|---|---|
| `wp-nginx` | `nginx:alpine` | Reverse proxy, the only public entry point to the website | http://localhost:8080 |
| `wp-site` | `wordpress:latest` | WordPress (Apache + PHP) | No public port, reached only through Nginx |
| `wp-db` | `mysql:8.0` | Database, with a health check | No public port, backend network only |
| `wp-phpmyadmin` | `phpmyadmin:latest` | Database management | http://localhost:8081 |

- **Networks:** `frontend` (nginx, wordpress, phpmyadmin) and `backend` (db, wordpress, phpmyadmin)
- **Volumes:** `db_data` (`/var/lib/mysql`) and `wp_data` (`/var/www/html`)

## Security features

- Passwords are kept in `.env`, which is not committed. `.env.example` is the template.
- Login rate limit: 10 requests per minute per IP, burst 5, HTTP 429 after that
- Blocked paths: `xmlrpc.php`, `wp-config.php`, `readme.html`, `license.txt` and hidden files (HTTP 403)
- Security headers (`X-Frame-Options`, `X-Content-Type-Options`), and the Nginx version is hidden
- WordPress and MySQL have no published ports

## Requirements

- Docker Desktop (WSL 2 backend on Windows)

## How to run

```bash
git clone <repository-url>
cd wp-docker
cp .env.example .env      # then open .env and set strong passwords
docker compose up -d
docker compose ps         # wp-db should show (healthy)
```

Open http://localhost:8080 and complete the WordPress setup. Then set **Settings > Permalinks** to **Post name**.

## Backup

Run this from Git Bash:

```bash
bash backup.sh            # saves backups/db-<date>.sql
```

## Stop

```bash
docker compose down       # keeps all data
# Do NOT use "docker compose down -v". It deletes all data.
```

## Team

- Muqadas Shahzadi Bhutta (01-135231-075)
- Hiba Shahid (01-135231-034)
