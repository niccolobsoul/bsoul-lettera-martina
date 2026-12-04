#!/bin/bash
# Mette online la bozza riservata della lettera di Martina (due versioni), per Martina.
set -e
cd "$(dirname "$0")"
git init -q -b main 2>/dev/null || true
git config http.postBuffer 524288000
git add -A
git commit -m "Lettera di Martina: due versioni, bozza riservata" >/dev/null 2>&1 || true
gh repo create niccolobsoul/bsoul-lettera-martina --public --source=. --remote=origin --push \
  --description "bSoul - Lettera di Martina, bozza riservata (accesso con password)"
gh api -X POST repos/niccolobsoul/bsoul-lettera-martina/pages \
  -f "source[branch]=main" -f "source[path]=/" --jq '.html_url'
echo
echo "Fatto. Fra due o tre minuti la pagina risponde qui:"
echo "https://niccolobsoul.github.io/bsoul-lettera-martina/"
