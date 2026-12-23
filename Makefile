BRANCH := $(shell git symbolic-ref --short HEAD 2>/dev/null || echo unknown)
VERSION := $(shell git describe --tags --always --dirty --abbrev=7 2>/dev/null || echo dev)
VERSION_WITH_V := $(if $(filter v%,$(VERSION)),$(VERSION),v$(VERSION))
LDFLAGS := -ldflags "-s -w -X main.version=$(BRANCH)-$(VERSION_WITH_V)"

all: build

build:
	CGO_ENABLED=0 go build $(LDFLAGS) ./cmd/goslide/

install:
	CGO_ENABLED=0 go install $(LDFLAGS) ./cmd/goslide/

clean:
	go clean ./cmd/goslide/
	rm -f goslide

vet:
	go vet ./...

fmt:
	go fmt ./...

test:
	go test ./...

.PHONY: all build install clean vet fmt test
