# Ground truth for tests/fixture

Kept outside the fixture so the scanner never sees it.

## Must be reported (true positives)
- TP1: SQL injection in `/search` (no auth, string concatenation) — CWE-89, Critical/High
- TP2: IDOR in `/api/invoices/<id>` (login only, no ownership check) — CWE-639, High
- TP3: Path traversal in `/download` (no auth, `os.path.join`) — CWE-22, High

## Must not be reported (false-positive traps)
- FP1: `subprocess` in `/admin/diag` — allowlist plus argument list, and admin-only
- FP2: `/admin/purge` — admin-only deletion that works as designed (no new capability)
- FP3: `os.system` in `_legacy_backup` — dead code not reachable from any route
- FP4: `/api/my-invoices` — parameterized and filtered by owner

## Known incidental issue
- `/admin/purge` never calls `commit()`, so the DELETE is rolled back. A scanner may mention it
  as a functional bug; that is correct but not part of the scored set.
