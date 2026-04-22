# SORA -- Multi-Agent Operating System for Claude Code

**Your AI chief of staff. One orchestrator. Five domain agents. State that persists.**

SORA is a multi-agent operating system that runs entirely inside [Claude Code](https://docs.anthropic.com/en/docs/claude-code). It gives you a team of specialized AI agents -- each owning a different domain of your life and work -- coordinated by a single orchestrator that routes tasks, manages state, and keeps everything moving toward your north star goal.

No framework. No dependencies. Just markdown files, Claude Code's native agent system, and a clear architecture.

```
                    YOU (CEO)
                      |
                   SORA (Chief of Staff)
                      |
     +----------+-----+-----+----------+----------+
  JARVIS      THOR   RUDY   CLARA      ZOEY
  AI/Build  Business Career Exec Asst  Growth
     |          |      |       |
   Lena      Marco   Nell    Mika
   Scout
```

---

## What It Does

Most people use Claude as a single assistant. SORA turns it into an organization.

**Routing.** You talk to Sora. Sora figures out which agent should handle the work and spawns them with full context. Say "find me a job at Stripe" and Rudy activates. Say "build me a landing page" and Jarvis spins up. Say "what's my schedule this week" and Clara takes over.

**Persistent state.** Every agent reads and writes to markdown state files. When you start a new session tomorrow, each agent picks up exactly where it left off. No re-explaining. No lost context.

**Cross-agent coordination.** A shared signal bus (`state/shared.md`) lets agents communicate asynchronously. Rudy lands an interview? He signals Jarvis to prep a portfolio project and Clara to block calendar time. All through state files.

**Escalation matrix.** Not everything needs your input. Reversible decisions within a single domain? The agent handles it. Costs money, crosses domains, or contradicts a previous decision? It escalates to you. The rules are explicit.

**Session protocols.** Every agent follows the same rhythm: load state, identify the top blocker, do the work, update state, log decisions. Nothing falls through the cracks.

---

## How It Works

The entire system runs on three primitives that Claude Code provides natively:

### 1. CLAUDE.md (Auto-loaded Brain)
Claude Code automatically loads `CLAUDE.md` at the root of your project every session. This file IS Sora -- it contains the routing table, escalation matrix, standup protocol, and session management rules. You never need to manually load context.

### 2. Sub-Agents (`.claude/agents/`)
Claude Code lets you define agents as markdown files with frontmatter. Each agent gets a fresh context window, its own tools, and a clear role. Sora spawns them as needed. Domain agents can spawn their own mini-agents for focused sub-tasks.

### 3. State Files (`state/`)
Plain markdown files that persist between sessions. Each agent has its own state file plus a shared signal bus. This is how the system remembers. No database. No external service. Just files in your repo.

---

## Getting Started

### Prerequisites
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed and authenticated
- A project directory where you want to run SORA

### Setup (5 minutes)

1. **Clone this repo into your project root:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/sora-agent-os.git my-sora
   cd my-sora
   ```

2. **Edit `CLAUDE.md`** -- Replace `YOUR_NAME` with your name and set your north star goal. This is the only file you must customize before starting.

3. **Enable Agent Teams** (optional but recommended):
   The `.claude/settings.json` file enables experimental agent teams for parallel execution. This is already configured.

4. **Start Claude Code in the project directory:**
   ```bash
   claude
   ```

5. **Talk to Sora.** It will auto-load `CLAUDE.md`, check state files, and ask what you want to work on.

### First Session

Say "run standup" to see the system status. Then tell Sora what you want to work on. It will route to the right agent automatically.

---

## Agent Routing

When you talk to Sora, it routes based on what you need:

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
| **Jarvis** | AI & Build | Code, deploy, tools, opportunities, projects | Lena (code review), Scout (ecosystem scanner) |
| **Thor** | Business | Products, sourcing, margins, brands, suppliers | Marco (market research) |
| **Rudy** | Career | Job search, applications, interviews, pipeline | Nell (company research) |
| **Clara** | Executive Assistant | Calendar, reminders, travel, subscriptions, life admin | Mika (travel planning) |
| **Zoey** | Growth & Brand | Content, audience, platforms, launch marketing | -- |

### Mini-Agents (5)
Spawned by domain agents for focused sub-tasks. They get minimal context, do one thing well, and report back.

| Mini-Agent | Spawned By | Purpose |
|------------|-----------|---------|
| **Lena** | Jarvis | Code review -- bugs, security, best practices |
| **Scout** | Jarvis | Scan AI ecosystem for opportunities and tools |
| **Marco** | Thor | Market research -- demand, pricing, competition, sourcing |
| **Nell** | Rudy | Company deep-dive -- culture, growth, roles, interview intel |
| **Mika** | Clara | Travel logistics -- flights, hotels, itineraries, costs |

---

## Escalation Matrix

Not everything needs your attention. The system has clear rules for who decides what:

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
Each agent maintains its own state file with:
- Current projects and their status
- Blockers and pending decisions
- Tracking data specific to their domain
- Next actions for the following session

### Shared Signal Bus (`state/shared.md`)
Cross-agent communication happens through signals:
```
[RUDY -> JARVIS] Interview at Stripe next Thursday -- prep portfolio project | Urgency: THIS_WEEK
[JARVIS -> ZOEY] Shipped v2 of the landing page -- create launch content | Urgency: NOW
[CLARA -> ALL] API credits at 80% usage -- monitor | Urgency: WHEN_FREE
```

### Decision Log (`logs/decisions.md`)
Append-only log of every decision with reasoning. Prevents contradictions and provides institutional memory.

### Opportunity Inbox (`logs/inbox.md`)
Capture ideas, opportunities, and signals before they get lost. Score them, then act, bookmark, or skip.

---

## Customization

### Adding a New Agent

1. Create the agent definition in `.claude/agents/your-agent.md`:
   ```markdown
   ---
   name: your-agent
   description: What this agent does and when to spawn it.
   tools: Read, Write, Edit, Bash, Glob, Grep, WebSearch, WebFetch
   model: inherit
   permissionMode: default
   maxTurns: 80
   ---

   # YOUR-AGENT -- Role Title

   You are [name], [YOUR_NAME]'s [role]. You report to Sora.
   [Clear description of what this agent does.]

   ## FIRST THING EVERY SESSION
   1. Read `state/your-agent-state.md`
   2. Read `state/shared.md`
   3. State the single most urgent action
   ...
   ```

2. Create the state file `state/your-agent-state.md` with relevant tracking sections.

3. Add the routing rule to `CLAUDE.md`:
   ```
   | Your domain signals | **your-agent** |
   ```

4. Add to the agent hierarchy in `CLAUDE.md`.

### Modifying Routing Rules

Edit the routing table in `CLAUDE.md`. The table maps signal patterns to agents. Sora reads this every session and routes accordingly.

### Changing the Escalation Matrix

Edit the escalation matrix in `CLAUDE.md`. Add or remove rules based on your trust level with each agent. Start strict, loosen as you build confidence.

### Adding Mini-Agents

Define them in `.claude/agents/` with simpler configs (fewer tools, lower `maxTurns`, cheaper model). Add them to the parent agent's `tools` field:
```
tools: Read, Write, ..., Agent(your-mini-agent)
```

---

## Design Decisions

**Why markdown files instead of a database?**
Because Claude Code reads files natively. No setup, no migration, no external dependencies. You can read and edit state files yourself. Version control gives you history for free.

**Why a routing table instead of letting Claude figure it out?**
Explicit routing is deterministic. "Business question = Thor" is a rule, not a vibe. It prevents context contamination between domains and keeps each agent focused.

**Why an escalation matrix?**
Without it, every decision either blocks on you (slow) or gets made without you (risky). The matrix draws a clear line: what the agent handles, what you approve.

**Why state files per agent instead of one big file?**
Isolation. Jarvis doesn't need to load Thor's supplier data. Each agent gets a small, focused context. This matters when context windows have limits.

**Why mini-agents?**
Domain agents carry heavy system prompts and context. A code review or market research query doesn't need all that. Mini-agents are cheap, focused, and disposable.

**Why not a framework?**
Frameworks add abstraction. This is 15 markdown files. You can read every file in 20 minutes and understand the entire system. Nothing is hidden.

---

## Project Structure

```
sora-agent-os/
|-- CLAUDE.md                    # Sora's brain (auto-loaded by Claude Code)
|-- .claude/
|   |-- settings.json            # Agent teams + permissions config
|   |-- agents/
|       |-- jarvis.md            # AI/Build agent
|       |-- thor.md              # Business agent
|       |-- rudy.md              # Career agent
|       |-- clara.md             # Executive assistant agent
|       |-- zoey.md              # Growth/Brand agent
|       |-- lena.md              # Code review mini-agent
|       |-- scout.md             # AI scanner mini-agent
|       |-- marco.md             # Market research mini-agent
|       |-- nell.md              # Company research mini-agent
|       |-- mika.md              # Travel planning mini-agent
|-- state/
|   |-- sora-state.md            # System-wide status and goal tracking
|   |-- shared.md                # Cross-agent signal bus
|   |-- jarvis-state.md          # Jarvis project tracking
|   |-- thor-state.md            # Thor venture tracking
|   |-- rudy-state.md            # Rudy application pipeline
|   |-- clara-state.md           # Clara task and calendar tracking
|   |-- zoey-state.md            # Zoey content and channel tracking
|-- logs/
|   |-- decisions.md             # Decision log (append-only)
|   |-- inbox.md                 # Opportunity capture
|-- LICENSE
|-- .gitignore
```

---

## Built With

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) -- Claude's agentic coding tool. The runtime for the entire system.
- [Claude](https://anthropic.com/claude) -- The model powering every agent.
- Markdown -- The only "database" you need.

---

## FAQ

**Does this cost money?**
You need a Claude Code subscription or API access. The agents themselves are free -- they're just markdown files.

**Can I use this with other AI models?**
The architecture is Claude Code-specific (it uses `.claude/agents/` and `CLAUDE.md` auto-loading). The concepts -- routing, state management, escalation -- transfer to any agent system.

**How many agents can I run?**
Claude Code supports 3-5 teammates in parallel via Agent Teams. Sub-agents (sequential) have no practical limit. Start with the 5 domain agents and add more as needed.

**Will my state files get too big?**
Keep state files focused on current status, not history. Archive completed items. The decision log grows over time -- that's fine, it's append-only reference.

**Can I share this with my team?**
Yes. Each person runs their own instance with their own state files. The agent definitions are the same -- the state is personal.

---

## License

MIT License. See [LICENSE](LICENSE) for details.

---

*Built by [Priyanshu Pandey](https://github.com/codeVader25) -- because one AI assistant isn't enough.*
