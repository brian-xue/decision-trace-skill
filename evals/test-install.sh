#!/bin/sh
# Test local copies without touching installed skills or requiring harness binaries.
set -eu

repo=$(CDPATH='' cd -P "$(dirname "$0")/.." && pwd)
sandbox=$(mktemp -d "${TMPDIR:-/tmp}/decision-trace.XXXXXXXX")
trap 'rm -rf "$sandbox"' EXIT
export HOME="$sandbox/test home"
unset CLAUDE_CONFIG_DIR XDG_CONFIG_HOME
project="$sandbox/test project"
mkdir -p "$HOME" "$project"
cd "$project"
install="$repo/install.sh"
skill=skills/decision-trace/SKILL.md

expect_failure() {
    if "$@" >"$sandbox/log" 2>&1; then
        printf 'Unexpected success: %s\n' "$*" >&2
        exit 1
    fi
}

"$install" all --dry-run
[ ! -e .agents ] && [ ! -e .claude ] || exit 1
expect_failure "$install" unknown
expect_failure "$install" codex --project
expect_failure "$install" codex --project ./missing
expect_failure "$install" all --project . --global
expect_failure "$install" claude --bogus

# A conflict in the second destination must leave the first untouched.
mkdir -p .claude/skills/decision-trace
printf 'local edits\n' >".claude/$skill"
expect_failure "$install" all
[ ! -e .agents ]
grep -qx 'local edits' ".claude/$skill"
"$install" all --force --dry-run
grep -qx 'local edits' ".claude/$skill"
"$install" all --force
cmp "$repo/SKILL.md" ".agents/$skill"
cmp "$repo/SKILL.md" ".claude/$skill"
"$install" claude | grep -q 'Already current'

for harness in codex claude-code opencode gemini copilot; do
    case $harness in
        codex) local_path=.agents; user_path=.agents ;;
        claude-code) local_path=.claude; user_path=.claude ;;
        opencode) local_path=.opencode; user_path=.config/opencode ;;
        gemini) local_path=.gemini; user_path=.gemini ;;
        copilot) local_path=.github; user_path=.copilot ;;
    esac
    mkdir "$project/$harness"
    wrapper="$repo/scripts/install-$harness.sh"
    "$wrapper" --project "$project/$harness"
    cmp "$repo/SKILL.md" "$project/$harness/$local_path/$skill"
    "$wrapper" --global
    cmp "$repo/SKILL.md" "$HOME/$user_path/$skill"
done

CLAUDE_CONFIG_DIR="$HOME/custom claude" "$install" claude --global
XDG_CONFIG_HOME="$HOME/custom config" "$install" opencode --global
cmp "$repo/SKILL.md" "$HOME/custom claude/$skill"
cmp "$repo/SKILL.md" "$HOME/custom config/opencode/$skill"

ln -s "$HOME" .github
expect_failure "$install" copilot --force
[ ! -e "$HOME/$skill" ]
mkdir -p .gemini/skills/decision-trace
ln -s "$sandbox/missing" ".gemini/$skill"
expect_failure "$install" gemini --force
[ ! -e "$sandbox/missing" ]
printf 'Installer checks passed.\n'
