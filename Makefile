FORGE ?= forge
DEPLOY_SCRIPT ?= script/Deploy.s.sol:Deploy

.PHONY: all build test fmt fmt-check clean deploy

all: fmt-check build test

build:
	$(FORGE) build --sizes

test:
	$(FORGE) test

fmt:
	$(FORGE) fmt

fmt-check:
	$(FORGE) fmt --check

clean:
	$(FORGE) clean

deploy:
	@if [ -z "$(RPC_URL)" ]; then \
		echo "Error: RPC_URL is required (use: make deploy RPC_URL=https://...)"; \
		exit 1; \
	fi
	$(FORGE) script $(DEPLOY_SCRIPT) --rpc-url "$(RPC_URL)" --broadcast
