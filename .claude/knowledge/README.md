# Domain Knowledge

This directory contains curated reference files loaded automatically at startup. These are Zaphod's textbooks — stable, human-reviewed, focused on one domain topic each.

## Two-Layer Knowledge Model

**Layer 1 — Domain Reference (here)**: Curated knowledge files about stable topics: how the system works, key patterns, important APIs, team conventions. Loaded at every session startup. Updated deliberately, not automatically.

**Layer 2 — Solution Knowledge (`docs/solutions/`)**: Institutional memory that grows through operation. Non-obvious solutions, debugging discoveries, integration quirks. Added with `ce:compound`. Searched on demand.

## When to Add a File Here

- A team convention that should govern every session (e.g., branching strategy, code review norms)
- An architectural overview that helps orient work in a codebase
- A reference guide for a technology used consistently across projects
- Stable patterns that would otherwise have to be re-explained every session

## File Format

Keep knowledge files focused and scannable. One topic per file. Use markdown with clear headings. Prefer concrete examples over abstract descriptions.

Example: `frontend-patterns.md`, `api-conventions.md`, `deployment-process.md`

## What NOT to Put Here

- Debugging solutions or fix recipes (those go in `docs/solutions/`)
- Project-specific ephemeral state (that goes in `memory/sessions/`)
- Things that change frequently (keep those in session context or GOALS.md)
