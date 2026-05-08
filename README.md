# SORA — Self-Improving Multi-Agent OS for Claude Code

**A personal AI organization that updates itself overnight.**

SORA is a multi-agent operating system that runs entirely inside [Claude Code](https://docs.anthropic.com/en/docs/claude-code). One orchestrator routes work to five domain agents. State persists across sessions in markdown files. A nightly consolidation cycle (KAIROS pattern) reads the day's activity, prunes stale signals, and drafts tomorrow's standup before you wake up.

No framework. No dependencies. Just Claude Code's native primitives, a clear architecture, and one new pattern that Anthropic's leaked source code accidentally validated.

```
                    YOU (CEO)
                      │
                   SORA (Chief of Staff)
                      │
     ┌──────────┬─────┴─────┬──────────┬──────────┐
  JARVIS      THOR        RUDY      CLARA       ZOEY
  AI/Build  Business    Career    Exec Asst   Growth
     │         │           │          │
   Lena      Marco       Nell       Mika
   Scout

       └─── autoDream (nightly KAIROS cycle) ───┘
```

---

## What's New in v3.5 (May 2026)

Three frontier patterns from Anthropic's Code w/ Claude SF conference (May 6, 2026), all running locally:

### 1. autoDream — Self-Improving State
A nightly slash command (`/dream`) runs unattended via Windows Task Scheduler at 3am. It reads the last 24h, identifies what changed, flags stale tracks, prunes resolved signals, and drafts tomorrow's standup. Modeled after Anthropic's leaked **KAIROS** architecture (March 31, 2026 npm source map disclosure).

The 4-phase pattern: **orient → gather → consolidate → prune.**

You wake up to a system that already reviewed yesterday and prepped today.

### 2. OUTCOMES Pattern — Bounded Iteration
Every agent task starts by restating the outcome and defining the proof. Iteration is bounded: 2 attempts per approach, 3 approaches max, then escalate via `state/shared.md`. Replaces unbounded loops with verifiable completion. No more "I tried" — only "Done means X."

### 3. Advisor Strategy — Opus Plans, Sonnet Executes
Default to `/model opus-plan` for hard work. Per Anthropic's own May 2026 benchmarks: 11.9% cost reduction, +2.7pp on SWE-bench Multilingual vs Sonnet alone. Strategic planning gets Opus quality at near-Sonnet cost.

### The KAIROS validation
On March 31, 2026, a misconfigured npm release accidentally bundled an unobfuscated TypeScript source map — exposing ~512K lines of Claude Code source. Inside: KAIROS, Anthropic's unshipped persistent agent architecture. Its memory taxonomy uses **four types** (user, feedback, project, reference) and a **four-phase consolidation cycle** (orient, gather, consolidate, prune).

SORA already had the four-type taxonomy. The autoDream cycle in v3.5 implements the four phases. Anthropic's internal architecture and SORA's design converged independently.

---

## What It Does

Most people use Claude as a single assistant. SORA turns it into an organization.

**Routing.** You talk to Sora. Sora figures out which agent should handle the work and spawns them with full context. Say "find me a job at Stripe" and Rudy activates. Say "build me a landing page" and Jarvis spins up. Say "what's my schedule" and Clara takes over.

**Persistent state.** Every agent reads and writes markdown state files. Tomorrow's session picks up exactly where today's left off. No re-explaining. No lost context.

**Cross-agent coordination.** A shared signal bus (`state/shared.md`) lets agents communicate asynchronously. Rudy lands an interview → he signals Jarvis to prep a portfolio project and Clara to block calendar time. All through state files.

**Escalation matrix.** Reversible decisions within a domain → the agent handles it. Costs money, crosses domains, or contradicts a previous decision → it escalates to you.

**Self-maintenance.** autoDream runs every night. State files don't go stale. Drift gets flagged. Tomorrow's brief is ready before you open the laptop.

---

## How It Works

The system runs on five primitives Claude Code provides natively:

### 1. CLAUDE.md (Auto-loaded Brain)
Claude Code automatically loads `CLAUDE.md` at session start. This file IS Sora — routing table, escalation matrix, standup protocol, model strategy.

### 2. Sub-Agents (`.claude/agents/`)
Each agent is a markdown file with frontmatter. Each gets a fresh context window, its own tools, and a clear role.

### 3. State Files (`state/`)
Plain markdown that persists between sessions. Each agent has its own state plus a shared signal bus. No database. No external service.

### 4. Slash Commands (`.claude/commands/`)
Reusable workflows you trigger by name. The `/dream` command runs the nightly KAIROS consolidation cycle.

### 5. Headless Cron (`scripts/`)
`claude -p "/dream"` runs unattended via OS scheduler. The system maintains itself between sessions.

---

## Getting Started

### Prerequisites
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed and authenticated
- A project directory where you want SORA to live

### Setup (5 minutes)

1. **Clone this repo into your project root:**
   ```bash
   git clone https://github.com/codeVader25/sora-agent-os.git my-sora
   cd my-sora
   ```

2. **Edit `CLAUDE.md`** — Replace `YOUR_NAME` with your name and set your north star goal. Only file you must customize before starting.

3. **Start Claude Code in the project directory:**
   ```bash
   claude
   ```

4. **Talk to Sora.** It auto-loads `CLAUDE.md`, checks state files, and asks what you want to work on.

5. **Say "run standup"** to see system status.

### Optional: Enable autoDream (recommended)

The killer feature. State files stop going stale. Tomorrow's standup is pre-drafted overnight.

**Windows:**
1. Edit `scripts/autodream.ps1` — set `$ProjectRoot` to your project path
2. Open PowerShell as **Administrator**, then:
   ```powershell
   cd <your-project>\scripts
   powershell -ExecutionPolicy Bypass -File .\install-autodream.ps1
   ```
3. Test: `Start-ScheduledTask -TaskName 'SORA-autoDream'`
4. Tomorrow morning, check `state/morning-brief-YYYY-MM-DD.md`

**macOS / Linux:** See `scripts/README.md` for the equivalent cron setup.

---

## Agent Routing

| What You Say | Routes To | What Happens |
|-------------|-----------|--------------|
| "Build me a landing page" | **Jarvis** (AI/Build) | Spawns build agent, produces deployable code |
| "Research the dehumidifier market" | **Thor** (Business) | Spawns business agent, runs market analysis |
| "Find me jobs at Anthropic" | **Rudy** (Career) | Spawns career agent, searches and evaluates roles |
| "Remind me about Mom's birthday" | **Clara** (Exec Assistant) | Spawns EA agent, logs dates and reminders |
| "Draft a LinkedIn post about this" | **Zoey** (Growth) | Spawns content agent, creates platform-native content |
| "What should I focus on?" | **Sora** (direct) | Handles strategic/cross-domain questions itself |

---

## The Agent Team

### Domain Agents (5)
| Agent | Domain | Owns | Mini-Agents |
|-------|--------|------|-------------|
| **Jarvis** | AI & Build | Code, deploy, tools, projects | Lena, Scout |
| **Thor** | Business | Products, sourcing, margins, brands | Marco |
| **Rudy** | Career | Job search, applications, interviews | Nell |
| **Clara** | Executive Assistant | Calendar, reminders, life admin | Mika |
| **Zoey** | Growth & Brand | Content, audience, platforms | — |

### Mini-Agents (5)
Spawned by domain agents for focused sub-tasks. They get minimal context, do one thing well, and report back.

| Mini-Agent | Spawned By | Purpose |
|------------|-----------|---------|
| **Lena** | Jarvis | Code review — bugs, security, best practices |
| **Scout** | Jarvis | Scan AI ecosystem for opportunities and tools |
| **Marco** | Thor | Market research — demand, pricing, competition |
| **Nell** | Rudy | Company deep-dive — culture, growth, fit |
| **Mika** | Clara | Travel logistics — flights, hotels, costs |

---

## The OUTCOMES Pattern

Every agent has this block at the top of its definition:

```
## OUTCOMES PATTERN (mandatory for every task)
1. Restate the outcome: "Done means: [verifiable result]"
2. Define the proof — what file/state/event proves it's done?
3. Pick the shortest path, not the most thorough.

While working:
- After each step, check: am I closer to the outcome?
- Stuck on the same approach 2x → switch approaches
- 3 approaches all fail → STOP, write blocker to shared.md, escalate
- Never claim done without verifying against the success criterion
```

This kills the most common agent failure mode: unbounded iteration. Agents either complete with proof, switch approach, or escalate clearly. No "I tried but..." answers.

---

## Escalation Matrix

| Situation | Who Decides |
|-----------|------------|
| Within one agent's domain, reversible | Agent decides autonomously |
| Costs money (any amount) | You approve |
| Crosses two agent domains | Sora coordinates |
| Contradicts a previous logged decision | Sora flags, you decide |
| Changes the north star goal | Always you |
| High-priority opportunity detected | Sora notifies immediately |
| Agent stuck for 2+ interactions | Sora reframes the problem |
| Irreversible action (sending emails, payments) | You approve |

---

## State Management

### Per-Agent State (`state/{agent}-state.md`)
Each agent's projects, blockers, pending decisions, and next actions.

### Shared Signal Bus (`state/shared.md`)
Cross-agent communication:
```
[RUDY -> JARVIS] Interview at Stripe Thursday — prep portfolio | Urgency: THIS_WEEK
[JARVIS -> ZOEY] v2 of landing page shipped — create launch content | Urgency: NOW
[CLARA -> ALL] API credits at 80% — monitor | Urgency: WHEN_FREE
```

### Decision Log (`logs/decisions.md`)
Append-only log with reasoning. Prevents contradictions.

### Opportunity Inbox (`logs/inbox.md`)
Capture before things get lost. Score, then act / bookmark / skip.

### autoDream Reports (`logs/dream-YYYY-MM-DD.md`)
Each night's consolidation summary. State changes, stale flags, tomorrow's #1 action.

### Pre-drafted Standups (`state/morning-brief-YYYY-MM-DD.md`)
Tomorrow's standup, written overnight by autoDream. Open the file, you're already oriented.

---

## Project Structure

```
sora-agent-os/
├── CLAUDE.md                          # Sora's brain (auto-loaded)
├── .claude/
│   ├── settings.json                  # Agent teams + permissions
│   ├── agents/
│   │   ├── jarvis.md   thor.md   rudy.md   clara.md   zoey.md
│   │   └── lena.md   scout.md   marco.md   nell.md   mika.md
│   └── commands/
│       └── dream.md                   # KAIROS 4-phase nightly consolidation
├── state/
│   ├── sora-state.md                  # System status + north star tracker
│   ├── shared.md                      # Cross-agent signal bus
│   ├── jarvis-state.md   thor-state.md   rudy-state.md
│   ├── clara-state.md    zoey-state.md
│   └── morning-brief-YYYY-MM-DD.md    # Pre-drafted by autoDream
├── logs/
│   ├── decisions.md                   # Append-only decision log
│   ├── inbox.md                       # Opportunity capture
│   ├── dream-YYYY-MM-DD.md            # Daily consolidation reports
│   └── autodream/                     # Raw cron stdout/stderr
├── scripts/
│   ├── README.md                      # Cron setup for Win/Mac/Linux
│   ├── autodream.ps1                  # Nightly entry point (Windows)
│   └── install-autodream.ps1          # One-time admin installer
├── LICENSE
└── .gitignore
```

---

## Design Decisions

**Why markdown files instead of a database?**
Claude Code reads files natively. No setup, no migration, no external dependencies. You can read and edit state yourself. Version control gives you history for free.

**Why a routing table instead of letting Claude figure it out?**
Explicit routing is deterministic. "Business question = Thor" is a rule, not a vibe. Prevents context contamination, keeps each agent focused.

**Why an escalation matrix?**
Without it, every decision either blocks on you (slow) or gets made without you (risky). The matrix draws a clear line.

**Why state files per agent instead of one big file?**
Isolation. Jarvis doesn't need Thor's supplier data. Each agent gets a small, focused context.

**Why autoDream?**
State files go stale when humans forget to update them. autoDream closes the loop. The system maintains itself.

**Why the OUTCOMES pattern?**
Agents loop forever without explicit success criteria. Bounded iteration with clear escalation prevents the most common failure mode.

**Why not a framework?**
Frameworks add abstraction. This is ~20 markdown files and a couple of PowerShell scripts. Read every file in 30 minutes and understand the entire system. Nothing is hidden.

---

## FAQ

**Does this cost money?**
You need a Claude Code subscription or API access. The agents are free — they're markdown files.

**Can I use this with other AI models?**
The architecture is Claude Code-specific (uses `.claude/agents/`, `.claude/commands/`, and `CLAUDE.md` auto-loading). The concepts — routing, state management, escalation, autoDream — transfer to any agent system that supports headless invocation.

**How many agents can I run?**
Claude Code supports 3-5 teammates in parallel via Agent Teams. Sub-agents (sequential) have no practical limit. Start with the 5 domain agents and add more as needed.

**Is autoDream required?**
No, but it's the highest-leverage feature. Without it, state files drift. With it, the system updates itself overnight.

**What if I don't have Windows?**
The cron pattern is identical on macOS/Linux. See `scripts/README.md` for the equivalent shell wrapper + crontab entry.

**Will my state files get too big?**
Keep state files focused on current status, not history. autoDream archives old decisions automatically when `logs/decisions.md` exceeds 500 lines.

**Can I share this with my team?**
Yes. Each person runs their own instance with their own state files. Agent definitions are the same — the state is personal.

**What happens if autoDream fails?**
Logs go to `logs/autodream/autodream-YYYY-MM-DD.log`. Common cause: `claude` not in PATH for the scheduled task user. Fix: provide full path in `autodream.ps1`.

---

## Built With

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) — Claude's agentic coding tool. The runtime.
- [Claude Opus 4.7](https://www.anthropic.com/news/claude-opus-4-7) — Strategic work via `/model opus-plan`.
- [Claude Sonnet](https://www.anthropic.com/news/claude-sonnet-4-6) — Execution layer in the Advisor Strategy pattern.
- Markdown — The only "database" you need.
- Windows Task Scheduler / cron — Headless nightly orchestration.

---

## License

MIT License. See [LICENSE](LICENSE).

---

*Built by [Priyanshu Pandey](https://github.com/codeVader25) — because one AI assistant isn't enough, and stale state files are the silent killer of personal productivity systems.*
