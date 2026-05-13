#!/usr/bin/env zsh
# install.sh — inject tgo sourcing into ~/.zshrc via block-in-file
#
# Requires: block-in-file
# Idempotent: safe to re-run, block content is updated in place.

set -euo pipefail

TGO_HOME="${0:A:h}"
zshrc="${ZDOTDIR:-$HOME}/.zshrc"

if ! (( ${+commands[block-in-file]} )); then
  echo "install: block-in-file not found" >&2
  return 1
fi

content=$(cat <<EOF
if [[ -z "\$TGO_HOME" ]]; then
  TGO_HOME="${TGO_HOME}"
fi
source "\${TGO_HOME}/init.zsh"
EOF
)

echo "$content" \
  | block-in-file \
    -n tgo \
    -i - \
    --create file \
    "$zshrc"

echo "installed tgo block in ${zshrc}"
