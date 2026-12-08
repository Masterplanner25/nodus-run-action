#!/usr/bin/env bash
# Inputs reach bash only through `env:` (#4). The runner substitutes an inputs
# expression into a `run:` script as text, before bash parses it, so anywhere but
# an env value it is shell code. Every line of action.yml that uses one must be
# `NAME: <expression>` under an `env:` block.
#
# A script rather than a workflow step: the workflow file cannot contain the
# expression syntax this greps for without GitHub trying to evaluate it.
set -euo pipefail

bad=$(grep -n '\${{ *inputs\.' action.yml \
  | grep -vE '^[0-9]+: +[A-Z_]+: \$\{\{ inputs\.[a-z-]+ \}\}$' || true)
if [ -n "$bad" ]; then
  echo "$bad"
  echo "::error file=action.yml::an input is used outside an env: value (lines above)"
  exit 1
fi
echo "ok: every input reaches a run: script through env"
