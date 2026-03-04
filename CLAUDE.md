# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Monorepo Structure

Each service is an independent Go module under its own directory with its own `go.mod`, `go.sum`, and `Makefile`. The root `Makefile` delegates to per-service Makefiles.

- `service1/` — module `github.com/levelscorner`, Gin server on `:8080`
- `service2/` — module `github.com/levelscorner/service2`, Gin server on `:8081`, also calls service1

## Commands

All commands are run from the repo root unless noted.

```bash
# Build / run a service
make run-service1
make run-service2
make build-service1
make build-service2
make build-all          # builds all services into bin/

# Dependencies
make tidy-service1
make tidy-service2
make tidy-all

# Clean
make clean              # removes bin/
```

From within a service directory:
```bash
go run ./cmd            # run
go build -o ../bin/<name> ./cmd
go test ./...
go mod tidy
```

## Networking Layer Architecture (service2)

service2 follows a layered internal structure that all future services should mirror:

```
internal/
├── client/<servicename>client/client.go  — typed HTTP client per upstream service
├── handler/handler.go                    — business logic; depends on client interfaces
└── server/server.go                      — Gin router wiring only, no business logic
cmd/service.go                            — instantiates concrete types and wires them together
```

Key pattern: `handler` depends on a **Go interface** (e.g. `Service1Client`), not the concrete client struct. This keeps handlers testable without network calls. `cmd/service.go` is the only place that touches concrete types.

When adding a new upstream dependency to a service:
1. Create `internal/client/<name>client/client.go` with a typed struct and one method per endpoint.
2. Add the interface to `handler/handler.go` and inject via `New(...)`.
3. Wire the concrete client in `cmd/service.go`.
