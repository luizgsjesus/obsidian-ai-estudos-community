#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
command -v gh >/dev/null || { echo 'Instale GitHub CLI: https://cli.github.com/'; exit 1; }
command -v git >/dev/null || exit 1
gh auth status >/dev/null 2>&1 || gh auth login --web --git-protocol https
owner=$(gh api user --jq .login)
repo="$owner/obsidian-ai-estudos-community"
if gh repo view "$repo" >/dev/null 2>&1; then echo 'Repositorio ja existe. Nenhuma alteracao feita.'; exit 1; fi
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
while IFS= read -r file; do
  [[ -f "$file" && ! -L "$file" ]] || exit 1
  mkdir -p "$stage/$(dirname "$file")"
  cp -- "$file" "$stage/$file"
done < DISTRIBUICAO.txt
cp DISTRIBUICAO.txt "$stage/"
cd "$stage"
git init -b main
git add -- .
git -c user.name="$owner" -c user.email="$(gh api user --jq .id)+$owner@users.noreply.github.com" commit -m 'Community 0.1.1: kit inicial'
gh repo create "$repo" --public --source=. --remote=origin --push
gh release create v0.1.1 --repo "$repo" --target main --prerelease --title 'Community 0.1.1 (previa)' --notes 'Kit inicial. Homologacao interativa em Windows pendente.'
echo "https://github.com/$repo"
