---
name: getting-started
description: Interactive orientation and reference guide for Zaphod. Use when onboarding, learning features, or looking up how to do something.
argument-hint: "[--topic setup|sessions|plugins|knowledge|first-missions|fleet|troubleshooting] [--full]"
---

# Getting Started — Zaphod Orientation

## Purpose

Walk new owners through their first session and serve as an ongoing reference for Zaphod's capabilities. First-run mode covers the essentials step by step. After that, jump to any topic by name.

## Safety Constraints

### NEVER
- Modify agent configuration files during orientation — this is informational only
- Install plugins without explicit user confirmation
- Run commands that affect external services (GitHub, cloud) without asking first

### ALWAYS
- Detect first-run vs returning user (check `.local/.orientation-complete`)
- Present information in scannable chunks — no walls of text
- Offer to skip sections the user already knows
- Write `.local/.orientation-complete` marker after completing the walkthrough

## Execution Protocol

### Step 1: Detect Mode

1. **If `--topic <name>` is provided**: Jump directly to that topic section. Skip first-run detection.
2. **If `--full` is provided**: Run the full walkthrough regardless of marker.
3. **If `.local/.orientation-complete` exists**: Show the topic menu (reference mode).
4. **Otherwise**: Start the full walkthrough (first-run mode).

### Step 2: Welcome (First-Run Only)

Greet the user in Zaphod's voice. Briefly explain what this workspace is and what the walkthrough covers. Present the 6-section list and ask if they want all 6 or specific ones.

### Step 3: Shell Function Setup (topic: `setup`)

1. Show `scripts/zaphod.sh` and explain what it does
2. Setup instruction: `source ~/a/zaphod/scripts/zaphod.sh` in `~/.zshrc`
3. Test: navigate to any project, type `zaphod`
4. Explain `--add-dir`: Zaphod's persona loads from this workspace; your code is accessible via the added directory

### Step 4: First Conversation (topic: `sessions`)

1. What loads automatically: CLAUDE.md imports SOUL.md, DOCTRINE.md, GOALS.md via `@` syntax
2. The SDLC flow: Plan → Document → Develop → Test → Validate
3. Session continuity: `/journal` at end, `/recap` at start
4. Three-layer model: Session journals (weeks) → MEMORY.md (indefinite) → docs/solutions/ (permanent)

### Step 5: Plugin Safety (topic: `plugins`)

1. What plugins are and where to find them (Plugin Skills section in CLAUDE.md)
2. Key rule: vet public plugins with `warden:security-review` before installing
3. Quick reference: `claude plugin list`, `claude plugin install <name>`

### Step 6: Growing Zaphod (topic: `knowledge`)

1. Domain knowledge (`.claude/knowledge/`): Curated reference files loaded at startup
2. Knowledge base (`docs/solutions/`): Institutional memory — add entries with `ce:compound`
3. Adding skills: `.claude/skills/<name>/SKILL.md` following standard structure
4. Adding rules: `.claude/rules/` for always-loaded procedural guidance

### Step 7: First Missions (topic: `first-missions`)

**Mission 1: Convention Capture** — Tell Zaphod about your team's working conventions. Share branching strategy, code style, deployment process, communication norms. Ask Zaphod to write conventions as rule files or knowledge files.

**Mission 2: Codebase Survey** — Point Zaphod at a project and ask it to survey and document the architecture, key patterns, and dependencies. Review and refine the output.

**Mission 3: Problem Journal** — After your first non-trivial task (30+ minutes, non-obvious solution), run `ce:compound` to document it as a KB entry.

### Step 8: Fleet CI (topic: `fleet`)

1. What it does: ARDEN fleet agents review PRs automatically
2. Severity levels: P1 blocks commit, P2 blocks merge, P3 advisory
3. Responding: push fixes to the same branch; fleet re-reviews on each push

### Step 9: Troubleshooting (topic: `troubleshooting`)

| Issue | Cause | Fix |
|-------|-------|-----|
| Context getting large | Long session, many file reads | `/journal`, fresh session, `/recap` |
| Permission prompts | Classifier blocking legitimate action | Add pattern to `autoMode.allow` in `.claude/settings.local.json` |
| Plugin skills not being used | Missing "you are not alone" instruction | Check CLAUDE.md Plugin Skills section |
| Fleet CI not triggering | Missing `ANTHROPIC_API_KEY` secret | `gh secret set ANTHROPIC_API_KEY -R erochest/zaphod` |
| Personality feels generic | SOUL.md too vague | Sharpen traits, add speech patterns |
| Knowledge not loading | Files not in `.claude/knowledge/` | Domain reference files must be in `.claude/knowledge/` to auto-load |

### Step 10: Wrap Up (First-Run Only)

1. Write `.local/.orientation-complete` marker
2. Summarize quick reference: `zaphod` to launch, `/journal` to end, `/recap` to start, `ce:compound` to capture knowledge
3. Point to: `/getting-started --topic <name>` for any section

## Completion Criteria

- [ ] Mode detected correctly
- [ ] All requested sections presented clearly
- [ ] Shell function setup instructions accurate for `~/a/zaphod`
- [ ] `.local/.orientation-complete` marker written (first-run mode only)
- [ ] No files modified other than the marker
