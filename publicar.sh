#!/bin/sh
# Coloca a prévia (pasta "novo") no ar, guardando antes uma cópia dos arquivos que serão trocados.
# Não apaga nada. Uso: sh publicar.sh [pasta-do-site]   (padrão: /usr/share/nginx/html)
set -e
RAIZ="${1:-/usr/share/nginx/html}"
NOVO="$RAIZ/novo"
ARQUIVOS="index.html estilo.css logo.png hero.jpg assistencia/index.html area_cliente/index.html area_cliente/app-abath.png"
[ -f "$NOVO/index.html" ] || { echo "ERRO: a prévia não está em $NOVO. Rode primeiro o atualizar.sh."; exit 1; }
for f in $ARQUIVOS; do [ -f "$NOVO/$f" ] || { echo "ERRO: falta $NOVO/$f. Rode primeiro o atualizar.sh."; exit 1; }; done
COPIA="$NOVO/_antigo-$(date +%Y%m%d-%H%M)"
mkdir -p "$COPIA"
for f in $ARQUIVOS; do
  if [ -f "$RAIZ/$f" ]; then mkdir -p "$COPIA/$(dirname "$f")"; cp "$RAIZ/$f" "$COPIA/$f"; fi
  mkdir -p "$RAIZ/$(dirname "$f")"
  cp "$NOVO/$f" "$RAIZ/$f"
  echo "no ar: $f"
done
echo ""
echo "Pronto! O site novo está no ar."
echo "Cópia do site antigo: $COPIA"
echo "Para VOLTAR ao antigo, rode:  cp -r $COPIA/. $RAIZ/"
