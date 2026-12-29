#!/bin/sh
# Check, test and build ./bloodrun (terminal) and ./bloodrun-gui (window).
# Pass --tui to skip the window.
set -eu
cd "$(dirname "$0")"
export PATH="$HOME/.blood/bin:$PATH"
window_cc="${BLOOD_CC:-}"
# Optional, untracked: toolchain paths for this computer.
[ -f toolchain.local.sh ] && . ./toolchain.local.sh
blood check
blood test
blood build bloodrun.term.main -o bloodrun
[ "${1:-}" = "--tui" ] && exit 0
[ -n "$window_cc" ] && export BLOOD_CC="$window_cc"
blood build bloodrun.window.main -o bloodrun-gui
