# Shared Signal Bus
*Cross-agent communication. Agents write signals here. Each agent checks this file at session start.*

## Active Signals
<!-- No active signals yet. Format for adding signals: -->
<!-- [FROM -> TO] Description of what's needed | Urgency: NOW/THIS_WEEK/WHEN_FREE -->

## Resolved Signals
<!-- Move signals here once handled. Keep for reference. -->
<!-- [FROM -> TO] Description | Resolved: YYYY-MM-DD | Outcome: what happened -->

## Format Guide
```
[RUDY -> JARVIS] Interview at Company X next Thursday -- prep portfolio project | Urgency: THIS_WEEK
[JARVIS -> ZOEY] Shipped v2 of landing page -- create launch content | Urgency: NOW
[CLARA -> ALL] API credits at 80% usage -- monitor spending | Urgency: WHEN_FREE
[THOR -> JARVIS] Need product landing page for new brand | Urgency: THIS_WEEK
```

**Urgency levels:**
- **NOW** -- Handle this session if possible
- **THIS_WEEK** -- Handle before the week ends
- **WHEN_FREE** -- No rush, pick up when convenient
