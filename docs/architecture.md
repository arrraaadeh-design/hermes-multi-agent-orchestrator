# 📐 Architecture Overview

## System Design

The Hermes Multi-Agent Orchestrator uses a **hub-and-spoke** architecture with intelligent routing:

### Data Flow

```
User Message (Telegram)
       │
       ▼
┌─────────────────────────────────────┐
│         Telegram Bot API             │
└────────────┬────────────────────────┘
             │
    ┌────────┴────────┐
    │                 │
    ▼                 ▼
┌──────────┐   ┌──────────────┐
│ Hermes   │   │ Hermes       │
│ (AWS)    │   │ (Oracle VM)  │
│ Primary  │   │ Secondary    │
└────┬─────┘   └──────┬───────┘
     │                │
     └───────┬────────┘
             │
             ▼
    ┌────────────────┐
    │  9Router        │
    │  localhost:20128│
    └────┬───────────┘
         │
    ┌────┴────────────────┐
    │    Auto-Fallback    │
    │     Chain           │
    │   1. B.AI GPT       │
    │   2. Groq Llama     │
    │   3. B.AI Kimi      │
    │   4. Cerebras       │
    │   5. Gemini         │
    │   6. NVIDIA         │
    │   7. June AI        │
    │   8. DeepSeek       │
    │   9. OpenRouter     │
    └────────────────────┘
```

### Multi-Cloud Distribution

```
┌──────────────────────────────────────────────────┐
│                 Internet                          │
├──────────────────────────────────────────────────┤
│                                                    │
│  ┌─────────────┐  ┌─────────────┐  ┌───────────┐ │
│  │   AWS EC2   │  │  Oracle VM  │  │ VPS       │ │
│  │  ap-southeast │  │  ap-batam-1 │  │ (mining) │ │
│  ├─────────────┤  ├─────────────┤  ├───────────┤ │
│  │ Hermes Bot  │  │ xawleybot   │  │ DuckBot   │ │
│  │ 9Router     │  │ 9Router     │  │ 9Router   │ │
│  │ PM2 mgmt   │  │ systemd     │  │ PM2 mgmt  │ │
│  └─────────────┘  └─────────────┘  └───────────┘ │
│                                                    │
└──────────────────────────────────────────────────┘
```

### SSH Key Sharing (Security Architecture)

- **Oracle VM** has SSH key to access **Mining VPS** (cross-VPS management)
- Each node has **key-based auth only** (no password login)
- Agents can self-manage across VPS boundaries when needed
