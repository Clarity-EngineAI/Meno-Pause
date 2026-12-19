#!/usr/bin/env bash
# Runs after every Edit or Write in Claude Code.
# Runs the "typecheck" and "lint" npm scripts if package.json defines them.
# Exits 0 (silent) when there is no package.json or no such scripts yet.
# Exits 0 with a note when dependencies are not installed.
# Exits 2 on failure so Claude sees the errors and fixes them.

set -u
cd "${CLAUDE_PROJECT_DIR:-$(pwd)}" || exit 0

[ -f package.json ] || exit 0
if [ ! -d node_modules ]; then
  echo "check.sh: skipped typecheck/lint, node_modules missing (run npm install)" >&2
  exit 0
fi

has_script() {
  grep -Eq "\"$1\"[[:space:]]*:" package.json
}

failed=0
for script in typecheck lint; do
  if has_script "$script"; then
    if ! out=$(npm run --silent "$script" 2>&1); then
      echo "npm run $script failed:" >&2
      echo "$out" | tail -n 40 >&2
      failed=1
    fi
  fi
done

[ "$failed" -eq 0 ] || exit 2
exit 0
