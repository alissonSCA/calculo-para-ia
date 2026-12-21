#!/usr/bin/env bash
# Gera o livro com o Quarto e copia o resultado para a raiz do repositório,
# que é a pasta publicada pelo GitHub Pages.
# Uso: na raiz do repositório, rode   bash livro/publicar.sh
set -euo pipefail
cd "$(dirname "$0")"
quarto render
cd ..
rm -rf site_libs search.json index.html referencias.html aula-*.html
cp -r livro/_book/. .
touch .nojekyll
echo "Livro publicado na raiz. Faça o commit e o push."
