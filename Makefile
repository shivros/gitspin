APP_NAME := gitspin
PKG := github.com/shivros/gitspin
BIN_DIR := bin
BINARY := $(BIN_DIR)/$(APP_NAME)

VERSION ?= dev
COMMIT := $(shell git rev-parse --short HEAD 2>/dev/null || echo none)
DATE := $(shell date -u +%Y-%m-%dT%H:%M:%SZ)

LDFLAGS := -X '$(PKG)/internal/version.Version=$(VERSION)' \
	-X '$(PKG)/internal/version.Commit=$(COMMIT)' \
	-X '$(PKG)/internal/version.Date=$(DATE)'

.PHONY: setup fmt lint test build clean

setup:
	go mod tidy

fmt:
	gofmt -w .

lint:
	go vet ./...

test:
	go test ./...

build:
	mkdir -p $(BIN_DIR)
	go build -ldflags "$(LDFLAGS)" -o $(BINARY) .

clean:
	rm -rf $(BIN_DIR)
