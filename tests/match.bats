#!/usr/bin/env bats

setup() {
  source "${BATS_TEST_DIRNAME}/../scripts/agent-ask-tmux"
}

@test "command_in_list matches a listed word" {
  run command_in_list "zsh" "zsh bash fish"
  [ "$status" -eq 0 ]
}

@test "command_in_list rejects an unlisted word" {
  run command_in_list "claude" "zsh bash fish"
  [ "$status" -ne 0 ]
}

@test "command_in_list does not substring-match" {
  run command_in_list "zs" "zsh bash fish"
  [ "$status" -ne 0 ]
}
