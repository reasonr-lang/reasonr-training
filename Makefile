# The module is checked with the released framework tools: reasonr (the
# compiler) and reasonrd (the standard engine) from PATH; make tools installs
# them into $(go env GOPATH)/bin.
COMPILER ?= v0.8.0
REASONR ?= v0.8.0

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

# The stages of continuous delivery (reasonr-release): commit — the fast
# checks, no service, run before every commit by .githooks/pre-commit
# (git config core.hooksPath .githooks) and first in a release, every
# repository at once; acceptance — the slower checks, against the
# services (REASONR_TEST_*), after it.
.PHONY: commit acceptance
commit: modules
	reasonr fmt --check src
	reasonr check
	reasonrd test --driver memory --coverage transitions,model src
acceptance: modules
	reasonrd test --driver api src
