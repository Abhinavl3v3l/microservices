.PHONY: help run build test tidy clean

SERVICE_NAME := service2
BIN_DIR := ../bin

help: ## Show available make targets for service2
	@echo "Usage: make -C service2 <target>"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'

run: ## Run service2 directly with go run
	go run ./cmd

build: ## Build service2 binary into ../bin
	mkdir -p $(BIN_DIR)
	go build -o $(BIN_DIR)/$(SERVICE_NAME) ./cmd
	@echo "Built $(BIN_DIR)/$(SERVICE_NAME)"

test: ## Run tests for service2
	go test ./...

tidy: ## Tidy service2 module dependencies
	go mod tidy

clean: ## Remove service2 binary from ../bin
	rm -f $(BIN_DIR)/$(SERVICE_NAME)
