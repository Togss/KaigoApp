# Kaigo — Monorepo
Preparation app for the annual 介護福祉士国家試験.

## Structure
- `mobile/` Flutter app
- `server/` Django + DRF API
- `ops/` Infra & deploy
- `docs/` Product, API, ADRs

## Quickstart
1. `make bootstrap`
2. Backend:
   - `make server.install`
   - `cd server && . .venv/bin/activate && django-admin startproject core .`
   - `python manage.py startapp accounts && python manage.py startapp content && python manage.py startapp exams && python manage.py startapp srs`
   - Wire DRF & JWT in `core/settings/base.py` and add `/api/v1/health` route (see server/core/urls.py placeholder).
3. Mobile:
   - `make mobile.create`
   - Open `mobile/kaigo_app` in your IDE.

## Conventions
- Feature-first folders
- OpenAPI-driven API, typed Flutter client
- Conventional commits
