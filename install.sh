#!/bin/sh
set -eu

usage() {
    cat <<'HELP'
Usage: ./install.sh HARNESS [--project DIR | --global] [--dry-run] [--force]

Harness: codex, claude-code (claude), opencode, gemini, copilot, all
  --project DIR  Install in an existing project (default: current directory).
  --global       Install for the current user across projects.
  --dry-run      Show destinations and detect conflicts without writing.
  --force        Replace a different regular SKILL.md at the destination.
  --help         Show this help.

"all" uses the shared .agents and Claude Code skills directories.
HELP
}

fail() {
    printf 'decision-trace: %s\n' "$*" >&2
    exit 1
}

case ${1:-} in
    --help|-h) usage; exit 0 ;;
    '') usage >&2; exit 1 ;;
    claude) harness=claude-code ;;
    codex|claude-code|opencode|gemini|copilot|all) harness=$1 ;;
    *) fail "Unknown harness '$1'. See --help." ;;
esac
shift

scope=
project=.
dry_run=false
force=false
while [ "$#" -gt 0 ]; do
    case $1 in
        --project)
            [ -z "$scope" ] || fail "Choose only one scope."
            [ "$#" -ge 2 ] && [ -d "$2" ] || fail "--project needs an existing directory."
            scope=project
            project=$2
            shift ;;
        --global)
            [ -z "$scope" ] || fail "Choose only one scope."
            scope=global ;;
        --dry-run) dry_run=true ;;
        --force) force=true ;;
        --help|-h) usage; exit 0 ;;
        *) fail "Unknown option '$1'. See --help." ;;
    esac
    shift
done

source_file=$(CDPATH='' cd -P "$(dirname "$0")" && pwd)/SKILL.md
[ -s "$source_file" ] && [ -r "$source_file" ] || fail "Cannot read $source_file"

if [ "$scope" = global ]; then
    [ -n "${HOME:-}" ] || fail "HOME is required for --global."
    root=$HOME
    claude_dir=${CLAUDE_CONFIG_DIR:-"$root/.claude"}
    opencode_dir=${XDG_CONFIG_HOME:-"$root/.config"}/opencode
    copilot_dir=$root/.copilot
else
    case $project in -*) project=./$project ;; esac
    root=$(CDPATH='' cd -P "$project" && pwd)
    claude_dir=$root/.claude
    opencode_dir=$root/.opencode
    copilot_dir=$root/.github
fi

case $harness in
    codex) set -- "$root/.agents" ;;
    claude-code) set -- "$claude_dir" ;;
    opencode) set -- "$opencode_dir" ;;
    gemini) set -- "$root/.gemini" ;;
    copilot) set -- "$copilot_dir" ;;
    all) set -- "$root/.agents" "$claude_dir" ;;
esac

# Check every destination before writing any part of a multi-harness install.
for base do
    dir=$base/skills/decision-trace
    file=$dir/SKILL.md
    for parent in "$base" "$base/skills" "$dir"; do
        if [ "$scope" != global ] && [ -L "$parent" ]; then
            fail "Refusing to follow a project symlink at $parent"
        fi
        if [ -e "$parent" ] && [ ! -d "$parent" ]; then
            fail "Expected a directory at $parent"
        fi
    done
    [ ! -L "$dir" ] && [ ! -L "$file" ] || fail "Refusing a linked skill at $dir"
    if [ -e "$file" ]; then
        [ -f "$file" ] || fail "Expected a regular file at $file"
        if ! cmp -s "$source_file" "$file" && [ "$force" = false ]; then
            fail "Different file at $file. Review it before using --force."
        fi
    fi
done

for base do
    dir=$base/skills/decision-trace
    file=$dir/SKILL.md
    if [ -f "$file" ] && cmp -s "$source_file" "$file"; then
        printf 'Already current: %s\n' "$file"
    elif [ "$dry_run" = true ]; then
        printf 'Would install: %s\n' "$file"
    else
        mkdir -p "$dir"
        tmp=$(mktemp "$dir/.decision-trace.XXXXXXXX")
        trap 'rm -f "$tmp"' EXIT
        cp "$source_file" "$tmp"
        chmod 644 "$tmp"
        mv -f "$tmp" "$file"
        trap - EXIT
        printf 'Installed: %s\n' "$file"
    fi
done
