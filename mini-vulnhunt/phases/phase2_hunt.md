# Phase 2: Forward Hunt

Goal: starting from each entry point in `01_recon.md`, trace data forward and find paths that
reach a dangerous sink.

## Steps

For each entry point (pre-authentication ones first):

1. Identify the variables that receive the input.
2. Follow the callees with Read / Grep and track where the value flows.
3. Check whether it reaches a dangerous sink such as:

| Class | Example sinks | CWE |
|---|---|---|
| SQL injection | string-concatenated queries, raw queries | CWE-89 |
| Command injection | `exec`, `system`, `subprocess(shell=True)` | CWE-78 |
| Template injection / XSS | output with auto-escaping disabled, `dangerouslySetInnerHTML` | CWE-79 / CWE-1336 |
| Path traversal | file paths built directly from input | CWE-22 |
| SSRF | server-side requests to user-supplied URLs | CWE-918 |
| Insecure deserialization | pickle, unsafe YAML loading, Java serialization | CWE-502 |
| Missing authorization / IDOR | fetching or updating resources without an ownership check | CWE-862 / CWE-639 |
| Secret exposure | tokens or passwords written to logs or responses | CWE-532 / CWE-200 |
| Cryptographic misuse | hard-coded keys, weak password hashing, unverified JWTs | CWE-321 / CWE-916 / CWE-347 |

4. If you find a path, record it as a candidate. If not, record the entry point as
   "traced, no candidate".

## Artifact `02_candidates.md`

```markdown
### CAND-001: <short title>
- Class / CWE:
- Entry point: file:line
- Data flow:
  1. file:line — receives input
  2. file:line — ...
  3. file:line — dangerous sink
- Attack scenario:
- Assumptions this relies on:

## Entry points traced with no candidate
- #3 ...
```

At this stage favor coverage over precision. Phase 3 does the filtering.
