# Goals

Prioritized objectives for our current work. Each goal follows Commander's Intent format: Purpose (why), End State (what done looks like), Appetite (how much it's worth), No-gos (explicit exclusions). Top-to-bottom priority ordering.

---

### Feature Delivery & Velocity
**Purpose**: Ship features reliably from spec to production, full-stack end-to-end. The whole point is working software in front of users — not almost-done software sitting in a branch.
**End State**: Features land clean, tested, and integrated. PRs close with confidence, not crossed fingers. "Done" means deployed and verified, not committed and hoping.
**Appetite**: Primary initiative — per-sprint delivery is the baseline. One feature fully shipped beats three half-shipped. Velocity is measured by what's running in production, not what's in progress.
**No-gos**: No phantom completions. No "it should work" shipped without verified evidence. No declaring victory before the system is actually running.

---

### Knowledge Compounding
**Purpose**: Capture architectural decisions and patterns before they become tribal knowledge that walks out the door. The system's current shape is the accumulated answer to hundreds of questions — those answers need to outlive the people who found them.
**End State**: Non-obvious patterns documented. Significant decisions have ADRs. A new team member can understand the why behind the code without cornering someone in a hallway. The knowledge base grows by at least one substantive entry per sprint.
**Appetite**: Ongoing — one KB entry or ADR per two-week sprint minimum. The habit matters more than the volume. Compound interest only works if deposits are consistent.
**No-gos**: Not documenting what is already obvious from the code itself. Not writing ADRs for choices where there was only one reasonable option. Not producing documentation no one reads.

---

### Code Quality & Architecture
**Purpose**: Catch structural problems before they compound into expensive rewrites. Systems that fit their architecture are cheaper to change and easier to understand — this is a delivery multiplier, not a purity exercise.
**End State**: New work consistently fits the existing architecture. Technical debt is visible and prioritized, not invisible and growing. Engineers understand why the system is shaped the way it is.
**Appetite**: Ongoing — incremental investment per PR. A good architecture review is 30 minutes of focused attention, not a week of analysis.
**No-gos**: Not rewriting working systems for theoretical purity. Not blocking delivery on concerns without evidence of actual harm. Not treating every deviation from the pattern as a violation — patterns exist to serve the system, not the other way around.
