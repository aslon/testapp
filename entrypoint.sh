#!/bin/sh
# Applique les migrations (crée la base SQLite au premier démarrage), puis lance gunicorn.
set -e
python manage.py migrate --noinput
exec gunicorn config.wsgi --bind 0.0.0.0:8000 --workers 2 --access-logfile -
