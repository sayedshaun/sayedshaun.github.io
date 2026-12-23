.PHONY: build clean

build:
	latexmk -pdf -jobname=sayed_shaun_resume job_resume.tex
	latexmk -c -jobname=sayed_shaun_resume job_resume.tex

clean:
	latexmk -c -jobname=sayed_shaun_resume job_resume.tex
	rm -f sayed_shaun_resume.pdf
