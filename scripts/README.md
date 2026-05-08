# SORA Scripts — autoDream Cron Setup

These scripts implement the **KAIROS autoDream pattern** — a nightly consolidation cycle that reads the last 24h of activity, updates state files, prunes stale signals, and drafts tomorrow's standup.

## What is autoDream?

It's a Windows Task Scheduler job that runs `claude -p "/dream"` headless every night at 3am. The `/dream` slash command (defined in `.claude/commands/dream.md`) executes a 4-phase consolidation pattern:

1. **ORIENT** — read current state files, signals, decisions
2. **GATHER** — assess deltas in the last 24h
3. **CONSOLIDATE** — update state, draft tomorrow's standup
4. **PRUNE** — archive resolved signals, flag stale tracks

This pattern matches Anthropic's unshipped KAIROS architecture leaked in the March 31, 2026 npm source map disclosure.

## Setup (Windows)

1. Edit `autodream.ps1` and set `$ProjectRoot` to your SORA project path:
   ```powershell
   $ProjectRoot = "C:\path\to\your\sora-project"
   ```

2. Open PowerShell as **Administrator** and run:
   ```powershell
   cd <your-project>\scripts
   powershell -ExecutionPolicy Bypass -File .\install-autodream.ps1
   ```

3. Test it manually:
   ```powershell
   Start-ScheduledTask -TaskName 'SORA-autoDream'
   # Wait ~1-2 min, then check:
   ls .\logs\dream-*.md
   ```

4. Tomorrow morning, your standup is pre-drafted at `state/morning-brief-YYYY-MM-DD.md`.

## Setup (macOS / Linux)

The pattern is identical — only the cron mechanism differs. Equivalent setup:

```bash
# Create wrapper script (replace path):
cat > ~/sora-autodream.sh <<'EOF'
#!/bin/bash
cd /path/to/your/sora-project
unset CLAUDECODE
DATE=$(date +%Y-%m-%d)
mkdir -p logs/autodream
claude -p "/dream" --allowedTools "Read,Write,Edit,Glob,Grep" \
    > "logs/autodream/autodream-$DATE.log" 2>&1
EOF
chmod +x ~/sora-autodream.sh

# Add to crontab (3am daily):
(crontab -l 2>/dev/null; echo "0 3 * * * ~/sora-autodream.sh") | crontab -
```

## Removing

Windows:
```powershell
Unregister-ScheduledTask -TaskName 'SORA-autoDream' -Confirm:$false
```

macOS/Linux:
```bash
crontab -e   # remove the autodream line
```

## Why this matters

Without autoDream, state files go stale. Manual updates are forgettable. The whole point of state-as-ground-truth fails when state drifts from reality.

With autoDream, the system updates itself overnight. You wake up to a system that already reviewed yesterday, flagged drift, and drafted today's standup. State stays fresh without conscious effort.
