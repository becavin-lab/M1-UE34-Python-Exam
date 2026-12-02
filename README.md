# UE34-AlgorithmsPythonPrograming — Site EXAMEN

Dépôt : [`drbecavin/Exam-M1-UE34-2026`](https://github.com/drbecavin/Exam-M1-UE34-2026) · Site (après publication) : https://drbecavin.github.io/Exam-M1-UE34-2026/lab/index.html

Site d'examen **séparé** du site test (`UE34-AlgorithmsPythonPrograming-test`). Il reste **vide** jusqu'au jour J : comme personne ne l'a ouvert avant, chaque navigateur, Chrome compris, part d'un état vierge.

Bibliothèques : numpy, pandas, matplotlib, biopython et seaborn (préchargées ; seaborn est embarqué dans le site).

## Contenu

```
examen_cache/      → sujet + données, ignoré par Git (jamais poussé avant le jour J)
content/           → vide (.gitkeep) jusqu'à la publication
publier_examen.sh  → copie examen_cache/ dans content/, puis commit et push
retirer_examen.sh  → vide content/ après l'épreuve
```

## Mise en place (une seule fois, à l'avance)

1. Depuis ce dossier (le remote est déjà configuré) :
   ```bash
   git add -A && git commit -m "Site d'examen (vide)" && git push -u origin main
   ```
2. **Settings → Pages → Source : GitHub Actions**, puis relancez le workflow (onglet *Actions*).
3. **N'ouvrez pas le site depuis les postes de la salle** avant l'examen, et ne diffusez pas le lien.

## Le jour de l'examen

1. Environ **15 minutes avant** le début : `./publier_examen.sh`. Le build prend environ 2 minutes.
2. Diffusez le lien `https://drbecavin.github.io/Exam-M1-UE34-2026/lab/index.html` (Moodle / SEB).
3. En fin d'épreuve, les étudiant·e·s font *File → Download* et déposent le `.ipynb` sur Moodle.
4. Après l'épreuve : `./retirer_examen.sh`. Le sujet reste dans l'historique Git.

⚠️ Le site d'examen est public dès la publication. Ne mettez jamais de corrigé dans ce dépôt.

## Tester en local

```bash
pip install -r requirements.txt
jupyter lite build --contents content --output-dir dist
python -m http.server -d dist 8000   # puis http://localhost:8000/lab/index.html
```
