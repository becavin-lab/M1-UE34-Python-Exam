#!/usr/bin/env bash
# À lancer LE JOUR DE L'EXAMEN, ~15 min avant le début : publie examen_cache/ sur le site d'examen.
set -euo pipefail
cd "$(dirname "$0")"
[ -d examen_cache ] || { echo "Dossier examen_cache/ introuvable."; exit 1; }
read -r -p "Publier l'examen maintenant ? Il sera visible publiquement. [o/N] " rep
[ "$rep" = "o" ] || [ "$rep" = "O" ] || { echo "Annulé."; exit 0; }
rsync -a --exclude '.DS_Store' examen_cache/ content/
git add content
git commit -m "Publication de l'examen"
git push
echo "Publié. Le site sera à jour dans environ 2 minutes (onglet Actions sur GitHub)."
