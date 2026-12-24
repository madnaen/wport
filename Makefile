WANGC  ?= wangc
PREFIX ?= $(HOME)/.local/bin

.PHONY: all build install test clean

all: build

build:
	$(WANGC) build --strip src/wport.wg -o wport

install: build
	mkdir -p $(PREFIX)
	cp wport $(PREFIX)/wport

test: build
	sh tests/smoke.sh

clean:
	rm -f wport
