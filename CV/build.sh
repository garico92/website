#!/usr/bin/env bash
# Build the CV PDFs and copy the ones the website links to into static/uploads/.
#
#   cd CV && ./build.sh          # all layouts
#   ./build.sh main              # only main.tex
#
# Needs pdflatex + biber + latexmk (MacTeX / TeX Live) with the packages xcharter,
# sourcesanspro, fontawesome5, paracol, biblatex, xstring, needspace.
# Auxiliary files go to CV/build/ (ignored by git).
set -euo pipefail
cd "$(dirname "$0")"

docs=(main cv_web cv_grant complete_publication_list Conference_list)
[[ $# -gt 0 ]] && docs=("$@")

mkdir -p build
for d in "${docs[@]}"; do
  echo "==> $d.tex"
  latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=build "$d.tex" >/dev/null \
    || { echo "!! $d.tex failed, see CV/build/$d.log"; exit 1; }
  cp "build/$d.pdf" "$d.pdf"
done

# PDFs linked from the website (CV, home, publications and conferences pages)
up=../static/uploads
mkdir -p "$up"
[[ -f cv_web.pdf ]] && cp cv_web.pdf "$up/Arico_CV.pdf"
[[ -f main.pdf ]] && cp main.pdf "$up/Arico_CV_full.pdf"
[[ -f complete_publication_list.pdf ]] && cp complete_publication_list.pdf "$up/Arico_publications.pdf"
[[ -f Conference_list.pdf ]] && cp Conference_list.pdf "$up/Arico_conferences.pdf"
echo "Copied to static/uploads/: Arico_CV.pdf (cv_web), Arico_CV_full.pdf (main), Arico_publications.pdf, Arico_conferences.pdf"

# Keep the website's publication list in step with the CV
if command -v python3 >/dev/null; then python3 ../scripts/cv_publications.py >/dev/null && echo "Updated data/publications.yaml"; fi
