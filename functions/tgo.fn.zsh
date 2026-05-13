# Usage: tgo <project>
# Attach to (or create) a tmux session for ~/src/<project>.
# New sessions get: window 0 running $HARNESS (default: opencode), window 1 as a shell.
tgo() {
  local project="$1"
  local session="$project"
  local project_dir="$HOME/src/$project"

  if [[ -z "$project" ]]; then
    echo "Usage: tgo <project>" >&2
    return 1
  fi

  if [[ ! -d "$project_dir" ]]; then
    echo "tgo: ${project_dir} does not exist" >&2
    return 1
  fi

  if ! tmux has-session -t "$session" 2>/dev/null; then
    tgo-create "$session" "$project_dir" || return 1
  fi

  if [[ -n "$TMUX" ]]; then
    tmux switch-client -t "$session"
  else
    tmux attach-session -t "$session"
  fi
}
