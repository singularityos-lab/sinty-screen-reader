BIN := sinty-screen-reader
PREFIX ?= /usr
FOUNDATION ?= foundation
FOUNDATIONC ?= foundationc
OUT ?= build

.PHONY: all build test check install clean

all: build

build:
	$(FOUNDATION) build . -o $(OUT)
	mkdir -p $(OUT)/it
	msgfmt -c -o $(OUT)/it/$(BIN).mo po/it.po

test:
	$(FOUNDATION) test .

check:
	$(FOUNDATIONC) format --check core && $(FOUNDATIONC) lint core
	$(FOUNDATIONC) format --check $(BIN) && $(FOUNDATIONC) lint $(BIN)

install:
	install -Dm755 $(OUT)/$(BIN) $(DESTDIR)$(PREFIX)/bin/$(BIN)
	install -Dm644 packaging/dev.sinty.screen-reader.gschema.xml $(DESTDIR)$(PREFIX)/share/glib-2.0/schemas/dev.sinty.screen-reader.gschema.xml
	install -Dm644 $(OUT)/it/$(BIN).mo $(DESTDIR)$(PREFIX)/share/locale/it/LC_MESSAGES/$(BIN).mo

clean:
	rm -rf $(OUT)
