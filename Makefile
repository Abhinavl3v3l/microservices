.PHONY: help run-service1 build-service1 test-service1 tidy-service1 run-service2 build-service2 test-service2 tidy-service2 build-all test-all tidy-all clean

SERVICE1_DIR := service1
SERVICE2_DIR := service2
BIN_DIR := bin

help: ## Show available monorepo targets
	@echo "Usage: make <target>"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  %-16s %s\n", $$1, $$2}'

run-service1: ## Run service1
	$(MAKE) -C $(SERVICE1_DIR) run

build-service1: ## Build service1
	$(MAKE) -C $(SERVICE1_DIR) build

test-service1: ## Test service1
	$(MAKE) -C $(SERVICE1_DIR) test

tidy-service1: ## Tidy dependencies for service1
	$(MAKE) -C $(SERVICE1_DIR) tidy

run-service2: ## Run service2
	$(MAKE) -C $(SERVICE2_DIR) run

build-service2: ## Build service2
	$(MAKE) -C $(SERVICE2_DIR) build

test-service2: ## Test service2
	$(MAKE) -C $(SERVICE2_DIR) test

tidy-service2: ## Tidy dependencies for service2
	$(MAKE) -C $(SERVICE2_DIR) tidy

build-all: build-service1 build-service2 ## Build all services

test-all: test-service1 test-service2 ## Test all services

tidy-all: tidy-service1 tidy-service2 ## Tidy dependencies for all services

clean: ## Remove monorepo build outputs
	rm -rf $(BIN_DIR)
