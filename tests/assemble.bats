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

@test "assemble_queue separates entries even when an entry lacks a trailing newline" {
  printf '> code a\nquestion a' > "$BATS_TEST_TMPDIR/e1"
  printf '> code b\nquestion b\n' > "$BATS_TEST_TMPDIR/e2"
  queue_add "%1" "$BATS_TEST_TMPDIR/e1"
  queue_add "%1" "$BATS_TEST_TMPDIR/e2"
  assemble_queue "%1" > "$BATS_TEST_TMPDIR/out"
  printf '> code a\nquestion a\n\n> code b\nquestion b\n' > "$BATS_TEST_TMPDIR/exp"
  diff "$BATS_TEST_TMPDIR/exp" "$BATS_TEST_TMPDIR/out"
}

@test "assemble_queue keeps order past entry 9 (zero-padded sort)" {
  local i
  for i in $(seq 1 12); do
    printf 'entry %s\n' "$i" > "$BATS_TEST_TMPDIR/src"
    queue_add "%1" "$BATS_TEST_TMPDIR/src"
  done
  assemble_queue "%1" > "$BATS_TEST_TMPDIR/out"
  [ "$(head -n1 "$BATS_TEST_TMPDIR/out")" = "entry 1" ]
  [ "$(tail -n1 "$BATS_TEST_TMPDIR/out")" = "entry 12" ]
}
