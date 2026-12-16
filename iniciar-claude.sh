#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
bash preparar.sh
cd estudos-pessoais
command -v claude >/dev/null || { echo 'Instale Claude Code: https://code.claude.com/docs/en/setup'; exit 1; }
exec claude --permission-mode default
