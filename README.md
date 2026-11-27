# testapp

Application Django minimale (admin seule, SQLite), déployée sur le homelab via le dépôt `aslon/testapp-deploy`.

- Local : `uv venv && uv pip install -r requirements.txt && python manage.py migrate && python manage.py runserver`
- Tests : `python manage.py test config`
- Image : la CI (`.github/workflows/image.yml`) pousse `ghcr.io/aslon/testapp` et affiche le digest dans son résumé.
- Données : `DATA_DIR` (`/data` dans l'image) contient `db.sqlite3` et la `secret_key` générée au premier démarrage.
- Superutilisateur (dev) : `kubectl exec -it -n testapp-testapp deploy/testapp -- python manage.py createsuperuser`
