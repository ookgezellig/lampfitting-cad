# Local addition (not upstream): shared setup for Windows (Git Bash) and repo-only use.
# Sourced by the other scripts.
_SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPO_ROOT="$(cd "$_SKILL_DIR/../../.." && pwd)"

# Windows programs cannot read /d/... or /tmp/... paths embedded in file contents.
to_native() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s\n' "$1"; fi; }

if [[ -n "${OPENSCAD_BIN:-}" ]]; then OPENSCAD="$OPENSCAD_BIN"
elif command -v openscad >/dev/null 2>&1; then OPENSCAD="$(command -v openscad)"
else OPENSCAD="/c/Program Files/OpenSCAD/openscad.com"; fi

if command -v cygpath >/dev/null 2>&1; then _SEP=';'; else _SEP=':'; fi
export OPENSCADPATH="$(to_native "$REPO_ROOT/libraries")$_SEP$(to_native "$_SKILL_DIR/templates")${OPENSCADPATH:+$_SEP$OPENSCADPATH}"
export PYTHONUTF8=1
