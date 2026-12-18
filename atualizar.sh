#!/bin/sh
# Baixa o site novo do GitHub para a subpasta "novo" (prévia). Não mexe no site que está no ar.
# Uso: sh atualizar.sh [pasta-do-site]   (padrão: /usr/share/nginx/html)
set -e
RAIZ="${1:-/usr/share/nginx/html}"
DEST="$RAIZ/novo"
# Pega o endereço do commit mais recente (evita versão velha em cache)
REF=$(wget -qO- "https://api.github.com/repos/Abathrastreamento/site-abath/commits/main" 2>/dev/null | grep -m1 '"sha"' | cut -d'"' -f4 || true)
[ -z "$REF" ] && REF="main"
BASE="https://raw.githubusercontent.com/Abathrastreamento/site-abath/$REF"
echo "versão: $REF"
mkdir -p "$DEST/assistencia" "$DEST/area_cliente"
for f in index.html estilo.css logo.png hero.jpg assistencia/index.html area_cliente/index.html area_cliente/app-abath.png; do
  wget -q -O "$DEST/$f.tmp" "$BASE/$f" && mv "$DEST/$f.tmp" "$DEST/$f"
  echo "ok: $f"
done
echo "Pronto. Abra: /novo/ no seu site"
