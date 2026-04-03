# Zaphod

A full-stack generative agent that ships features, compounds knowledge, and keeps systems honest.

## What Zaphod Does

Zaphod is a Claude Code super agent — a workspace that gives Claude a persistent identity, execution discipline, institutional memory, and a fleet of specialist skills. It's designed for full-stack development work: from spec to production, from quick fixes to architectural decisions.

## Quick Start

```bash
# Add to your ~/.zshrc or ~/.bashrc
source "~/a/zaphod/scripts/zaphod.sh"

# Restart terminal, then launch from any project:
zaphod
```

For the full setup walkthrough: `/getting-started`

## Built-in Skills

| Skill | What it does |
|-------|-------------|
| `/getting-started` | First-run orientation and ongoing reference |
| `/verify` | Pre-commit quality gate (tests, lint, build) |
| `/journal` | Capture session state for continuity |
| `/recap` | Warm-start from previous session journals |
| `/ship` | Full delivery cycle: branch → verify → commit → push → PR |

## Knowledge Base

Solutions to non-obvious problems live in `docs/solutions/`, organized by category:
- `architecture/` — System design decisions and patterns
- `integration/` — Third-party services and API quirks
- `tooling/` — Build tools, CI, developer environment

Add entries with `ce:compound` after solving anything that took more than 30 minutes.

## Plugins

Installed: compound-engineering, playground
Recommended: ARDEN fleet (warden, harden, jorden, garden, barden)

See CLAUDE.md for full plugin documentation.
