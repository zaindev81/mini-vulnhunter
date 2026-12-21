# Phase 3: Disprove

Goal: verify each candidate in `02_candidates.md` by actively trying to break your own claim.

If there are three or more candidates, you may verify them in parallel with one subagent
(Agent tool) per candidate. Give each subagent only the candidate's description and the
repository path, not your Phase 2 reasoning, so it falsifies without bias.

## The three gates

Check each candidate in order. If any gate fails, the verdict is **REJECTED**.

1. **Reachability**: can an attacker actually reach the entry point?
   Check routing, middleware, authentication, feature flags, and whether the code is dead.
2. **Control**: does the attacker's value reach the sink without being neutralized?
   Look for validation, escaping, type conversion, allowlists, ORM parameterization, and
   framework defaults along the way.
3. **New capability**: does exploiting it give the attacker privileges, data, or actions they
   should not have? An admin-only entry point doing something an admin is allowed to do is not
   a vulnerability.

Also check that every "assumption this relies on" recorded in Phase 2 is backed by the code.
Candidates that rely on unsupported assumptions are REJECTED.

### Treating authentication

- An entry point protected only by a login guard (such as `login_required`) is treated as
  **reachable by an ordinary logged-in user**. Do not mark a finding POTENTIAL merely because
  the login or sign-up code is not in the repository.
- Exception: if code or configuration shows that sign-up is closed or that only administrators
  provision accounts, cite that evidence (file:line) and reflect it in the verdict.
- An entry point protected by an admin-only guard (such as `admin_required`) is not treated as
  reachable by the attacker.

## Verdicts

- **CONFIRMED**: passed all three gates and every assumption is backed by the code.
- **POTENTIAL**: passed the gates, but a premise that cannot be checked statically remains
  (for example runtime configuration). State what is unverified.
- **REJECTED**: failed a gate. State which one and why, with file:line.

## Artifact `03_verdicts.md`

```markdown
| Candidate | Verdict | Gate 1 | Gate 2 | Gate 3 | Reason |
|---|---|---|---|---|---|
```

Every reason must cite the file:line of the code that decided it.
