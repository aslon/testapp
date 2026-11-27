FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 DATA_DIR=/data
WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .
RUN DJANGO_SECRET_KEY=build python manage.py collectstatic --noinput \
    && mkdir -p /data && chown 1000:1000 /data

# UID numérique : exigé par runAsNonRoot du homelab
USER 1000:1000
EXPOSE 8000
CMD ["./entrypoint.sh"]
