.PHONY: build resume cv site serve clean

MKDOCS ?= .venv/bin/mkdocs
PORT ?= 8000

# Everything: both PDFs, then the site
build: resume cv site

# resume/sayed_shaun_resume.pdf
resume:
	cd resume && latexmk -pdf -jobname=sayed_shaun_resume job_resume.tex
	cd resume && latexmk -c -jobname=sayed_shaun_resume job_resume.tex

# cv/abu_sayed_cv.pdf
cv:
	cd cv && latexmk -pdf -jobname=abu_sayed_cv academic_cv.tex
	cd cv && latexmk -c -jobname=abu_sayed_cv academic_cv.tex

# The full site in site/, assembled the way the deploy does it
site:
	$(MKDOCS) build --strict
	cp onepage/index.html site/index.html
	mkdir -p site/files
	cp resume/sayed_shaun_resume.pdf site/files/resume.pdf

# Build the site and preview it at http://localhost:8000
serve: site
	python3 -m http.server $(PORT) --bind 127.0.0.1 -d site

# Remove build output; the committed PDFs stay
clean:
	cd resume && latexmk -c -jobname=sayed_shaun_resume job_resume.tex
	cd cv && latexmk -c -jobname=abu_sayed_cv academic_cv.tex
	rm -rf site
