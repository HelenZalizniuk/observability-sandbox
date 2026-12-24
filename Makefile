.PHONY: run build docker-build test

APP_NAME ?= observability-sandbox
IMAGE ?= $(APP_NAME):latest

run:
	go run ./cmd/server

build:
	CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o bin/server ./cmd/server

docker-build:
	docker build -t $(IMAGE) .

test:
	go test ./...
