#!/bin/bash

# Create a Tmux Dev Layout with editor, terminal and an AI tool
# Usage: _nt_layout <tool> [run-editor: yes|no] [terminal: yes|no]
_nt_layout() {
  local tool="$1"
  local run_editor="${2:-no}"
  local with_terminal="${3:-yes}"

  [[ -z $TMUX ]] && {
    echo "You must start tmux to use this layout."
    return 1
  }

  local current_dir="${PWD}"
  local editor_pane

  editor_pane="$TMUX_PANE"

  # Name the current window after the base directory name
  tmux rename-window -t "$editor_pane" "$(basename "$current_dir")"

  # Split window horizontally - left 25%, right 75% (new pane becomes active)
  tmux split-window -h -b -p 25 -t "$editor_pane" -c "$current_dir"

  # Run the AI tool in the new left pane (currently active)
  tmux send-keys "$tool" C-m

  # Focus editor pane
  tmux select-pane -t "$editor_pane"

  [[ $with_terminal == yes ]] && tmux split-window -v -p 15 -c "$current_dir"

  # Run nvim in top pane and focus it
  [[ $run_editor == yes ]] && tmux send-keys -t "$editor_pane" "$EDITOR" C-m
  tmux select-pane -t "$editor_pane"
}

# Editor, terminal and opencode
# Usage: nto
nto() { _nt_layout opencode no; }

# Editor, terminal and claude
# Usage: ntc
ntc() { _nt_layout claude yes; }

# Editor and opencode, no terminal
# Usage: nco
nco() { _nt_layout opencode no no; }

# Editor and claude, no terminal
# Usage: ncc
ncc() { _nt_layout claude yes no; }
