MAIN := Projektarbeit_III_Konrad_Gasch
GRAFIKEN := Grafiken

TEX_FILES := $(wildcard $(GRAFIKEN)/*.tex)
PDF_FILES := $(TEX_FILES:.tex=.pdf)

.PHONY: all clean images

all: images
	pdflatex $(MAIN).tex
	biber $(MAIN)
	makeglossaries $(MAIN)
	pdflatex $(MAIN).tex
	pdflatex $(MAIN).tex

images: $(PDF_FILES)

$(GRAFIKEN)/%.pdf: $(GRAFIKEN)/%.tex
	pdflatex -interaction=nonstopmode -halt-on-error \
		-output-directory=$(GRAFIKEN) $<
	rm -f $(GRAFIKEN)/*.aux $(GRAFIKEN)/*.log $(GRAFIKEN)/*.out

clean:
	rm -f *.aux *.bbl *.bcf *.blg *.glg *.glo *.gls *.ist *.log *.out *.run.xml *.toc *.acn *.acr *.alg *.loa *.lof *.lot *.fls *.fdb_latexmk
