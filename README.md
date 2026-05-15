# agent-ask.tmux

Queue questions about an agent CLI's tmux scrollback and flush them as one
payload back into that pane. A tmux-native counterpart to
[agent-ask.nvim](https://github.com/lucatume/agent-ask.nvim).

While in tmux copy-mode on a pane running an agent CLI (claude, codex, aider,
pi), select scrollback text and press `C-a`. A popup opens `nvim` on the
selection, quoted email-style; type a question below it and write the file to
queue it. Repeat to accumulate. Press `prefix + f` to open the whole queue in
one `nvim` popup for review; write the file to paste it into the agent pane,
quit without writing to abort.

## Requirements

- tmux inside a session, with `display-popup` (tmux 3.2+)
- `nvim`
- an agent CLI running in the pane

## Installation

With [TPM](https://github.com/tmux-plugins/tpm), add to `~/.tmux.conf`:

    set -g @plugin 'lucatume/agent-ask.tmux'

Then `prefix + I`.

## Usage

- `C-a` (in copy-mode-vi) — capture the selection, compose a question in a
  popup. Write the file (`:w` then `:q`, or `:wq`) to queue it; quit without
  writing (`:q` / `:q!`) to discard.
- `prefix + f` — flush: review the assembled queue in a popup. Edit freely,
  delete lines to drop entries, type a trailing prompt at the bottom. Write
  the file to send and clear the queue; quit without writing to abort.
- `prefix + C-f` — clear the queue without sending.

The queue is per-pane. Capture and flush both act on the current pane; they
refuse if the pane is sitting at a shell prompt, so you do not paste a prompt
into a shell. The plugin never starts an agent.

## Configuration

Set before the `run` line of TPM in `~/.tmux.conf`:

| Option                   | Default                 | Purpose                       |
|--------------------------|-------------------------|-------------------------------|
| `@agent-ask-capture-key` | `C-a`                   | copy-mode-vi key to capture   |
| `@agent-ask-flush-key`   | `f`                     | prefix key to flush/review    |
| `@agent-ask-clear-key`   | `C-f`                   | prefix key to clear the queue |
| `@agent-ask-shells`      | `zsh bash fish sh dash ksh tcsh` | shells that block capture/flush |

## Development

    make test   # bats suite
    make lint   # shellcheck
