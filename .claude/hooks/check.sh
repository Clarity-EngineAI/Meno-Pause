#!/usr/bin/env bash
# Runs after every Edit or Write in Claude Code.
# Runs the "typecheck" and "lint" npm scripts if package.json defines them.
# Exits 0 (silent) when there is no package.json or no such scripts yet.
# Exits 2 on failure so Claude sees the errors and fixes them.

set -u
cd "${CLAUDE_PROJECT_DIR:-$(pwd)}" || exit 0

[ -f package.json ] || exit 0
[ -d node_modules ] || exit 0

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
