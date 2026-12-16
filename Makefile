.PHONY: help default fmt lint test sec

GO ?= go

# Pinned Go tool versions
GOLANGCI=github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.16.0
gofumpt=mvdan.cc/gofumpt@v0.12.0
govulncheck=golang.org/x/vuln/cmd/govulncheck@v1.11.0
gci=github.com/daixiang0/gci@v0.14.0
gitleaks=github.com/zricethezav/gitleaks/v8@v8.30.1
gosec=github.com/securego/gosec/v2/cmd/gosec@v2.30.0
actionlint=github.com/rhysd/actionlint/cmd/actionlint@v1.7.12

default: lint

help: ## Show available commands
	@grep -E '^[0-9a-zA-Z_-]+:.*?## .*$$' ./Makefile | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

fmt: ## Format all Go files
	$(GO) mod tidy
	$(GO) fix ./...
	$(GO) run $(gofumpt) -l -w -extra .
	$(GO) run $(gci) write -s standard -s default -s "prefix(github.com/rudderlabs)" -s "prefix($(shell $(GO) list -m))" --skip-generated .

lint: fmt ## Run linters on all Go files and workflows
	$(GO) run $(GOLANGCI) run -v
	$(GO) run $(actionlint)

test: ## Run all unit tests with race detection and coverage
	$(GO) test -race -v -failfast -shuffle=on \
	  -coverprofile=coverage.txt -covermode=atomic \
	  -vet=all -timeout=15m -count=1 ./...

sec: ## Run security scans
	$(GO) run $(gitleaks) detect --source .
	$(GO) run $(govulncheck) ./...
	$(GO) run $(gosec) -no-fail -fmt=text ./...
