#!/usr/bin/env bash
#
# Supprime une ou plusieurs images Docker.
#
# Usage : ./delete-image.sh IMAGE_NAME [IMAGE_NAMES...]
#         ./delete-image.sh [-a|--all]          # supprime toutes les images
#
# Les noms peuvent contenir le caractère * (à protéger par des quotes) :
#   ./delete-image.sh 'etna*'    # images qui commencent par "etna"
#   ./delete-image.sh '*etna'    # images qui finissent par "etna"
#   ./delete-image.sh '*etna*'   # images qui contiennent "etna"
 
set -uo pipefail
 
usage() {
    echo "Usage : $0 IMAGE_NAME [IMAGE_NAMES...]" >&2
    echo "        $0 [-a|--all]" >&2
    echo "Astuce : mettez les motifs entre quotes, ex. '$0 \"etna*\"'." >&2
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
 
    ids=$(docker images -aq | sort -u)
    if [ -z "$ids" ]; then
        echo "Aucune image à supprimer."
        exit 0
    fi
 
    echo "Suppression de toutes les images..."
    # -f : nécessaire quand une même image porte plusieurs tags
    # shellcheck disable=SC2086
    docker rmi -f $ids
    exit $?
fi
 
# --- Suppression des images passées en paramètres ----------------------------
status=0
for name in "$@"; do
    if [[ "$name" == *"*"* ]]; then
        # Bonus : motif avec * -> on compare avec le nom (repository) de chaque image
        found=0
        while IFS=$'\t' read -r repo ref; do
            # shellcheck disable=SC2053
            if [[ "$repo" == $name ]]; then
                found=1
                echo "Suppression de l'image $ref..."
                docker rmi "$ref" || status=1
            fi
        done < <(docker images --format '{{.Repository}}'$'\t''{{.Repository}}:{{.Tag}}' | grep -v '^<none>')
 
        if [ "$found" -eq 0 ]; then
            echo "Aucune image ne correspond au motif '$name'." >&2
            status=1
        fi
    else
        echo "Suppression de l'image $name..."
        if ! docker rmi "$name"; then
            echo "Erreur : impossible de supprimer '$name' (utilisée par un conteneur ?)." >&2
            status=1
        fi
    fi
done
 
exit "$status"
 