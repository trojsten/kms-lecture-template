all: template.pdf

%.pdf: %.tex
	pdflatex $^
	pdflatex $^
	biber $*
	pdflatex $^
	pdflatex $^


