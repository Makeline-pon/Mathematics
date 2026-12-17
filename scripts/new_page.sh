#!/usr/bin/env bash
#
# Create a new symbol page from TEMPLATE.md and rebuild index.md.
#
# Modes:
#   Positional (default):
#     bash scripts/new_page.sh <slug> <symbol> <name_zh> <name_en> <category> [after_slug] [tags]
#
#   From file (recommended on Windows to avoid encoding issues):
#     bash scripts/new_page.sh --from-file <path>
#     The file must be UTF-8 and contain one value per line:
#       line 1: slug
#       line 2: symbol
#       line 3: name_zh
#       line 4: name_en
#       line 5: category
#       line 6: after_slug (use "-" to append at end)
#       line 7: tags (optional, default "arithmetic")
#
#   Interactive (real terminal only):
#     bash scripts/new_page.sh --ask
#
# after_slug:
#   Insert after this slug in index.md. Use "-" or "none" to append at the end.
#
# Default mode never blocks on stdin. Missing arguments print usage and exit.

set -euo pipefail

die() {
    echo "error: $*" >&2
    exit 1
}

# Detect Python as an array so "py -3" works correctly.
PY_CMD=()
for candidate in python python3; do
    if command -v "$candidate" >/dev/null 2>&1; then
        PY_CMD=("$candidate")
        break
    fi
