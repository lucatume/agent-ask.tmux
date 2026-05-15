#!/usr/bin/env bats

setup() {
  source "${BATS_TEST_DIRNAME}/../scripts/agent-ask-tmux"
  export TMPDIR="$BATS_TEST_TMPDIR"
}

@test "queue_count is 0 for an untouched pane" {
  run queue_count "%1"
  [ "$status" -eq 0 ]
  [ "$output" -eq 0 ]
}

@test "queue_add appends entries and queue_count tracks them" {
  printf 'one\n' > "$BATS_TEST_TMPDIR/e1"
  printf 'two\n' > "$BATS_TEST_TMPDIR/e2"
  queue_add "%1" "$BATS_TEST_TMPDIR/e1"
  queue_add "%1" "$BATS_TEST_TMPDIR/e2"
  run queue_count "%1"
  [ "$output" -eq 2 ]
}

@test "queue_clear empties the queue" {
  printf 'x\n' > "$BATS_TEST_TMPDIR/e1"
  queue_add "%1" "$BATS_TEST_TMPDIR/e1"
  queue_clear "%1"
  run queue_count "%1"
  [ "$output" -eq 0 ]
}

@test "queues are independent per pane" {
  printf 'x\n' > "$BATS_TEST_TMPDIR/e1"
  queue_add "%1" "$BATS_TEST_TMPDIR/e1"
  run queue_count "%2"
  [ "$output" -eq 0 ]
}

@test "queue_add numbers above the highest entry, not the count" {
  printf 'a\n' > "$BATS_TEST_TMPDIR/e"
  queue_add "%1" "$BATS_TEST_TMPDIR/e"
  queue_add "%1" "$BATS_TEST_TMPDIR/e"
  queue_add "%1" "$BATS_TEST_TMPDIR/e"
  rm "$(queue_dir "%1")/002"
  printf 'fourth\n' > "$BATS_TEST_TMPDIR/e4"
  queue_add "%1" "$BATS_TEST_TMPDIR/e4"
  [ "$(cat "$(queue_dir "%1")/003")" = "a" ]
  [ "$(cat "$(queue_dir "%1")/004")" = "fourth" ]
}
