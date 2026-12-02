#!/usr/bin/env bash
# À lancer APRÈS l'examen : vide le site d'examen (le sujet reste dans l'historique Git).
set -euo pipefail
cd "$(dirname "$0")"
git rm -r -q content
mkdir -p content && touch content/.gitkeep
git add content
git commit -m "Retrait de l'examen"
git push
echo "Site d'examen vidé (mise à jour dans environ 2 minutes)."
