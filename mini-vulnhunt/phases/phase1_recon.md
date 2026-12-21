# Phase 1: Recon

Goal: enumerate every entry point through which an attacker can supply input.

## Steps

1. **Identify the stack**: language, framework, build configuration, dependency manifests
   (`package.json`, `requirements.txt`, `pyproject.toml`, `go.mod`, `pom.xml`, ...).
2. **Authentication and authorization**: locate middleware, decorators, guards, and
   session/token validation.
3. **Enumerate entry points**. Search for:
   - HTTP routes / API handlers / GraphQL resolvers
   - File uploads and import features
   - Webhooks and message-queue consumers
   - CLI arguments, environment variables, configuration file loading
   - Deserialization (non-JSON formats, pickle, YAML, XML, ...)
4. **Record attributes per entry point**: pre- or post-authentication, required privileges, input shape.

## Artifact `01_recon.md`

```markdown
## Stack
...
## Authentication and authorization
...
## Entry points
| # | Entry point | file:line | Auth | Required privilege | Input |
|---|---|---|---|---|---|
```

Mark entry points reachable before authentication as high priority.
