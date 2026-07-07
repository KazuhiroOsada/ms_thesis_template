# Makefile for building the thesis
MAIN  = main.tex

LATEXMK = latexmk

all: main.pdf clean

main.pdf: $(MAIN)
	$(LATEXMK) $(MAIN)

clean:
	$(LATEXMK) -c $(MAIN)
	cd chaps && $(LATEXMK) -c chap1.tex chap2.tex
	rm -f *.bbl *.dvi chaps/*.bbl chaps/*.dvi