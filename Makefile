HUGO ?= hugo
BASEURL ?= https://wilsonify.github.io/acme-hugo-theme/
TURBO_VERSION := 8.0.23

export PATH := $(PATH):$(HOME)/go/bin
GOPATH ?= $(HOME)/gopath
export GOPATH

.PHONY: all deps build check clean serve help

all: build

deps:
	npm install --no-save --package-lock=false --ignore-scripts fuse.js@6.4.6 md5@2.3.0 @hotwired/turbo@$(TURBO_VERSION)

build: deps clean
	$(HUGO) --minify --baseURL "$(BASEURL)"

check: build
	@test -s public/index.html || (echo "Missing built site index"; exit 1)
	@test -s public/offline/index.html || (echo "Missing offline page"; exit 1)
	@echo "Hugo theme demo check passed."

serve: deps
	$(HUGO) server --baseURL "$(BASEURL)"

clean:
	rm -rf public resources/_gen .hugo_build.lock

help:
	@echo "make all / make build  - install JS deps and build the demo site into public/"
	@echo "make check             - build and check required output files"
	@echo "make serve             - run the local Hugo server"
	@echo "make clean             - remove generated output"
