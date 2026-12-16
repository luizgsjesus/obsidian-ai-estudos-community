#!/usr/bin/env bash
set -euo pipefail
umask 077
cd -- "$(dirname -- "$0")"
if [[ -e estudos-pessoais || -L estudos-pessoais ]]; then
  [[ -d estudos-pessoais/.obsidian && ! -L estudos-pessoais ]] || { echo 'Destino existente não reconhecido. Nada alterado.' >&2; exit 1; }
  echo 'Cofre existente preservado.'
else
  tmp=$(mktemp -d .estudos-XXXXXXXX)
  trap 'rm -rf -- "$tmp"' EXIT
  cp -R modelo/. "$tmp/"
  [[ ! -e estudos-pessoais && ! -L estudos-pessoais ]]
  mv "$tmp" estudos-pessoais
fi
printf 'Abra esta pasta no Obsidian: %s/estudos-pessoais\n' "$PWD"