done
if [[ ${#PY_CMD[@]} -eq 0 ]] && command -v py >/dev/null 2>&1; then
    if py -3 --version >/dev/null 2>&1; then
        PY_CMD=(py -3)
    fi
fi
[[ ${#PY_CMD[@]} -gt 0 ]] || die "python not found in PATH"

usage() {
    cat <<'EOF'
Usage:
  bash scripts/new_page.sh <slug> <symbol> <name_zh> <name_en> <category> [after_slug] [tags]
  bash scripts/new_page.sh --from-file <path>
  bash scripts/new_page.sh --ask

Arguments:
  slug        Permanent page id, ASCII letters/digits/dot/underscore/hyphen
  symbol      Mathematical symbol, e.g. "-" or "×"
  name_zh     Chinese name
  name_en     English name
  category    Subdirectory under symbols/, e.g. operations
  after_slug  Insert after this slug in index.md; use "-" to append at the end
  tags        Optional comma-separated tags, default: arithmetic

Examples:
  bash scripts/new_page.sh subtraction "−" "减法" "Subtraction" operations addition "arithmetic,binary"
  bash scripts/new_page.sh summation "∑" "求和" "Summation" operations -
EOF
}

ask() {
    local prompt="$1" default="${2:-}" reply
    if [[ -n "$default" ]]; then
        read -r -p "$prompt [$default]: " reply
        echo "${reply:-$default}"
    else
        read -r -p "$prompt: " reply
        echo "$reply"
    fi
}

ASK_MODE=0
FROM_FILE=0

# ---- mode selection -------------------------------------------------------

if [[ "${1:-}" == "--ask" ]]; then
    if [[ ! -t 0 ]]; then
        die "--ask requires an interactive terminal; pass positional arguments or --from-file instead"
    fi
    ASK_MODE=1
    shift
elif [[ "${1:-}" == "--from-file" ]]; then
    [[ $# -ge 2 ]] || die "--from-file requires a path"
    PARAM_FILE="$2"
    [[ -f "$PARAM_FILE" ]] || die "param file not found: $PARAM_FILE"
    # Read one line per parameter, strip trailing CR from CRLF files.
    mapfile -t PARAMS < <(tr -d '\r' < "$PARAM_FILE")
    SLUG="${PARAMS[0]:-}"
    SYMBOL="${PARAMS[1]:-}"
    NAME_ZH="${PARAMS[2]:-}"
    NAME_EN="${PARAMS[3]:-}"
    CATEGORY="${PARAMS[4]:-}"
    AFTER_RAW="${PARAMS[5]:--}"
    TAGS="${PARAMS[6]:-arithmetic}"
    FROM_FILE=1
    shift 2
fi

# ---- positional arguments -------------------------------------------------

if [[ $ASK_MODE -eq 0 && $FROM_FILE -eq 0 ]]; then
    if [[ $# -lt 5 ]]; then
        usage >&2
        die "expected at least 5 arguments"
    fi
    SLUG="$1"
    SYMBOL="$2"
    NAME_ZH="$3"
    NAME_EN="$4"
    CATEGORY="$5"
    AFTER_RAW="${6:-}"
    TAGS="${7:-}"
fi

# ---- interactive prompts --------------------------------------------------

if [[ $ASK_MODE -eq 1 ]]; then
    [[ -n "${SLUG:-}" ]] || SLUG=$(ask "slug (page id, English, no spaces)")
    [[ -n "${SYMBOL:-}" ]] || SYMBOL=$(ask "symbol (e.g. - or ×)")
    [[ -n "${NAME_ZH:-}" ]] || NAME_ZH=$(ask "Chinese name")
    [[ -n "${NAME_EN:-}" ]] || NAME_EN=$(ask "English name")
    [[ -n "${CATEGORY:-}" ]] || CATEGORY=$(ask "category (subdirectory under symbols/)" "operations")
    [[ -n "${AFTER_RAW:-}" ]] || AFTER_RAW=$(ask "insert after which slug (- for end)" "-")
    [[ -n "${TAGS:-}" ]] || TAGS=$(ask "tags (comma separated)" "arithmetic")
fi

# ---- defaults and normalization -------------------------------------------

[[ -n "${AFTER_RAW:-}" ]] || AFTER_RAW="-"
[[ -n "${TAGS:-}" ]] || TAGS="arithmetic"

# "-" or "none" means append at the end.
if [[ "$AFTER_RAW" == "-" || "${AFTER_RAW,,}" == "none" ]]; then
    AFTER_SLUG=""
else
    AFTER_SLUG="$AFTER_RAW"
fi

# ---- validation -----------------------------------------------------------

[[ -n "${SLUG:-}" ]] || die "slug is required"
[[ "$SLUG" =~ ^[A-Za-z0-9._-]+$ ]] || die "slug must contain only ASCII letters, digits, dot, underscore, hyphen"
[[ -n "${SYMBOL:-}" ]] || die "symbol is required"
[[ -n "${NAME_ZH:-}" ]] || die "Chinese name is required"
[[ -n "${NAME_EN:-}" ]] || die "English name is required"
[[ -n "${CATEGORY:-}" ]] || die "category is required"
[[ "$CATEGORY" =~ ^[A-Za-z0-9._-]+$ ]] || die "category must be a simple directory name"

TEMPLATE="TEMPLATE.md"
DEST_DIR="symbols/${CATEGORY}"
DEST="${DEST_DIR}/${SLUG}.md"

[[ -f "$TEMPLATE" ]] || die "template not found: $TEMPLATE"
[[ ! -e "$DEST" ]] || die "file already exists: $DEST"

# ---- report and build -----------------------------------------------------

echo "[1/6] arguments"
echo "      slug      : $SLUG"
echo "      symbol    : $SYMBOL"
echo "      name_zh   : $NAME_ZH"
echo "      name_en   : $NAME_EN"
echo "      category  : $CATEGORY"
echo "      after     : ${AFTER_SLUG:-<end>}"
echo "      tags      : $TAGS"

echo "[2/6] compute order via build_index.py"
if [[ -n "$AFTER_SLUG" ]]; then
    if ! ORDER=$("${PY_CMD[@]}" scripts/build_index.py --next-order "$CATEGORY" "$AFTER_SLUG"); then
        die "build_index.py --next-order failed"
    fi
else
    if ! ORDER=$("${PY_CMD[@]}" scripts/build_index.py --next-order "$CATEGORY"); then
        die "build_index.py --next-order failed"
    fi
fi

if [[ ! "$ORDER" =~ ^[0-9]+$ ]]; then
    die "unexpected output from build_index.py --next-order: '$ORDER' (update build_index.py to support --next-order)"
fi
echo "      order     : $ORDER"

echo "[3/6] create directory"
mkdir -p "$DEST_DIR"
echo "      $DEST_DIR"

echo "[4/6] render template"
"${PY_CMD[@]}" - "$TEMPLATE" "$DEST" "$SLUG" "$SYMBOL" "$NAME_ZH" "$NAME_EN" "$ORDER" "$CATEGORY" "$TAGS" <<'PY'
import pathlib
import sys

tpl, dest, slug, symbol, name_zh, name_en, order, category, tags = sys.argv[1:10]
text = pathlib.Path(tpl).read_text(encoding="utf-8")

repl = {
    "{{id}}": slug,
    "{{symbol}}": symbol,
    "{{name_zh}}": name_zh,
    "{{name_en}}": name_en,
    "{{order}}": str(order),
    "{{category}}": category,
    "{{tags}}": tags,
}
for key, value in repl.items():
    text = text.replace(key, value)

if "{{" in text:
    sys.stderr.write("error: unresolved placeholder in template after replacement; update TEMPLATE.md\n")
    sys.exit(1)

path = pathlib.Path(dest)
path.parent.mkdir(parents=True, exist_ok=True)
path.write_text(text, encoding="utf-8")
print(f"      wrote {dest} ({len(text)} bytes)")
PY

echo "[5/6] rebuild index.md"
"${PY_CMD[@]}" scripts/build_index.py

echo "[6/6] done"
echo "new page: $DEST"
echo "next: python scripts/check_links.py"