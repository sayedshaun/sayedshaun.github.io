# AGENTS.md

Guide for working in this repo: Sayed Shaun's site, blog, résumé and CV.

## Where to make changes

| To change | Edit |
| --- | --- |
| Homepage | `onepage/index.html` |
| Blog posts | `docs/blog/posts/` |
| Blog styling | `docs/assets/css/theme.css` |
| Blog config and footer links | `mkdocs.yml` |
| Résumé | `resume/job_resume.tex` |
| Academic CV | `cv/academic_cv.tex` |

Never edit `site/` or the PDFs directly; change the source and rebuild.

## General rules

- Commit or push only when asked. Pushing to `main` publishes the site.
- Treat every committed file as public. Never commit secrets, or personal
  details that are not already public.
- Do only what was asked. Leave unrelated copy and design alone.
- Ask before adding a dependency, framework or build step.
- Never inflate claims or invent specifics such as metrics, team names, tools or
  model architectures. If a detail is missing, write the conservative version
  and say what you inferred.
- Keep roles, dates, projects and profile links the same across the homepage,
  résumé, CV and `mkdocs.yml`. Update them together or point out the mismatch.

## Homepage

- Write asset paths relative to the site root: `images/...`, `files/...`.
- Leave the résumé link as `files/resume.pdf?v=dev`; the deploy fills in the
  version.
- Use the CSS variables in `:root` for colours.
- Add `target="_blank" rel="noopener"` to external links, and an `aria-label` to
  icon-only links.
- Check both desktop and mobile (768px and below).

## Blog

- Create one markdown file per post, with `date` and `categories` in the front
  matter.
- Put `<!-- more -->` after the intro.

## Résumé and CV

- Keep the two separate: résumé files go in `resume/`, CV files in `cv/`. Each
  folder has its own source, PDF and Makefile.
- Publish only the résumé on the site, never the CV.
- Keep the résumé to 1 page and the CV to 2. If a change overflows, trim content;
  do not shrink margins or font size.
- Do not mention CGPA/GPA on the résumé. Do include it on the CV.
- Apply styling changes to both documents.
- Use **Md Abu Sayed Shaun** in the résumé header and **Md Abu Sayed** in the CV
  header. The difference is deliberate.
- Keep the résumé name's letterspacing at `\textls[60]`. Wider spacing stops
  applicant tracking systems from reading the name.
- Underline links inside sentences with `\underline{}`; leave links in the right
  column plain.
- Prefer standard abbreviations: SLM, LLM, ASR, TTS, RAG, NER, QA, WSD.

After editing, rebuild from the repo root and commit the PDF with the source:

```bash
make -C resume build     # check the page count it prints
make -C cv build
pdftotext resume/sayed_shaun_resume.pdf - | head -5     # name must read normally
```

Do not commit after `make clean` without rebuilding: it deletes the PDF, and the
deploy needs the résumé.

## Before finishing

Build the full site from the repo root and check it at <http://localhost:8000>.
`mkdocs serve` does not show the homepage.

```bash
.venv/bin/mkdocs build --strict
cp onepage/index.html site/index.html
mkdir -p site/files && cp resume/sayed_shaun_resume.pdf site/files/resume.pdf
python3 -m http.server -d site
```
