-- 9Router Provider & Combo Setup (SQLite)
-- Add these custom providers and combos to 9Router database

-- 1. Add NVIDIA NIM provider (free tier)
INSERT OR IGNORE INTO providerConnections 
(id, provider, authType, name, priority, isActive, data, createdAt, updatedAt)
VALUES (
  'nvidia-conn-001',
  'nvidia',
  'apiKey',
  'NVIDIA NIM (Free Tier)',
  1, 1,
  json_object(
    'apiKey', 'nvapi-YOUR_KEY_HERE',
    'baseURL', 'https://integrate.api.nvidia.com/v1',
    'testStatus', 'active'
  ),
  datetime('now'),
  datetime('now')
);

-- 2. Add custom OpenAI-compatible provider (B.AI)
INSERT OR IGNORE INTO providerConnections
(id, provider, authType, name, priority, isActive, data, createdAt, updatedAt)
VALUES (
  'bai-conn-001',
  'openai-compatible-chat-bai',
  'apiKey',
  'B.AI',
  1, 1,
  json_object(
    'apiKey', 'sk-bai-key',
    'baseURL', 'https://api.b.ai/v1',
    'testStatus', 'unknown',
    'providerSpecificData', json_object(
      'prefix', 'bai',
      'apiType', 'chat',
      'baseUrl', 'https://api.b.ai/v1',
      'nodeName', 'B.AI'
    )
  ),
  datetime('now'),
  datetime('now')
);

-- 3. Add providerNodes entry (REQUIRED for custom providers)
INSERT OR IGNORE INTO providerNodes
(id, type, name, data, createdAt, updatedAt)
SELECT 
  provider, 'openai-compatible', name,
  json_object('prefix', 'bai', 'apiType', 'chat', 'baseUrl', 'https://api.b.ai/v1'),
  datetime('now'), datetime('now')
FROM providerConnections WHERE provider LIKE 'openai-compatible-chat%';

-- 4. Create the all_free_models combo
INSERT OR IGNORE INTO combos (id, name, models, createdAt, updatedAt)
VALUES (
  'combo-all-free',
  'all_free_models',
  json_array(
    'bai/gpt-5.4-mini',
    'groq/llama-3.3-70b-versatile',
    'bai/kimi-k2.5',
    'cerebras/llama3.1-8b',
    'gemini/gemini-2.0-flash-lite',
    'nvidia/minimaxai/minimax-m2.7',
    'june/june-gpt',
    'ds/deepseek-v4-flash',
    'openrouter/google/gemma-4-31b-it:free'
  ),
  datetime('now'),
  datetime('now')
);
