MAIN  = main
BUILD = build
PDF   = $(BUILD)/$(MAIN).pdf

# All .tex/.cls/.sty/.bib files outside the build directory
SRCS := $(shell find . -path ./$(BUILD) -prune -o \( -name '*.tex' -o -name '*.cls' -o -name '*.sty' -o -name '*.bib' \) -print)

all: $(PDF)

$(BUILD):
	mkdir -p $(BUILD)

$(PDF): $(SRCS) | $(BUILD)
	pdflatex --shell-escape -output-directory=$(BUILD) $(MAIN).tex
	biber --input-directory=$(BUILD) --output-directory=$(BUILD) $(MAIN)
	pdflatex --shell-escape -output-directory=$(BUILD) $(MAIN).tex
	pdflatex --shell-escape -output-directory=$(BUILD) $(MAIN).tex

clean:
	rm -rf $(BUILD)

.PHONY: all clean
