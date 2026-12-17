#!/usr/bin/env python3
"""
Scan symbol pages and rewrite the generated block in index.md.

Modes:
    python scripts/build_index.py
        Rebuild index.md.

    python scripts/build_index.py --next-order <category> [after_slug]
        Print the order value a new page in <category> should take so that
        it appears immediately after `after_slug`. If `after_slug` is empty
        the page is appended at the end of the category.
        When no integer gap exists, all pages in the category are rewritten
        with orders 10, 20, 30, ... and the new value is returned.
"""

import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SYMBOLS_DIR = ROOT / "symbols"
INDEX_FILE = ROOT / "index.md"

FM_RE = re.compile(r"^---\n(.*?)\n---\n", re.S)

CAT_TITLES = {
    "operations": "运算 / Operations",
}


def parse_front_matter(text: str) -> dict:
    """Very small YAML subset parser: key: value, plus [a, b] lists."""
    match = FM_RE.match(text)
    if not match:
        return {}
    data = {}
    for line in match.group(1).splitlines():
        line = line.strip()
        if not line or line.startswith("#") or ":" not in line:
            continue
        key, value = line.split(":", 1)
        key = key.strip()
        value = value.strip().strip('"').strip("'")
        if value.startswith("[") and value.endswith("]"):
            value = [item.strip() for item in value[1:-1].split(",") if item.strip()]
        data[key] = value
    return data


def write_front_matter_order(path: pathlib.Path, order: int) -> None:
    """Replace the `order:` line inside the front-matter of one file."""
    text = path.read_text(encoding="utf-8-sig")
    new_text = re.sub(r"(?m)^order:\s*\d+\s*$", f"order: {order}", text, count=1)
    path.write_text(new_text, encoding="utf-8")


def collect_pages() -> list:
    pages = []
    if not SYMBOLS_DIR.exists():
        return pages
    for path in sorted(SYMBOLS_DIR.rglob("*.md")):
        if path.name.upper() == "TEMPLATE.MD":
            continue
        fm = parse_front_matter(path.read_text(encoding="utf-8-sig"))
        pages.append(
            {
                "order": int(fm.get("order", 9999)),
                "symbol": str(fm.get("symbol", "")).replace("|", "&#124;"),
                "name_zh": fm.get("name_zh", ""),
                "name_en": fm.get("name_en", ""),
                "category": fm.get("category", "other"),
                "slug": path.stem,
                "path": path,
                "file": path.relative_to(ROOT).as_posix(),
            }
        )
    return pages


def next_order(category: str, after_slug: str) -> int:
    """Return a suitable order value and renumber the category if needed."""
    pages = [p for p in collect_pages() if p["category"] == category]
    pages.sort(key=lambda p: (p["order"], p["slug"]))

    if not after_slug:
        last = pages[-1]["order"] if pages else 0
        return last + 10

    idx = next((i for i, p in enumerate(pages) if p["slug"] == after_slug), None)
    if idx is None:
        last = pages[-1]["order"] if pages else 0
        return last + 10

    if idx == len(pages) - 1:
        return pages[idx]["order"] + 10

    before = pages[idx]["order"]
    after = pages[idx + 1]["order"]
    if after - before > 1:
        return before + (after - before) // 2

    for i, page in enumerate(pages, start=1):
        new_val = i * 10
        if page["order"] != new_val:
            write_front_matter_order(page["path"], new_val)
            page["order"] = new_val

    pages.sort(key=lambda p: (p["order"], p["slug"]))
    idx = next(i for i, p in enumerate(pages) if p["slug"] == after_slug)
    return pages[idx]["order"] + 10


def render(pages: list) -> str:
    grouped = {}
    for page in pages:
        grouped.setdefault(page["category"], []).append(page)

    out = ["# 符号 / Symbols\n"]
    for category in sorted(grouped):
        title = CAT_TITLES.get(category, f"{category} / {category}")
        out.append(f"## {title}\n")
        out.append("| Order | Symbol | 中文 | English | File |")
        out.append("|:---:|:---:|:---|:---|:---|")
        for page in sorted(grouped[category], key=lambda item: item["order"]):
            out.append(
                f"| {page['order']} | `{page['symbol']}` | {page['name_zh']} | "
                f"{page['name_en']} | [{page['file']}](./{page['file']}) |"
            )
        out.append("")
    return "\n".join(out)


def rebuild_index() -> None:
    pages = collect_pages()
    text = INDEX_FILE.read_text(encoding="utf-8-sig")
    new_text = re.sub(
        r"(<!-- INDEX:START -->).*?(<!-- INDEX:END -->)",
        lambda m: m.group(1) + "\n" + render(pages) + "\n" + m.group(2),
        text,
        flags=re.S,
    )
    INDEX_FILE.write_text(new_text, encoding="utf-8")
    print(f"index.md updated: {len(pages)} pages")


def main() -> None:
    if len(sys.argv) >= 2 and sys.argv[1] == "--next-order":
        if len(sys.argv) < 3:
            print("usage: build_index.py --next-order <category> [after_slug]", file=sys.stderr)
            raise SystemExit(2)
        category = sys.argv[2]
        after_slug = sys.argv[3] if len(sys.argv) >= 4 else ""
        print(next_order(category, after_slug))
        return

    rebuild_index()


if __name__ == "__main__":
    main()