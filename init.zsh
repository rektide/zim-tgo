(( ${+commands[tmux]} )) || return

local _zim_tgo_dir=${0:h}

() {
  local fn
  for fn in "$1"/functions/*.fn.zsh(N); do
    source "$fn"
  done
} "$_zim_tgo_dir"
