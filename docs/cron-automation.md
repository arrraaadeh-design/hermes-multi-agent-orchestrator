# ⏰ Cron Job Automation

This project uses Hermes Agent's built-in cron scheduler for all automation.

## Active Production Cron Jobs

### 1. Watchdog (Every 5 Minutes)
```bash
# Checks all 3 gateway instances are alive
# Auto-restarts any failed instance
# Notifies user if manual intervention needed
hermes cron create "every 5m" \
  --name "gateway-watchdog" \
  --prompt "Check Hermes gateway health on all 3 VPS nodes. If any is down, auto-restart it."
```

### 2. Auto-Update (Daily 3:00 AM)
```bash
# Silent update of all Hermes Agent instances
# Checks 9Router health post-update
# Restarts gateway if update modified config
hermes cron create "0 3 * * *" \
  --name "auto-update" \
  --prompt "Update all Hermes Agent instances silently. After update, verify 9Router is still running and gateway is responsive."
```

### 3. VPS Maintenance (Weekly)
```bash
# Disk cleanup
# Log rotation
# Package cache cleanup
hermes cron create "0 4 * * 0" \
  --name "vps-maintenance" \
  --prompt "Run disk cleanup on all VPS: apt autoremove, pip cache purge, npm cache clean, journalctl vacuum, remove old screenshots."
```

### 4. Model Health (Daily)
```bash
# Tests each provider in 9Router combo
# Reports which models are working/failing
hermes cron create "0 6 * * *" \
  --name "model-health-check" \
  --prompt "Test all 9 models in all_free_models combo via 9Router API. Report which models are active vs failing."
```

## Cron Architecture

```
┌─────────────────────────────┐
│   Hermes Cron Scheduler     │
│   (runs inside gateway)     │
├─────────────────────────────┤
│                             │
│  Every 5 min  ─── Watchdog  │
│  Daily 3 AM   ─── Auto-Upd │
│  Weekly Sun   ─── Cleanup   │
│  Daily 6 AM   ─── Model Chk│
│                             │
│  Each job has:              │
│  • Isolated session         │
│  • Skill preloading         │
│  • Automatic delivery       │
│  • 3-minute timeout         │
└─────────────────────────────┘
```
