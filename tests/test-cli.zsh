#!/bin/zsh

set -eu

repo_root="${0:A:h:h}"
script="$repo_root/captive-portal-watch.command"

zsh -n "$script"

help_output="$("$script" --help)"
[[ "$help_output" == *"Detect when macOS is still connected to Wi-Fi"* ]]
[[ "$help_output" == *"--once"* ]]
[[ "$help_output" == *"--no-open"* ]]

set +e
"$script" --interval nope >/dev/null 2>&1
invalid_interval_exit=$?
"$script" --unknown-option >/dev/null 2>&1
unknown_option_exit=$?
CHECK_INTERVAL=0 "$script" --help >/dev/null 2>&1
invalid_environment_exit=$?
set -e

[[ "$invalid_interval_exit" -eq 2 ]]
[[ "$unknown_option_exit" -eq 2 ]]

# Help exits before environment validation by design.
[[ "$invalid_environment_exit" -eq 0 ]]

print "CLI checks passed."
