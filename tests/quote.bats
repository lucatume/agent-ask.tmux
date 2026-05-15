#!/usr/bin/env bats

setup() {
  source "${BATS_TEST_DIRNAME}/../scripts/agent-ask-tmux"
}

@test "quote_selection prefixes each line and ends with a blank line" {
  printf 'foo\nbar\n' | quote_selection > "$BATS_TEST_TMPDIR/out"
  printf '> foo\n> bar\n\n' > "$BATS_TEST_TMPDIR/exp"
  diff "$BATS_TEST_TMPDIR/exp" "$BATS_TEST_TMPDIR/out"
}

@test "quote_selection quotes an empty line as a bare marker" {
  printf 'a\n\nb\n' | quote_selection > "$BATS_TEST_TMPDIR/out"
  printf '> a\n> \n> b\n\n' > "$BATS_TEST_TMPDIR/exp"
  diff "$BATS_TEST_TMPDIR/exp" "$BATS_TEST_TMPDIR/out"
}
