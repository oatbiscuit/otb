PREFIX ?= /usr
MANDIR ?= $(PREFIX)/share/man
DOCDIR ?= $(PREFIX)/share/doc/otb

all:
	@echo Run \'make install\' to install otb.

install:
	@mkdir -p $(DESTDIR)$(PREFIX)/bin
	@mkdir -p $(DESTDIR)$(MANDIR)/man1
	@mkdir -p $(DESTDIR)$(DOCDIR)
	@cp -p otb $(DESTDIR)$(PREFIX)/bin/otb
	@cp -p otb.1 $(DESTDIR)$(MANDIR)/man1
	@cp -p README.md $(DESTDIR)$(DOCDIR)
	@chmod 755 $(DESTDIR)$(PREFIX)/bin/otb

uninstall:
	@rm -rf $(DESTDIR)$(PREFIX)/bin/otb
	@rm -rf $(DESTDIR)$(MANDIR)/man1/otb.1
	@rm -rf $(DESTDIR)$(DOCDIR)
