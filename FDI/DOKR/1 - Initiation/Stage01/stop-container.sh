#!/bin/bash
#!/usr/bin/env bash
#
# Arrête un ou plusieurs conteneurs Docker.
#
# Usage : ./stop-container.sh CONTAINER_ID [CONTAINER_IDS...]
#         ./stop-container.sh [-a|--all]   # arrête puis supprime tous les conteneurs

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
        echo "Aucun conteneur à arrêter."
        exit 0
    fi

    echo "Arrêt de tous les conteneurs en cours d'exécution..."
    running=$(docker ps -q)
    if [ -n "$running" ]; then
        # shellcheck disable=SC2086
        docker stop $running
    fi
fi

# --- Arrêt des conteneurs passés en paramètres -------------------------------
status=0
for id in "$@"; do
    echo "Arrêt du conteneur $id..."
    if ! docker stop "$id"; then
        echo "Erreur : impossible d'arrêter '$id'." >&2
        status=1
    fi
done

exit "$status"