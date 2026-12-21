# mini-vulnhunter

A lightweight [Claude Code](https://docs.claude.com/en/docs/claude-code) skill that audits a
codebase you are authorized to test from an attacker's point of view. It follows the workflow of
[capitalone/vulnhunter](https://github.com/capitalone/vulnhunter), trimmed down to four phases
and static analysis only.

## How it works

| Phase | What it does |
|---|---|
| 1. Recon | Enumerates entry points an attacker can feed (APIs, uploads, webhooks, ...) |
| 2. Forward Hunt | Traces data forward from each entry point to dangerous sinks |
| 3. Disprove | Tries to falsify each candidate with three gates: reachability, control, new capability |
| 4. Report | Reports the survivors with data flow, reproduction steps, and a suggested fix |

Differences from upstream VulnHunter:

- Static analysis only: no dependency installation, no exploit execution.
- No fixer (`/vulnhunter-fix`), fix verifier (`/vulnhunt-fix-verify`), or headless runtime.

## Requirements

- [Claude Code](https://docs.claude.com/en/docs/claude-code) (Opus recommended)

## Install

```bash
./install.sh     # copies the skill to ~/.claude/skills/mini-vulnhunt
./uninstall.sh   # removes it
```

Set `CLAUDE_SKILLS_DIR` to install somewhere else.

## Usage

```bash
cd /path/to/target-repo
claude --model opus
# inside the session
/mini-vulnhunt
# or write results outside the target
/mini-vulnhunt out=/abs/path/to/results
```

Results go to `MINI_VULNHUNT_RESULTS_<timestamp>/REPORT.md`, under `out=` if given, otherwise in
the target directory. When results land inside the target's git repository, the skill adds them
to `.git/info/exclude` (local-only) so they are not committed by accident.

## Testing

`tests/fixture/` is a small, deliberately vulnerable Flask app with three real vulnerabilities and
four false-positive traps. `tests/expected/ground_truth.md` lists the expected outcome and is never
copied into the scan target.

```bash
tests/run_test.sh            # uses a fresh temp directory
tests/run_test.sh /tmp/mvh   # or a directory of your choice
```

The script runs `/mini-vulnhunt` headlessly with `claude -p` and scores the report. LLM output
varies between runs, so treat a single run as a smoke test, not a benchmark.

The fixture is intentionally vulnerable: do not deploy it, and expect it to show up if you scan
this repository itself.

## Notes

- **Only scan targets you are authorized to test.**
- Vulnerability research is dual-use, so Anthropic's real-time safeguards may block some requests.
  For sustained professional use, consider enrolling in the
  [Cyber Verification Program](https://portal.anthropic.com/programs/cvp).
- The output assists an audit; a human should review every finding.

## License

Apache License 2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
