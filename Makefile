# The module is checked with the released framework tools: reasonr (the
# compiler) and reasonrd (the standard engine) from PATH; make tools installs
# them into $(go env GOPATH)/bin.
COMPILER ?= v0.7.11
REASONR ?= v0.7.11

.PHONY: check modules tools

check: modules
	reasonr fmt --check src
	reasonr check
	reasonrd test --driver memory,api --coverage transitions,model src

# The modules of reasonr.yaml (auth) into the module cache.
modules:
	reasonr mod download

tools:
	go install github.com/reasonr-lang/reasonr-compiler/cmd/reasonr@$(COMPILER)
	go install github.com/reasonr-lang/reasonr-dist/cmd/reasonrd@$(REASONR)
