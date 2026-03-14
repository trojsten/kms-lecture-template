all: template.pdf

%.pdf: %.tex
	pdflatex $^
	pdflatex $^
	pdflatex $^

