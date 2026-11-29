PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin
SCRIPTS := $(wildcard scripts/*)

.PHONY: install uninstall

install:
	mkdir -p $(BINDIR)
	@for script in $(SCRIPTS); do \
		[ -f "$$script" ] || continue; \
		name=$$(basename "$$script"); \
		install -m 755 "$$script" "$(BINDIR)/$${name%.*}"; \
		echo "Installed: $${name%.*}"; \
	done

uninstall:
	@for script in $(SCRIPTS); do \
		[ -f "$$script" ] || continue; \
		name=$$(basename "$$script"); \
		rm -f "$(BINDIR)/$${name%.*}"; \
		echo "Deleted: $${name%.*}"; \
	done
