BUILD_DIR := build
TEX := pdflatex
TEXFLAGS := -interaction=nonstopmode -halt-on-error

EXAMPLES := minimal input-output scaling
TESTS := engine-smoke legacy-api legacy-package-name name-collisions propagators operator-orientations

.PHONY: all manual examples test lint clean

all: manual examples test

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

manual: | $(BUILD_DIR)
	$(TEX) $(TEXFLAGS) -output-directory=$(BUILD_DIR) main.tex
	cd $(BUILD_DIR) && BIBINPUTS=..: bibtex main
	$(TEX) $(TEXFLAGS) -output-directory=$(BUILD_DIR) main.tex
	$(TEX) $(TEXFLAGS) -output-directory=$(BUILD_DIR) main.tex

examples: | $(BUILD_DIR)
	@set -e; for name in $(EXAMPLES); do \
	  $(TEX) $(TEXFLAGS) -output-directory=$(BUILD_DIR) examples/$$name.tex; \
	done

test: | $(BUILD_DIR)
	@set -e; for name in $(TESTS); do \
	  $(TEX) $(TEXFLAGS) -output-directory=$(BUILD_DIR) testfiles/$$name.tex; \
	done

lint:
	chktex -l .chktexrc InOutDiags.sty KeldyshInOutDiags.sty doc/manual.tex doc/manual-content.tex

clean:
	rm -rf $(BUILD_DIR)
