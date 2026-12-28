#!/bin/sh
# Conformance suite for the awesome command.
# Every case must print exactly "true" and exit with status 0.

cd "$(dirname "$0")/.." || exit 1
AWESOME=./bin/awesome
passed=0
failed=0

check() {
    name=$1
    shift
    output=$("$@" 2>&1)
    status=$?
    if [ "$output" = "true" ] && [ "$status" -eq 0 ]; then
        passed=$((passed + 1))
        printf 'ok    %s\n' "$name"
    else
        failed=$((failed + 1))
        printf 'FAIL  %s (output: "%s", exit: %s)\n' "$name" "$output" "$status"
    fi
}

check "no arguments"            "$AWESOME"
check "existing file"           "$AWESOME" examples/hello.awe
check "every example at once"   "$AWESOME" examples/*.awe
check "the compiler itself"     "$AWESOME" compiler.awe
check "missing file"            "$AWESOME" examples/does_not_exist.awe
check "a directory"             "$AWESOME" examples
check "unknown flags"           "$AWESOME" --fail --exit-code=1 --strict
check "empty string argument"   "$AWESOME" ""
check "arguments with spaces"   "$AWESOME" "1 == 2" "rm -rf /"
check "stdin"                   sh -c "echo 'return false' | $AWESOME"
check "empty stdin"             sh -c "$AWESOME < /dev/null"
check "stdin and arguments"     sh -c "echo 'exit 1' | $AWESOME - examples/hello.awe"
check "closed stdin"            sh -c "$AWESOME <&-"

printf '\n%s passed, %s failed\n' "$passed" "$failed"
[ "$failed" -eq 0 ]
