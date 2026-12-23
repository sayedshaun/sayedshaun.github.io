# sayedshaun.github.io

Personal site — [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/), live at
<https://sayedshaun.github.io>.

```bash
make serve      # build the full site and preview it at http://localhost:8000
make site       # build the site only
make resume     # rebuild the résumé PDF
make cv         # rebuild the CV PDF
make build      # both PDFs and the site
make clean      # remove build output, keeping the PDFs
```

While writing blog posts, `.venv/bin/mkdocs serve` live-reloads, but it does not show the homepage.

Push to `main` and the site rebuilds and deploys itself.

## Editing

One markdown file per page under `docs/`; add a page by creating the file and adding a line
under `nav:` in `mkdocs.yml`. Looks come from `docs/assets/css/theme.css`.

Patterns the stylesheet expects:

- `<div class="entry" markdown>` wrapping `<div class="entry-mark">AI</div>` — an entry row
  with a monogram tile, used for jobs, papers, degrees and certificates.
- `{ .meta }` after a line — the monospace date/issuer line.
- `<div class="grid cards" markdown>` — Material's card grid; add `stack` for one box per row.

## Résumé and CV

The résumé lives in `resume/` and the academic CV in `cv/`, each with its LaTeX source and
compiled PDF. To update the résumé on the site:

```bash
make resume
```

Commit the `.tex` and `.pdf` changes and push to `main`. The deploy copies
`resume/sayed_shaun_resume.pdf` to `files/resume.pdf`, so commit the rebuilt PDF, not just the
source. The academic CV is not published on the site. See `AGENTS.md` for the
page-count and content rules.
