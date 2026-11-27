#!/usr/bin/env bash
#
# Construit l'image Node.js et lance le conteneur en arrière-plan
# avec les variables d'environnement PORT, POSTGRES_USER et POSTGRES_PASSWORD.
#
# Usage : ./run-with-env.sh

set -euo pipefail

IMAGE_NAME="node-env-app"
PORT=4242
POSTGRES_USER="admin"
POSTGRES_PASSWORD="etna42"

if [ ! -f Dockerfile ]; then
    echo "Erreur : aucun Dockerfile trouvé dans le dossier courant." >&2
    exit 1
fi

echo "Construction de l'image '$IMAGE_NAME'..."
docker build -t "$IMAGE_NAME" .

echo "Lancement du conteneur..."
CONTAINER_ID=$(docker run -d \
    -p "${PORT}:${PORT}" \
    -e PORT="$PORT" \
    -e POSTGRES_USER="$POSTGRES_USER" \
    -e POSTGRES_PASSWORD="$POSTGRES_PASSWORD" \
    "$IMAGE_NAME")

echo "Conteneur lancé : $CONTAINER_ID"
echo "Application accessible sur http://localhost:${PORT}"
