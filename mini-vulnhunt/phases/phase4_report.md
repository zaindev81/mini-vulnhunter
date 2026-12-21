# Phase 4: Report

Goal: write up the CONFIRMED and POTENTIAL findings so a developer can start fixing them right away.

## Severity guide

| Severity | Guide |
|---|---|
| Critical | Pre-authentication remote code execution, full data access, or authentication bypass |
| High | Post-authentication takeover of other users' data or privileges, or serious pre-authentication information disclosure |
| Medium | Exploitable only under conditions, or limited impact |
| Low | Requires strong preconditions, or small impact |

## Artifact `REPORT.md`

Keep these section headings exactly as written; tooling relies on them.

```markdown
# Mini VulnHunt Report

- Target: <path> (branch / commit)
- Date:
- Method: static analysis only

## Summary
| Severity | CONFIRMED | POTENTIAL |
|---|---|---|

## Findings

### VULN-001: <title>
- Severity / CWE / Verdict:
- Data flow: file:line chain
- Attacker capability:
- Reproduction: static walkthrough, or a failing test case (not executed)
- Suggested fix: minimal diff
- Unverified premises (POTENTIAL only):

## Scope
- Number and list of entry points examined (see 01_recon.md)
- What was not examined, and why

## Rejected candidates
- CAND-xxx: reason (see 03_verdicts.md)
```

If there are no confirmed vulnerabilities, write "No confirmed vulnerabilities" under
`## Findings`, and always keep the `## Scope` section.

Finally, tell the user where the report is and how many findings there are per severity.
