![CI](https://github.com/CyberDG10/db-lab/actions/workflows/ci.yml/badge.svg)

# db-lab : PostgreSQL + Adminer + API Flask

Stack Docker Compose : une base PostgreSQL, son interface d'administration
Adminer et une API Python qui expose la table `machines` en JSON.
Les services web sont publiés via le reverse proxy de
[proxy-lab](https://github.com/CyberDG10/proxy-lab).

## Architecture

```mermaid
flowchart LR
    U[Navigateur] -->|tunnel SSH :8080| P[proxy nginx]
    subgraph net_proxy["proxy-net"]
        P --> A[adminer]
        P --> API[api Flask/gunicorn]
    end
    subgraph net_default["default"]
        A --> DB[(PostgreSQL 17)]
        API --> DB
    end
    DB --- V[(volume dbdata)]
```

La base n'est joignable ni par le proxy ni depuis l'hôte (segmentation réseau).

## Services

| Service | Image | Rôle | Accès |
|---|---|---|---|
| db | postgres:17-alpine | Base de données, healthcheck `pg_isready` | interne uniquement |
| adminer | adminer | Administration web | db.localhost:8080 |
| api | machines-api:1.0 (build local) | API JSON `/machines`, `/health` | api.localhost:8080 |

## Démarrage

```bash
docker network create proxy-net   # une seule fois, partagé avec proxy-lab
cp .env.example .env              # puis renseigner les valeurs
chmod 600 .env
docker compose up -d --build
docker compose ps                 # tous les services doivent être healthy
```

## Test

```bash
curl -s -H "Host: api.localhost" http://127.0.0.1:8080/machines
```

## Sécurité

- Secrets dans `.env` (ignoré par Git et par Docker).
- API exécutée avec un utilisateur non-root.
- Aucun port publié : seul le proxy est exposé, sur 127.0.0.1.
- Données persistantes dans un volume nommé.
