#!/usr/bin/env bash
#
# Construit l'image, puis lance le conteneur avec un volume monté sur /app/data.
#
# Usage : ./run-with-volume.sh

set -euo pipefail

IMAGE_NAME="gcc-volume-app"
VOLUME_NAME="app-data"

if [ ! -f Dockerfile ]; then
    echo "Erreur : aucun Dockerfile trouvé dans le dossier courant." >&2
    exit 1
fi

echo "Construction de l'image '$IMAGE_NAME'..."
docker build -t "$IMAGE_NAME" .

echo "Lancement du conteneur (volume '$VOLUME_NAME' -> /app/data)..."
docker run --rm -v "${VOLUME_NAME}:/app/data" "$IMAGE_NAME"