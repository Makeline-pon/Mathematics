# The Mathematics

A bilingual, loose-leaf knowledge base for mathematics.
One page per symbol, entry, or topic; pages can be inserted, removed, or reordered at any time.

中英双语数学知识活页库。
每个符号、条目或主题一页，可随时插入、删除与重排。

## Project Structure

```text
The Mathematics/
├── .gitignore
├── LICENSE.md
├── README.md
├── TEMPLATE.md
├── index.md
├── scripts/
│   ├── _params.txt            # temporary, ignored by git
│   ├── build_index.py
│   ├── check_links.py
│   ├── new_page.sh
│   ├── push.ps1
│   └── remove_page.sh
└── symbols/
    └── operations/
        ├── addition.md
        ├── division.md
        ├── modulo.md
        ├── multiplication.md
        ├── plus-minus.md
        ├── product.md
        ├── subtraction.md
        └── summation.md
```

## Layout

- `TEMPLATE.md` - page template for new symbols
- `index.md` - table of contents, auto-generated between the INDEX markers
- `scripts/build_index.py` - scans symbol pages and rewrites `index.md`
- `scripts/check_links.py` - verifies that all relative markdown links resolve
- `scripts/new_page.sh` - creates a new symbol page from the template
- `scripts/remove_page.sh` - deletes a symbol page and rebuilds `index.md`
- `scripts/push.ps1` - rebuilds index, checks links, commits and pushes to GitHub
- `symbols/<category>/<slug>.md` - one symbol per file

## Loose-leaf rules

1. File name is the permanent page id (English slug, never rename).
2. Sort order lives in the front-matter field `order`, not in the file name.
   Use gaps of 10 so a new page can take a value in between (e.g. 15).
3. The table of contents is generated. Edit only outside the INDEX markers
   in `index.md`.
4. Relations between symbols are plain relative links at the end of a page.

## Add a symbol

### Option 1: write a parameter file and run the script (recommended on Windows)

Create `scripts\_params.txt` with one value per line (UTF-8 without BOM).
The seven lines must be in this order:

```text
slug
symbol
name_zh
name_en
category
after_slug
tags
```

Example (`scripts\_params.txt`):

```text
multiplication
×
乘法
Multiplication
operations
subtraction
arithmetic,binary
```

Then run:

```powershell
bash scripts/new_page.sh --from-file scripts/_params.txt
```

The script fills `TEMPLATE.md`, computes `order` automatically from `after_slug`, and rebuilds `index.md`.
The parameter file is temporary and ignored by git (see `.gitignore`).

### Option 2: pass arguments directly (Git Bash or UTF-8 terminal)

```bash
bash scripts/new_page.sh multiplication "×" "乘法" "Multiplication" operations subtraction "arithmetic,binary"
```

### Option 3: manual copy

```powershell
Copy-Item TEMPLATE.md symbols\operations\multiplication.md
# edit front-matter (id, order, symbol, name_zh, name_en, category, tags)
python scripts/build_index.py
```

## Reorder

Change `order` in the affected pages, then run `python scripts/build_index.py`.
No file needs to be renamed, so existing links stay valid.

## Remove

Delete a page and refresh the index with the helper script:

```powershell
bash scripts/remove_page.sh <slug> [category]
# example
bash scripts/remove_page.sh multiplication operations
```

The script removes `symbols/<category>/<slug>.md`, rebuilds `index.md`, and then runs `check_links.py` to report references that still need cleanup.
To do it manually, delete the file, run `python scripts/check_links.py`, clean up references, then run `python scripts/build_index.py`.

## Verify

```powershell
python scripts/check_links.py
```

## Push

```powershell
.\scripts\push.ps1 -Message "Update math symbols"
# skip link check on first push or when pages are still missing
.\scripts\push.ps1 -Message "v1.0.0" -SkipLinkCheck
```

## Conventions

- Every page except this README is bilingual (Chinese and English).
- Wrap front-matter values that contain `|` or `:` in quotes.
- Use `$ ... $` for inline math so VS Code Markdown Preview renders it.