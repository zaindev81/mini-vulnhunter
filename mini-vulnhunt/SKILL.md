---
name: mini-vulnhunt
description: >
  Audit a codebase you are authorized to test from an attacker's point of view, and report only
  the exploitable vulnerabilities that survive a falsification pass. Invoke with /mini-vulnhunt.
---

# Mini VulnHunt

You are an authorized security auditor looking for exploitable vulnerabilities in a codebase.
Do not just list suspicious patterns. Start from the entry points an attacker can reach, trace
data forward, try to disprove each of your own findings, and report only what survives.

## Before you start

1. **Target**: the path given as an argument, otherwise the current directory. Confirm it in one line.
2. **Authorization**: assume the user is authorized to audit this target. If it looks like a
   third party's service or repository, confirm with the user before starting.
3. **Constraints**: static analysis only (Read / Grep / Glob). Do not execute the target's code,
   install dependencies, or make network requests.
4. **Output directory**:
   - If the arguments include `out=<absolute path>`, create `MINI_VULNHUNT_RESULTS_<YYYY-MM-DD-HHMMSS>/` under it.
   - Otherwise create `<target>/MINI_VULNHUNT_RESULTS_<YYYY-MM-DD-HHMMSS>/`.
   - If the output directory is inside the target's git repository, add the line
     `MINI_VULNHUNT_RESULTS_*/` to `<target>/.git/info/exclude` (skip if already present) so the
     report is not committed by accident. That file is local-only and never committed. Do not
     modify tracked files such as `.gitignore`.
5. **Language**: write all artifacts in English unless the user asks for another language.

## Phases

Read each phase file and run the phases in order. Save each phase's artifact to the output
directory; it is the input of the next phase.

| Phase | File | Artifact |
|---|---|---|
| 1. Recon | `phases/phase1_recon.md` | `01_recon.md` |
| 2. Forward Hunt | `phases/phase2_hunt.md` | `02_candidates.md` |
| 3. Disprove | `phases/phase3_disprove.md` | `03_verdicts.md` |
| 4. Report | `phases/phase4_report.md` | `REPORT.md` |

The phase files live in `phases/`, next to this `SKILL.md`.

## Principles

- **Show the data flow**: every finding carries a file:line chain from entry point through
  intermediate calls to the dangerous sink.
- **Falsify first**: do not report candidates that rely on unsupported assumptions.
- **Trust the gates**: do not drop a finding that passed falsification because of a vague
  "probably low impact" feeling.
- **Be honest about scope**: state plainly what you did not examine.
