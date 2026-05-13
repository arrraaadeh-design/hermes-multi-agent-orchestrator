# 🧠 Intelligent Model Routing with 9Router

## How Model Fallback Works

9Router provides intelligent routing through a list of models (a "combo"). When a request comes in:

```
1. Try model #1 → if SUCCESS → return response
2. If FAIL (4xx/5xx) → lock model for 30s → try model #2
3. Continue until a model succeeds or all fail
```

## Combo Strategy: Cost-First

Our combo `all_free_models` is ordered by cost:

| Pos | Model | Provider | Cost | Why This Position |
|-----|-------|----------|------|-------------------|
| 1 | GPT-5.4-mini | B.AI | Free | Fast, reliable |
| 2 | Llama-3.3-70B | Groq | Free | High quality |
| 3 | Kimi-K2.5 | B.AI | Free | Smart fallback |
| 4 | Llama-3.1-8B | Cerebras | Free | Fastest response |
| 5 | Gemini-Flash-Lite | Google | Free | Quota-limited |
| 6 | Minimax-M2.7 | NVIDIA | Free | Very reliable |
| 7 | June-GPT | June AI | Free | Cloudflare-gated |
| 8 | DeepSeek V4 Flash | DeepSeek | Paid | Last resort |
| 9 | Gemma-4-31B | OpenRouter | Free | Rate-limited |

## Model Locking

When a model returns an error (4xx/5xx), 9Router "locks" it for a period:
- **429 (Rate Limit)** → locked for ~30s+
- **400 (Bad Request)** → locked for ~30s
- **402/403 (Payment/Auth)** → locked for longer period
- Backoff level increments with repeated failures

## Provider Status Matrix

| Provider | Current Status | Last Error | Action Needed |
|----------|---------------|------------|---------------|
| B.AI | ⚠️ Low balance | 400 (insufficient funds) | Top up API credits |
| Groq | ✅ Active | None | — |
| Cerebras | ✅ Active | None | — |
| Gemini | ⚠️ Quota | 429 (rate limit) | Upgrade quota |
| NVIDIA | ✅ Active | None | — |
| June AI | ❌ Blocked | 403 (Cloudflare) | Use from home IP |
| DeepSeek | ✅ Active | None | — |
| OpenRouter | ⚠️ Rate limit | 429 | Wait for reset |
| HuggingFace | ⚪ Untested | None | Test connectivity |
