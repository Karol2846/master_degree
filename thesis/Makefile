LATEXMK ?= latexmk

.PHONY: pdf watch clean

pdf:
	$(LATEXMK)

watch:
	$(LATEXMK) -pvc -view=none

clean:
	rm -rf build
