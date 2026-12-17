# Math Symbols Binder

A loose-leaf style reference for mathematical symbols.
One symbol per page, pages can be inserted, removed, or reordered at any time.

## Layout

- `TEMPLATE.md` - page template for new symbols
- `index.md` - table of contents, auto-generated between the INDEX markers
- `scripts/build_index.py` - scans symbol pages and rewrites `index.md`
- `scripts/check_links.py` - verifies that all relative markdown links resolve
- `scripts/new_page.sh` - creates a new symbol page from the template
- `symbols/<category>/<slug>.md` - one symbol per file

## Loose-leaf rules

1. File name is the permanent page id (English slug, never rename).
2. Sort order lives in the front-matter field `order`, not in the file name.
   Use gaps of 10 so a new page can take a value in between (e.g. 15).
3. The table of contents is generated. Edit only outside the INDEX markers
   in `index.md`.
4. Relations between symbols are plain relative links at the end of a page.

## Add a symbol

    bash scripts/new_page.sh addition 10 "+" "加法" "Addition"

Or manually:

    cp TEMPLATE.md symbols/operations/addition.md
    # edit front-matter (id, order, symbol, name_zh, name_en, category, tags)
    python3 scripts/build_index.py

## Reorder

Change `order` in the affected pages, then run `python3 scripts/build_index.py`.
No file needs to be renamed, so existing links stay valid.

## Remove

Delete the file, run `python3 scripts/check_links.py` to find references that
must be cleaned up, then run `python3 scripts/build_index.py`.

## Verify

    python3 scripts/check_links.py

## Conventions

- Every page except this README is bilingual (Chinese and English).
- Wrap front-matter values that contain `|` or `:` in quotes.