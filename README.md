# Math Symbols Binder

A loose-leaf style reference for mathematical symbols.
One symbol per page, pages can be inserted, removed, or reordered at any time.

## Project Structure

```text
The Mathematics/
├── .gitignore
├── LICENSE.md
├── README.md
├── TEMPLATE.md
├── index.md
├── scripts/
│   ├── build_index.py
│   ├── check_links.py
│   ├── new_page.sh
│   ├── push.ps1
│   └── _params.txt            # temporary, ignored by git
└── symbols/
    └── operations/
        ├── addition.md
        └── subtraction.md
```

## Layout

- `TEMPLATE.md` - page template for new symbols
- `index.md` - table of contents, auto-generated between the INDEX markers
- `scripts/build_index.py` - scans symbol pages and rewrites `index.md`
- `scripts/check_links.py` - verifies that all relative markdown links resolve
- `scripts/new_page.sh` - creates a new symbol page from the template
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

On Windows (PowerShell), write a UTF-8 parameter file and call the script:

```powershell
$lines = @(
    "subtraction"
    "−"
    "减法"
    "Subtraction"
    "operations"
    "addition"
    "arithmetic,binary"
)
[System.IO.File]::WriteAllLines(
    "scripts\_params.txt",
    $lines,
    (New-Object System.Text.UTF8Encoding($false))
)
bash scripts/new_page.sh --from-file scripts/_params.txt
```

Or pass arguments directly (Git Bash / UTF-8 terminal):

```bash
bash scripts/new_page.sh subtraction "−" "减法" "Subtraction" operations addition "arithmetic,binary"
```

Or manually:

```powershell
cp TEMPLATE.md symbols/operations/addition.md
# edit front-matter (id, order, symbol, name_zh, name_en, category, tags)
python scripts/build_index.py
```

## Reorder

Change `order` in the affected pages, then run `python scripts/build_index.py`.
No file needs to be renamed, so existing links stay valid.

## Remove

Delete the file, run `python scripts/check_links.py` to find references that
must be cleaned up, then run `python scripts/build_index.py`.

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