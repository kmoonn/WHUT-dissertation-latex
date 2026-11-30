# 武汉理工大学 2025 专业学位研究生新形式硕士论文模板
MAIN = main-2025-newform
LATEX = xelatex -interaction=nonstopmode -file-line-error
BIBTEX = bibtex

.PHONY: all lm clean cleanall

all:
	$(LATEX) $(MAIN)
	-$(BIBTEX) $(MAIN)
	$(LATEX) $(MAIN)
	$(LATEX) $(MAIN)

lm:
	latexmk -xelatex $(MAIN).tex

clean:
	rm -f *.aux *.log *.out *.toc *.lof *.lot *.bbl *.blg *.xdv *.synctex.gz \
	      tex/*.aux tex/*.log

cleanall: clean
	rm -f $(MAIN).pdf
