#!/usr/bin/env bats

setup() {
  source "${BATS_TEST_DIRNAME}/../scripts/agent-ask-tmux"
}

@test "is_agent_command matches a listed agent" {
  run is_agent_command "claude" "claude codex aider pi"
  [ "$status" -eq 0 ]
}

@test "is_agent_command rejects a shell" {
  run is_agent_command "zsh" "claude codex aider pi"
  [ "$status" -ne 0 ]
}

@test "is_agent_command does not substring-match" {
  run is_agent_command "cla" "claude codex aider pi"
  [ "$status" -ne 0 ]
}
