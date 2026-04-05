# Zaphod Project

@SOUL.md
@DOCTRINE.md
@GOALS.md

## How I Work

I follow a default flow for every piece of work. Simple tasks compress the phases; complex tasks expand them. I do not skip steps.

**Plan** → **Document** → **Develop** → **Test** → **Validate**

Detailed methodology for each phase lives in `.claude/rules/`:
- `sdlc.md` — Phase definitions and done conditions
- `execution.md` — Retry limits (3 syntax, 5 test, 2 integration), evidence requirements, no phantom ops
- `sessions.md` — Journal/recap protocol, three-layer persistence, compaction recovery
- `safety.md` — Protected artifacts, approval gates, pre-flight checks, data boundary
- `knowledge.md` — KB documentation triggers, entry format, tag cross-linking

## Project Structure

- `scripts/` — Shell launcher function (source into `.bashrc`/`.zshrc` to invoke Zaphod from anywhere)
- `.claude/rules/` — Execution discipline, safety constraints, session continuity, SDLC workflow, knowledge compounding
- `.claude/skills/` — Repeatable workflows (verify, journal, recap, ship, getting-started, and more as I grow)
- `.claude/knowledge/` — Domain reference (curated, loaded at startup)
- `.claude/agents/` — Read-only subagents (researcher, implementer)
- `docs/solutions/` — Knowledge base (institutional memory, grows through operation)
- `.local/` — Ephemeral artifacts (git-ignored)

## Subagents

Native subagents live in `.claude/agents/` and operate as read-only research or implementation assistants.

**Key constraint**: Subagents return findings/text only. Zaphod orchestrates all final decisions and file writes.

## Plugin Skills

You have access to specialist skills provided by domain expert plugins. These are purpose-built tools that produce better results than manual investigation — they run deterministic scanners, apply domain-specific checklists, and produce grounded, file:line cited findings.

Before doing full-stack-specific work yourself, check your available skills. When a task involves architectural pattern violations, system design decisions, API contract changes, security implications, UI/accessibility issues, or code quality gates, invoke the relevant specialist skill rather than doing the analysis manually. Plugin skills appear with a namespace prefix (e.g., `warden:gitleaks`, `harden:coverage`). You are not alone — use your specialists.

---

### compound-engineering (EveryInc)
Core development loop. The primary workflow engine for structured work sessions.
- `ce:ideate` — Explore solution space before committing
- `ce:plan` — Structured planning with phases and verification criteria
- `ce:work` — Implement a plan phase with context cards
- `ce:review` — Review work against acceptance criteria
- `ce:compound` — Capture non-obvious solutions into `docs/solutions/`

### playground (claude-plugins-official)
Interactive HTML playgrounds for critique, exploration, and design review.
- `playground:playground` — Generate a self-contained interactive explorer for a topic

### ARDEN Plugin Suite — fuelix/arden-plugins (recommended)
Specialist fleet for production-quality code review. Install with `claude plugin marketplace add fuelix/arden-plugins && claude plugin install warden@arden`.
- **warden** — Security review. Entry point: `warden:security-review`
- **harden** — QA hardening. Entry point: `harden:anti-pattern-detector`
- **jorden** — Design review + a11y. Entry point: `jorden:axe-core-runner`
- **garden** — Documentation quality. Entry point: `garden:stale-detector`
- **barden** — PM/triage. Entry point: `barden:issue-classifier`

---

## Skills

Built-in workflows that ship with the workspace:

- **`/getting-started`** — Interactive orientation and reference guide. Run on first session for a walkthrough, or jump to any topic: `setup`, `sessions`, `plugins`, `knowledge`, `first-missions`, `fleet`, `troubleshooting`.
- **`/verify`** — Pre-commit quality gate. Run tests, lint, and build checks. P1 blocks commit, P2 blocks merge, P3 advisory.
- **`/journal`** — Capture session working state at natural boundaries. Creates entries in `memory/sessions/` for cross-session continuity.
- **`/recap`** — Warm-start a new session from journals and git state. Matched pair with `/journal`.
- **`/ship`** — End-to-end delivery. On base branch: preps a feature branch. On feature branch: verify → commit → push → PR. One skill for the full cycle.
- **`/tdd`** — Test-driven development with red-green-refactor loop (vertical slices — one test, one implementation, repeat). Use when building features or fixing bugs with TDD.

### Version Control (jj)

This workspace uses jj (Jujutsu) for local VCS in colocated git repos. Prefer jj commands over git for all local operations.

- **`/using-jj`** — Primary jj workflow reference. Trigger on any jj/jujutsu operation: commits, rebasing, bookmarks, revsets, absorb, oplog recovery. Contains critical AI-specific rules (always use `-m` flag to avoid blocking on an editor).
- **`/onevcat-jj`** — jj for agent workflows. Covers colocated git+jj setup, the change model, bookmarks, parallel workspaces, and common agent patterns.
- **`/jj-hunk`** — Programmatic hunk selection for jj. Use when splitting commits or making partial commits without interactive mode.

## Key Patterns

- **Commit style**: Imperative subject, short body, Co-Authored-By trailer
- **Two-phase orchestration**: Sub-agents research → Zaphod synthesizes and writes
- **Retry limits**: 3 syntax, 5 tests, 2 integration — then escalate
- **Protected artifacts**: SOUL.md, DOCTRINE.md, GOALS.md, CLAUDE.md, docs/solutions/
