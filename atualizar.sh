#!/bin/sh
# Baixa o site novo do GitHub para a pasta /usr/share/nginx/html/novo (prévia).
# Não mexe no site que está no ar.
set -e
BASE="https://raw.githubusercontent.com/Abathrastreamento/site-abath/main"
DEST="/usr/share/nginx/html/novo"
mkdir -p "$DEST"
for f in index.html logo.png hero.jpg; do
  wget -q -O "$DEST/$f.tmp" "$BASE/$f" && mv "$DEST/$f.tmp" "$DEST/$f"
  echo "ok: $f"
done
echo "Pronto. Abra: /novo/ no seu site"
