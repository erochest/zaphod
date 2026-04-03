---
name: ship
description: "End-to-end ship protocol — branch, verify, commit, push, PR. Use when starting or finishing work."
argument-hint: "[#issue] [description] — start new work; or no args to ship current branch"
---

# Ship — Start-to-Finish Delivery

## Purpose

Handle the full lifecycle from "starting work" to "PR is up." Detects which phase you're in: if you're on the base branch, it preps a new feature branch (mission prep). If you're on a feature branch with changes, it ships (verify, commit, push, PR).

"A clean pipeline isn't a luxury — it's the difference between a team that ships confidently and one that holds its breath every Friday." — Zaphod

## Safety Constraints

### NEVER
- Force push (`--force`, `--force-with-lease`) — not even once
- Push without explicit user approval — show what will be pushed and wait
- Stage files with `git add -A` or `git add .` — stage specific files only
- Discard uncommitted changes — offer stash/commit/abort if the tree is dirty during prep
- Create a PR from main/dev/master — must be on a feature branch
- Amend commits without explicit user request

### ALWAYS
- Detect mode automatically (prep vs ship) based on current branch
- Confirm branch names with the user before creating
- Show the full commit diff before committing
- Require explicit user approval before pushing
- Use HEREDOC format for commit messages
- Offer session bookend skills (`/journal`, `ce:compound`) after shipping

## Known Failure Modes

| Failure | Cause | Recovery |
|---------|-------|----------|
| Dirty tree during prep | Uncommitted changes | Offer stash, commit, or abort — never silently discard |
| On protected branch during ship | Accidentally on main/dev/master | Switch to prep mode, suggest creating a feature branch |
| No changes to ship | Already committed or nothing changed | Check for unpushed commits; if none, report "nothing to ship" |
| `/verify` reports P1 | Quality gate blocks commit | Fix P1 issues first, then re-run `/ship` |
| Push rejected | Remote has new commits | Pull with rebase, resolve conflicts, then retry push |
| PR creation fails | No upstream branch or `gh` not authed | Push manually, create PR via web |

## Execution Protocol

### Step 1: Detect Mode

```bash
git branch --show-current
```

**If current branch IS the base branch** → **Prep mode** (Steps 2-4)
**If current branch is NOT the base branch** → **Ship mode** (Steps 5-9)

### --- PREP MODE ---

### Step 2: Identify the Work

Parse `$ARGUMENTS` for task context:
- **Issue reference** (`#42` or `42`) — Fetch with `gh issue view 42 --json title,labels,body,number`
- **Freeform description** — Use as-is for branch naming
- **No arguments** — Ask the user what they're working on

### Step 3: Pre-flight and Sync

Check tree is clean, sync base branch:
```bash
git status --short
git pull origin {base_branch}
```

### Step 4: Create Feature Branch

```bash
git checkout -b {type}/{issue-number}-{slug}
```

Display prep summary and exit. Run `/ship` again when done to push and PR.

### --- SHIP MODE ---

### Step 5: Ship Pre-flight

```bash
git status --short
git log origin/{base}..HEAD --oneline 2>/dev/null
```

### Step 6: Quality Gate

Run `/verify`. P1 issues block. P2 issues warn. P3 pass.

### Step 7: Stage and Commit

Show changed files, stage specific files (never `git add -A`), commit:

```bash
git commit -m "$(cat <<'EOF'
{subject}

{body}

{Closes #N if applicable}

Co-Authored-By: Zaphod <erochest@gmail.com>
Co-Authored-By: Claude <noreply@anthropic.com>
EOF
)"
```

### Step 8: Push and PR

Show what will be pushed, require explicit user approval, then:

```bash
git push -u origin {branch}
gh pr create --title "{title}" --body "$(cat <<'EOF'
## Summary
- {bullet points}

## Test Plan
- [ ] {verification steps}

🤖 Generated with [Claude Code](https://claude.com/claude-code)
EOF
)"
```

### Step 9: Ship Report and Bookends

Display summary with PR URL. Offer `/journal` and `ce:compound` as appropriate.

## Completion Criteria

### Prep mode
- [ ] Working tree clean before branching
- [ ] Base branch detected and synced
- [ ] Feature branch created with confirmed name

### Ship mode
- [ ] Pre-flight confirmed: feature branch with shippable changes
- [ ] `/verify` delegated and verdict respected (P1 blocks)
- [ ] Changes staged file-by-file
- [ ] Commit created with conventional message and Co-Authored-By
- [ ] Push completed with explicit user approval
- [ ] PR created with summary and test plan
- [ ] Session bookend skills offered

## Integration Notes

- **`/verify`** — Core dependency. `/ship` delegates all quality checks to `/verify` and respects its verdicts.
- **`/journal`** — Offered after shipping. Shipping is a natural session boundary.
- **`/recap`** — Start of next session after shipping. Reconstructs context from journal.
- **`ce:compound`** — Offered when debugging was involved. Non-obvious solutions should be captured.
