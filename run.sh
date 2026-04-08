#!/usr/bin/env bash

set -euo pipefail

root="$(cd -- "$(dirname -- "$0")" && pwd)"
tmp="$root/.tmp/profile"
log_dir="$root/logs"
log_file="$log_dir/opencode-repro-$(date +%Y%m%d-%H%M%S).log"
bin="${OPENCODE_BIN:-$(command -v opencode)}"

mkdir -p "$tmp/.config" "$tmp/.local/share" "$tmp/.cache" "$tmp/.local/state"
mkdir -p "$log_dir"

printf 'using opencode binary: %s\n' "$bin"
"$bin" --version
printf 'writing log to %s\n' "$log_file"

env \
  HOME="$tmp" \
  XDG_CONFIG_HOME="$tmp/.config" \
  XDG_DATA_HOME="$tmp/.local/share" \
  XDG_CACHE_HOME="$tmp/.cache" \
  XDG_STATE_HOME="$tmp/.local/state" \
  OPENCODE_CONFIG_DIR="$root/config/.opencode" \
  OPENCODE_DISABLE_PROJECT_CONFIG=1 \
  "$bin" --print-logs "$@" 2>&1 | tee "$log_file"
