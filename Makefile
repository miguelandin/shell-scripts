PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
SCRIPTS := $(wildcard scripts/*)

.PHONY: install uninstall

install:
	@for script in $(SCRIPTS); do \
		[ -f "$$script" ] || continue; \
		name=$$(basename "$$script"); \
		sudo install -o root -g root -m 755 "$$script" "$(BINDIR)/$${name%.*}"; \
		echo "Installed: $${name%.*} -> $(BINDIR)/$${name%.*}"; \
	done

uninstall:
	@for script in $(SCRIPTS); do \
		[ -f "$$script" ] || continue; \
		name=$$(basename "$$script"); \
		sudo rm -f "$(BINDIR)/$${name%.*}"; \
		echo "Removed: $(BINDIR)/$${name%.*}"; \
	done
