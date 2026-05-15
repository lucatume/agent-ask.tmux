#!/usr/bin/env bats

setup() {
  source "${BATS_TEST_DIRNAME}/../scripts/agent-ask-tmux"
  export TMPDIR="$BATS_TEST_TMPDIR"
}

@test "assemble_queue joins entries in order with a blank line between" {
  printf '> code a\nquestion a\n' > "$BATS_TEST_TMPDIR/e1"
  printf '> code b\nquestion b\n' > "$BATS_TEST_TMPDIR/e2"
  queue_add "%1" "$BATS_TEST_TMPDIR/e1"
  queue_add "%1" "$BATS_TEST_TMPDIR/e2"
  assemble_queue "%1" > "$BATS_TEST_TMPDIR/out"
  printf '> code a\nquestion a\n\n> code b\nquestion b\n' > "$BATS_TEST_TMPDIR/exp"
  diff "$BATS_TEST_TMPDIR/exp" "$BATS_TEST_TMPDIR/out"
}

@test "assemble_queue of an empty queue produces nothing" {
  run assemble_queue "%9"
  [ "$status" -eq 0 ]
  [ -z "$output" ]
}
