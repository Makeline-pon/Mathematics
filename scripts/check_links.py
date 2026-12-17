#!/usr/bin/env python3
"""
Report relative markdown links that point to missing files.

Usage:
    python3 scripts/check_links.py
Exit code 1 if any dead link is found.
"""

import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent

# Capture relative markdown link targets ending in .md.
LINK_RE = re.compile(r"\[[^\]]*\]\((\./[^)]+\.md)\)")


def main() -> None:
    bad = []
    for path in ROOT.rglob("*.md"):
        if path.name.upper() == "TEMPLATE.MD":
            continue
        text = path.read_text(encoding="utf-8")
        for match in LINK_RE.finditer(text):
            target = (path.parent / match.group(1)).resolve()
            if not target.exists():
                bad.append((path.relative_to(ROOT), match.group(1)))

    if bad:
        for source, link in bad:
            print(f"DEAD LINK: {source} -> {link}")
        raise SystemExit(1)

    print("all links OK")


if __name__ == "__main__":
    main()