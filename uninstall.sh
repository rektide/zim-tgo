#!/usr/bin/env zsh
# uninstall.sh — remove tgo block from ~/.zshrc

set -euo pipefail

zshrc="${ZDOTDIR:-$HOME}/.zshrc"

if [[ ! -f "$zshrc" ]]; then
  echo "uninstall: ${zshrc} not found" >&2
  return 1
fi

sed -i '/^# tgo start$/,/^# tgo end$/d' "$zshrc"

echo "removed tgo block from ${zshrc}"
