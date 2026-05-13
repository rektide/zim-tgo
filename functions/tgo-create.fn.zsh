# Usage: tgo-create <session> [working_dir]
# Idempotent: safe to run against any tmux session.
#   - creates session if missing (requires working_dir)
#   - starts $HARNESS (default: opencode) in window 0 if pane is at a shell prompt
#   - creates window 1 if missing
#   - selects window 0
tgo-create() {
  local session="$1"
  local project_dir="$2"
  local harness="${HARNESS:-opencode}"

  if [[ -z "$session" ]]; then
    echo "Usage: tgo-create <session> [working_dir]" >&2
    return 1
  fi

  if ! tmux has-session -t "$session" 2>/dev/null; then
    if [[ -z "$project_dir" ]]; then
      echo "tgo-create: session '${session}' not found and no working_dir given" >&2
      return 1
    fi
    tmux new-session -d -s "$session" -c "$project_dir"
  fi

  if [[ -z "$project_dir" ]]; then
    project_dir=$(tmux display-message -t "$session" -p '#{session_path}')
  else
    tmux set-option -t "$session" default-path "$project_dir" 2>/dev/null
  fi

  # window 0: ensure it exists, start $HARNESS if pane is idle
  local pane_cmd
  if pane_cmd=$(tmux display-message -t "${session}:0" -p '#{pane_current_command}' 2>/dev/null); then
    case "$pane_cmd" in
      *sh)
        tmux send-keys -t "${session}:0" "$harness" Enter
        ;;
    esac
  else
    tmux new-window -t "${session}:0" -c "$project_dir"
    tmux send-keys -t "${session}:0" "$harness" Enter
  fi

  # window 1: create if missing
  if ! tmux list-windows -t "$session" -F '#{window_index}' 2>/dev/null | grep -qx '1'; then
    tmux new-window -t "${session}:1" -c "$project_dir"
  fi

  tmux select-window -t "${session}:0"
}
