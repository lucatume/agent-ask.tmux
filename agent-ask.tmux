#!/usr/bin/env bash
# agent-ask.tmux — TPM entry point: read options, bind keys.

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKER="$CURRENT_DIR/scripts/agent-ask-tmux"

# Read a global tmux option, falling back to a default.
tmux_opt() {
  local v
  v="$(tmux show-option -gqv "$1" 2>/dev/null || true)"
  echo "${v:-$2}"
}

capture_key="$(tmux_opt @agent-ask-capture-key C-a)"
flush_key="$(tmux_opt @agent-ask-flush-key f)"
clear_key="$(tmux_opt @agent-ask-clear-key C-f)"

tmux bind-key -T copy-mode-vi "$capture_key" send-keys -X copy-pipe-and-cancel \
  "'$WORKER' capture '#{pane_id}'"
tmux bind-key "$flush_key" run-shell -b "'$WORKER' flush '#{pane_id}'"
tmux bind-key "$clear_key" run-shell "'$WORKER' clear '#{pane_id}'"
