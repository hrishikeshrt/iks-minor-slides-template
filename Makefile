TEX=slides
PDF=$(TEX).pdf
PUBLISHED=docs/slides.pdf

SRC=$(TEX).tex \
	preamble.tex preamble/*.tex \
	content.tex \
	modules/*.tex

.PHONY: all clean clear publish

all: $(PDF)

$(PDF): $(SRC)
	latexmk -pdflatex='xelatex %O %S' -pdf -ps- -dvi- $(TEX).tex

clean:
	latexmk -c

clear: clean
	rm -f $(PDF)

publish: $(PUBLISHED)

$(PUBLISHED): $(PDF)
	mkdir -p docs
	cp -f $(PDF) $(PUBLISHED)
