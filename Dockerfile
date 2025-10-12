# Étape 1 — Base minimale
FROM python:3.12-alpine

# Étape 2 — Métadonnées
LABEL maintainer="Amomo <amomo@amomo.com>" \
      version="1.0" \
      description="Application Flask minimaliste sous Alpine"

# Étape 3 — Variables d’environnement
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    APP_HOME=/app

# Étape 4 — Répertoire de travail
WORKDIR $APP_HOME

# Étape 5 — Installation des dépendances système
RUN apk add --no-cache gcc musl-dev linux-headers

# Étape 6 — Copier les fichiers de dépendances
COPY ./app/requirements.txt .

# Étape 7 — Installer les dépendances Python
RUN pip install --no-cache-dir -r requirements.txt

# Étape 8 — Copier le reste du projet
COPY . .

# Étape 9 — Exposer le port Flask
EXPOSE 9005

# Étape 10 — Utilisateur non-root (bonnes pratiques)
RUN adduser -D appuser
USER appuser

# Étape 11 — Commande de lancement
CMD ["python", "app/app.py"]
