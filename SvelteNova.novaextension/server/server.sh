#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

exec 3>&1 4>&2

tee "$SCRIPT_DIR/stdin.log" | node "$SCRIPT_DIR/node_modules/.bin/svelteserver" --stdio 2> >(tee "$SCRIPT_DIR/stderr.log" >&4) | tee "$SCRIPT_DIR/stdout.log" >&3
