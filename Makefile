PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin
SCRIPT := llamactl
TARGET := $(BINDIR)/$(SCRIPT)

.PHONY: install reinstall uninstall

install:
	mkdir -p "$(BINDIR)"
	cp "$(SCRIPT)" "$(TARGET)"
	chmod +x "$(TARGET)"

reinstall: uninstall install

uninstall:
	rm -f "$(TARGET)"