.PHONY: build clean

build:
	latexmk -pdf -jobname=abu_sayed_cv academic_cv.tex
	latexmk -c -jobname=abu_sayed_cv academic_cv.tex

clean:
	latexmk -c -jobname=abu_sayed_cv academic_cv.tex
	rm -f abu_sayed_cv.pdf
