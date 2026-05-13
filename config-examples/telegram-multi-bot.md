# Telegram Multi-Bot Setup

## Configuration for Multiple Hermes Bots in Telegram

### Bot 1: Primary (Full Response)
```yaml
gateway:
  telegram:
    enabled: true
    require_mention: false  # Responds to ALL messages
    token_env: TELEGRAM_BOT_TOKEN_1
    home_channel: CHAT_ID
```

### Bot 2: Secondary (@mention only)
```yaml
gateway:
  telegram:
    enabled: true
    require_mention: true   # Only responds when @mentioned
    token_env: TELEGRAM_BOT_TOKEN_2
```

### Bot 3: DM-only
```yaml
gateway:
  telegram:
    enabled: true
    require_mention: true   # @mention in groups
    token_env: TELEGRAM_BOT_TOKEN_3
```

## Benefits of Multi-Bot Setup

1. **Workload distribution** — different bots for different tasks
2. **Cost optimization** — cheaper models for simple tasks
3. **Redundancy** — if one bot fails, others continue working
4. **Isolation** — mining ops separate from chat ops
