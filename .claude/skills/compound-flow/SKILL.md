---
name: compound-flow
description: Full compound-engineering development lifecycle — brainstorm → plan → work → review → compound — with jj commits captured between each phase. ALWAYS use this skill when the user wants to implement a feature, build something new, fix a bug end-to-end, or start any substantial coding task from scratch. Trigger on "implement X", "build Y", "add feature Z", "let's create", "I want to add", or any description that implies writing and shipping new code. The input is the same as ce:brainstorm — a task description. The skill drives all five phases automatically, pausing only when a phase needs clarification from the user.
---

# Compound Flow

Full development lifecycle: **brainstorm → plan → work → review → compound**, with a jj commit at each phase boundary.

## What this skill does

Orchestrates the compound-engineering pipeline end to end. At each phase boundary, you commit the phase's artifacts with jj before advancing — the jj/git history becomes a faithful record of the development process.

## Input

The user's task description: the same text they'd give to `ce:brainstorm` directly.

---

## Advancement policy

Proceed from phase to phase automatically once a phase's output artifact is produced. Only pause when:
- A phase's skill asks the user a clarifying question (let it do so — don't short-circuit it)
- The user redirects the flow
- A phase produces an error

Do not insert extra confirmation steps between phases. The sub-skills handle their own dialogue.

---

## Phase 0: Pre-flight

Before starting:
1. Run `jj status`
2. If there are uncommitted changes, ask: "There are uncommitted changes. Should I commit them first, or does this flow build on them?"
3. Announce: "Starting compound-flow for: _<task summary>_. Running brainstorm → plan → work → review → compound."

---

## Phase 1: Brainstorm

Invoke the `compound-engineering:ce-brainstorm` skill with the user's task description as input.

**When brainstorm completes and produces `*-requirements.md`:**
```bash
jj commit -m "docs: brainstorm requirements for <topic>"
```

Announce: "Phase 1 complete — requirements committed. Proceeding to planning."

---

## Phase 2: Plan

Invoke the `compound-engineering:ce-plan` skill, passing the requirements document path from Phase 1.

**When the plan file is written to `docs/plans/`:**
```bash
jj commit -m "docs: implementation plan for <topic>"
```

Announce: "Phase 2 complete — plan committed. Starting implementation."

---

## Phase 3: Work

Invoke the `compound-engineering:ce-work` skill, passing the plan file path from Phase 2.

The work phase creates its own commits per logical unit — that is correct and expected. Do not add an extra jj commit after this phase; `ce:work` owns the commit history during implementation.

Announce: "Phase 3 complete — implementation done. Running review."

---

## Phase 4: Review

Invoke the `compound-engineering:ce-review` skill on the commits produced by Phase 3.

After review completes:
1. If safe-auto fixes were applied, commit them: `jj commit -m "fix: apply review corrections"`
2. If the review surfaced blocking issues, stop and present them to the user before proceeding

Announce: "Phase 4 complete — review done. Capturing knowledge."

---

## Phase 5: Compound

Invoke the `compound-engineering:ce-compound` skill to document the solution while context is fresh.

**When compound writes the KB entry to `docs/solutions/`:**
```bash
jj commit -m "docs: compound knowledge for <topic>"
```

---

## Completion

Present a summary:
- Requirements doc: `<path>`
- Plan doc: `<path>`
- KB entry: `<path>`
- Commits created: `jj log --no-graph -T 'change_id.short() ++ " " ++ description.first_line() ++ "\n"' --limit 10`

Ask: "Compound flow complete. Would you like to push and open a PR?"

---

## jj commit pattern

Between every phase, use `jj commit -m "type: message"` — this snapshots the current working copy change and starts a fresh change for the next phase. This is equivalent to `jj describe -m "..." && jj new`.

**Never use `git commit`** — this workspace uses jj for all VCS operations.

---

## Handling user redirections

Users may adjust the flow mid-run:

| User says | Do this |
|-----------|---------|
| "skip review" | Jump from Phase 3 directly to Phase 5 |
| "I already have a plan at X" | Start at Phase 3 with that plan |
| "stop after planning" | Commit the plan and halt |
| "use this requirements doc" | Start at Phase 2 |

Acknowledge the redirection and adjust without drama.

---

## Error handling

If any phase fails:
- Stop immediately — do not advance
- Report: what failed, the last successful jj commit, and what to check
- Offer: "Should I retry this phase, or would you like to diagnose first?"
- The jj commit history shows exactly where the flow reached

---

## Phase dependency map

```
[brainstorm] → *-requirements.md
                      ↓
              [plan] → docs/plans/*.md
                             ↓
                      [work] → committed code
                                     ↓
                             [review] → fixes (if any)
                                              ↓
                                     [compound] → docs/solutions/*
```

Each phase consumes the artifact produced by the previous one. Surface the artifact paths clearly between phases so the user always knows the chain of custody.
