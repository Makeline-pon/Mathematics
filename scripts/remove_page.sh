#!/usr/bin/env bash
#
# Remove a symbol page and rebuild index.md.
#
# Usage:
#   bash scripts/remove_page.sh <slug> [category]
#
# Arguments:
#   slug      Page id (file name without .md), e.g. subtraction
#   category  Optional subdirectory under symbols/. If omitted, all categories
#             are searched and every matching <slug>.md is removed.
#
# Example:
#   bash scripts/remove_page.sh multiplication operations
#
# The script deletes the file, then runs build_index.py to refresh index.md.
# It does not rewrite links in other pages; run check_links.py afterwards.

set -euo pipefail

die() {
    echo "error: $*" >&2
    exit 1
}

# Detect Python.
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
  bash scripts/remove_page.sh <slug> [category]

Examples:
  bash scripts/remove_page.sh multiplication
  bash scripts/remove_page.sh multiplication operations
EOF
}

if [[ $# -lt 1 ]]; then
    usage >&2
    die "slug is required"
fi

SLUG="$1"
CATEGORY="${2:-}"

[[ "$SLUG" =~ ^[A-Za-z0-9._-]+$ ]] || die "slug must contain only ASCII letters, digits, dot, underscore, hyphen"
[[ -z "$CATEGORY" || "$CATEGORY" =~ ^[A-Za-z0-9._-]+$ ]] || die "category must be a simple directory name"

echo "[1/4] locate page"
TARGETS=()

if [[ -n "$CATEGORY" ]]; then
    candidate="symbols/${CATEGORY}/${SLUG}.md"
    if [[ -f "$candidate" ]]; then
        TARGETS+=("$candidate")
    fi
else
    while IFS= read -r -d '' file; do
        TARGETS+=("$file")
    done < <(find symbols -type f -name "${SLUG}.md" -print0 2>/dev/null || true)
fi

if [[ ${#TARGETS[@]} -eq 0 ]]; then
    die "page not found: ${SLUG}.md (category: ${CATEGORY:-any})"
fi

echo "      found ${#TARGETS[@]} file(s):"
for t in "${TARGETS[@]}"; do
    echo "      $t"
done

echo "[2/4] delete file(s)"
for t in "${TARGETS[@]}"; do
    rm -f -- "$t"
    echo "      removed $t"
done

echo "[3/4] rebuild index.md"
"${PY_CMD[@]}" scripts/build_index.py

echo "[4/4] check links (non-fatal)"
if ! "${PY_CMD[@]}" scripts/check_links.py; then
    echo "warning: dead links remain; update pages that referenced the removed symbol." >&2
fi

echo "done: removed ${SLUG}"