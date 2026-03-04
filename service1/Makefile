.PHONY: help run build test tidy clean

SERVICE_NAME := service1
BIN_DIR := ../bin

help: ## Show available make targets for service1
	@echo "Usage: make -C service1 <target>"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'

run: ## Run service1 directly with go run
	go run ./cmd

build: ## Build service1 binary into ../bin
	mkdir -p $(BIN_DIR)
	go build -o $(BIN_DIR)/$(SERVICE_NAME) ./cmd
	@echo "Built $(BIN_DIR)/$(SERVICE_NAME)"

test: ## Run tests for service1
	go test ./...

tidy: ## Tidy service1 module dependencies
	go mod tidy

clean: ## Remove service1 binary from ../bin
	rm -f $(BIN_DIR)/$(SERVICE_NAME)
