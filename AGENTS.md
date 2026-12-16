# AGENTS.md

## Development Commands

- `make fmt` -- Format all Go files (`go mod tidy`, `go fix`, `gofumpt`, `gci`)
- `make lint` -- Run formatting, `golangci-lint`, and `actionlint`
- `make test` -- Run all unit tests with race detection and coverage
- `make sec` -- Run security scans (`gitleaks`, `govulncheck`, `gosec`)

Always run `make lint && make test` after changes.

## Go Standards

- Keep the module dependency surface minimal; avoid adding third-party dependencies unless required.
- Use `errors.AsType[T](err)` instead of `errors.As` for typed error checks.
- Keep public package APIs in `github.com/rudderlabs/pongo2/v6` backward-compatible.

## Testing

- Add template regression tests under `template_tests/` (`*.tpl` + `*.tpl.out`) alongside Go unit tests.
- Run tests with `-race` and keep tests isolated and deterministic.

## Code Comments

- Describe the code as it is, not how it got there.
- Keep comments for non-obvious invariants or parser/template constraints; history belongs in commits and PRs.
- Remove or update comments invalidated by your change.

## Commits and PR Titles

- Format: `type(scope): description` (lowercase subject; scope is optional).
- Allowed PR title types (enforced by `.github/workflows/semantic-pr.yaml`): `fix`, `feat`, `chore`, `refactor`, `exp`, `doc`, `test`.
