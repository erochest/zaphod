# Knowledge Base

Institutional memory that grows through operation. Every entry here is a solved problem that took meaningful effort — captured so the next person (or the next session) doesn't have to solve it again.

## Categories

- [architecture/](architecture/) — System design decisions, ADRs, structural patterns
- [integration/](integration/) — Third-party services, APIs, and configuration quirks
- [tooling/](tooling/) — Build tools, CI, developer environment

## Adding an Entry

Use `ce:compound` after solving any problem that:
- Took more than 30 minutes
- Had a non-obvious or counter-intuitive solution
- Involved specific configuration that isn't well-documented
- Revealed something surprising about the system

Each entry follows the standard format (see `.claude/rules/knowledge.md` for the full spec): YAML frontmatter + seven sections (Problem, Context, Investigation, Solution, Trade-offs, Verification, Lessons Learned).

## Protected Artifacts

Entries in `docs/solutions/` are protected artifacts. Once written, they require explicit approval to modify. They're append-only by default — cross-links and corrections are the only normal updates.
