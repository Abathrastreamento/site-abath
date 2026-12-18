#!/bin/sh
# Baixa o site novo do GitHub para a subpasta "novo" (prévia). Não mexe no site que está no ar.
# Uso: sh atualizar.sh [pasta-do-site]   (padrão: /usr/share/nginx/html)
set -e
BASE="https://raw.githubusercontent.com/Abathrastreamento/site-abath/main"
RAIZ="${1:-/usr/share/nginx/html}"
DEST="$RAIZ/novo"
T=$(date +%s)
mkdir -p "$DEST/assistencia" "$DEST/area_cliente"
for f in index.html estilo.css logo.png hero.jpg assistencia/index.html area_cliente/index.html area_cliente/app-abath.png; do
  wget -q -O "$DEST/$f.tmp" "$BASE/$f?t=$T" && mv "$DEST/$f.tmp" "$DEST/$f"
  echo "ok: $f"
done
echo "Pronto. Abra: /novo/ no seu site"
