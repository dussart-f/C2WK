#!/usr/bin/env bash
#
# Supprime un ou plusieurs conteneurs Docker.
#
# Usage : ./delete-container.sh CONTAINER_ID [CONTAINER_IDS...]
#         ./delete-container.sh [-a|--all]   # supprime tous les conteneurs
 
set -uo pipefail

usage() {
    echo "Usage : $0 CONTAINER_ID [CONTAINER_IDS...]" >&2
    echo "        $0 [-a|--all]" >&2
}

if [ "$#" -eq 0 ]; then
    usage
    exit 1
fi

# --- Bonus : option -a / --all -----------------------------------------------
if [ "$1" = "-a" ] || [ "$1" = "--all" ]; then
    if [ "$#" -ne 1 ]; then
        usage
        exit 1
    fi

    ids=$(docker ps -aq)
    if [ -z "$ids" ]; then
        echo "Aucun conteneur à supprimer."
        exit 0
    fi

    echo "Suppression de tous les conteneurs..."
    # -f : supprime aussi les conteneurs encore en cours d'exécution
    # shellcheck disable=SC2086
    docker rm -f $ids
    exit $?
fi

# --- Suppression des conteneurs passés en paramètres -------------------------
status=0
for id in "$@"; do
    echo "Suppression du conteneur $id..."
    if ! docker rm "$id"; then
        echo "Erreur : impossible de supprimer '$id' (est-il arrêté ? voir ./stop-container.sh)." >&2
        status=1
    fi
done

exit "$status"