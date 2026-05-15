test:
	bats tests/

lint:
	shellcheck agent-ask.tmux scripts/agent-ask-tmux

.PHONY: test lint
