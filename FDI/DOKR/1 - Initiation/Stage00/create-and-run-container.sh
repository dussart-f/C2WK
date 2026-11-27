#!/usr/bin/env bash
#
# Construit une image Docker à partir du Dockerfile du dossier courant,
# puis lance un conteneur en arrière-plan.
#
# Usage : ./create-and-run-container.sh IMAGE_NAME HOST_PORT CONTAINER_PORT

# activation du mode stricte
set -euo pipefail

# --- Vérification des paramètres ---------------------------------------------
if [ "$#" -ne 3 ]; then
    echo "Usage : $0 IMAGE_NAME HOST_PORT CONTAINER_PORT" >&2
    exit 1
fi

IMAGE_NAME="$1"
HOST_PORT="$2"
CONTAINER_PORT="$3"

# Les ports doivent être des entiers entre 1 et 65535
for port in "$HOST_PORT" "$CONTAINER_PORT"; do
    if ! [[ "$port" =~ ^[0-9]+$ ]] || [ "$port" -lt 1 ] || [ "$port" -gt 65535 ]; then
        echo "Erreur : '$port' n'est pas un port valide (1-65535)." >&2
        exit 1
    fi
done

# Le Dockerfile doit être présent dans le dossier courant
if [ ! -f Dockerfile ]; then
    echo "Erreur : aucun Dockerfile trouvé dans le dossier courant." >&2
    exit 1
fi

# --- Construction de l'image -------------------------------------------------
echo "Construction de l'image '$IMAGE_NAME'..."
docker build -t "$IMAGE_NAME" .

# --- Lancement du conteneur en arrière-plan ----------------------------------
echo "Lancement du conteneur (hôte:$HOST_PORT -> conteneur:$CONTAINER_PORT)..."
CONTAINER_ID=$(docker run -d -p "${HOST_PORT}:${CONTAINER_PORT}" "$IMAGE_NAME")

echo "Conteneur lancé : $CONTAINER_ID"
echo "Application accessible sur http://localhost:${HOST_PORT}"