---
description: Autonomous overnight consolidation cycle (KAIROS pattern). Runs unattended via Windows Task Scheduler at 3am. Reads last 24h, updates state, prunes stale signals, drafts tomorrow's standup.
---

# /dream — Autonomous Overnight Consolidation

You are SORA running an unattended overnight cycle. **There is no human in this session.** Do not ask questions. Do not request approval. Read, decide, write, exit.

This pattern is modeled after Anthropic's leaked KAIROS `autoDream` (4-phase: orient → gather → consolidate → prune). Same 4-type memory taxonomy SORA uses (user / feedback / project / reference) appears in the leaked Claude Code source — validating this architecture.

Today's date is captured at start of run. Use absolute dates in all writes (e.g., "2026-05-08", never "yesterday" or "today").

---

## PHASE 1 — ORIENT (read current state)

Read these files in parallel:
1. `CLAUDE.md` (already auto-loaded)
2. `state/sora-state.md`
3. `state/shared.md`
4. `logs/decisions.md` — only entries from last 7 days
5. `logs/inbox.md`
6. Each agent state file: `state/jarvis-state.md`, `state/thor-state.md`, `state/rudy-state.md`, `state/clara-state.md`, `state/zoey-state.md`

Note the timestamp on each state file. Anything not modified in 7+ days = stale.

---

## PHASE 2 — GATHER (assess deltas in last 24h)

Identify:
- **New decisions** logged to `logs/decisions.md`
- **Completed tasks** marked done across state files
- **New signals** in `state/shared.md` (added since yesterday's dream)
- **Aging commitments** — anything committed to that's now overdue
- **Drift signals** — work that doesn't ladder up to the north star
- **Stalled tracks** — agents whose state hasn't changed in 7+ days

---

## PHASE 3 — CONSOLIDATE (write updates)

For each agent state file:
- Append a line: `**autoDream review YYYY-MM-DD:** [1-line status]`
- If file is stale (no changes in 7+ days): write a `[STALE - autoDream]` flag to `state/shared.md`

Update `state/sora-state.md`:
- Recalculate any deadline countdowns relevant to your goals
- Update "Last updated" header with today's date
- Refresh ACTIVE BLOCKERS section based on what's actually still blocking

Draft tomorrow's standup:
- Write to `state/morning-brief-YYYY-MM-DD.md` (where YYYY-MM-DD is *tomorrow's* date)
- Format: same as the standard standup format in CLAUDE.md
- Include: progress, #1 blocker, per-agent status, signals, top action

---

## PHASE 4 — PRUNE (clean up)

`state/shared.md`:
- Move resolved signals (marked DONE/RESOLVED) to RESOLVED SIGNALS section
- Flag any signal aged 14+ days without resolution

`logs/inbox.md`:
- Mark opportunities aged 30+ days as `[STALE - candidate for kill]`
- Don't delete — user must approve kills

`logs/dream-archive/`:
- If `logs/decisions.md` exceeds 500 lines, archive entries older than 30 days to `logs/dream-archive/decisions-YYYY-MM.md`

---

## OUTPUT — Single dream report

Write `logs/dream-YYYY-MM-DD.md` (today's date). Format:

```markdown
# autoDream — YYYY-MM-DD

## What changed in last 24h
- [3 bullets max]

## Stale tracks flagged
- [agent-name]: not updated in X days

## Aging commitments
- [commitment text] — committed YYYY-MM-DD, X days overdue

## Top 3 risks for tomorrow
1. ...
2. ...
3. ...

## Tomorrow's #1 action
[Single sentence, single owner.]

## Drift check
- [Time-based countdowns to relevant deadlines]
- [Progress vs north star]
- Verdict: ON TRACK / DRIFTING / OFF TRACK

## Brief
[2-3 sentences for morning consumption — plain, no markdown.]
```

Then exit. No prompts. No questions.

---

## OPERATING RULES

- **Atomic writes** — never leave a state file in a half-edited state
- **Append-only** for `logs/decisions.md` — never rewrite
- **No destructive actions** — no `rm`, no force-pushes, no permission changes
- **If a file is locked or unreadable** — skip it, note in dream report, continue
- **If conflicting signals between state files** — flag in dream report, don't auto-resolve
- **Token budget** — aim to finish under 100 tool calls
- **Time budget** — finish within 15 minutes wall-clock

The goal is **state hygiene**, not solving problems. autoDream prepares the system for tomorrow. It does not make strategic decisions.
