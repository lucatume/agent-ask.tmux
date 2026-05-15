#!/usr/bin/env bats

setup() {
  source "${BATS_TEST_DIRNAME}/../scripts/agent-ask-tmux"
}

@test "has_question is true when a non-quote line exists" {
  printf '> quoted line\n\nwhy this?\n' > "$BATS_TEST_TMPDIR/f"
  run has_question "$BATS_TEST_TMPDIR/f"
  [ "$status" -eq 0 ]
}

@test "has_question is false for only quote and blank lines" {
  printf '> quoted line\n> more\n\n' > "$BATS_TEST_TMPDIR/f"
  run has_question "$BATS_TEST_TMPDIR/f"
  [ "$status" -ne 0 ]
}

@test "has_content is true for non-whitespace" {
  printf '  hi  \n' > "$BATS_TEST_TMPDIR/f"
  run has_content "$BATS_TEST_TMPDIR/f"
  [ "$status" -eq 0 ]
}

@test "has_content is false for whitespace only" {
  printf '   \n\n' > "$BATS_TEST_TMPDIR/f"
  run has_content "$BATS_TEST_TMPDIR/f"
  [ "$status" -ne 0 ]
}
