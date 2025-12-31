TEX=slides
PDF=$(TEX).pdf

SRC=$(TEX).tex \
	preamble.tex preamble/*.tex \
	content.tex \
	modules/*.tex

.PHONY: all clean clear

all: $(PDF)

$(PDF): $(SRC)
	latexmk -pdflatex='xelatex %O %S' -pdf -ps- -dvi- $(TEX).tex

clean:
	latexmk -c

clear: clean
	rm -f $(PDF)
