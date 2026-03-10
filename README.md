# OpenClaw Local Chatbot 🦞

Personal AI assistant running locally with Ollama + Telegram integration.

## Features

- 🤖 **Local AI** — Ollama `llama3.1:8b` running on your machine
- 📱 **Telegram** — Chat with your bot on Telegram
- 📰 **Daily Briefing** — Gold prices, BTC, Vietnam/world news, React/Next/TanStack updates
- 💬 **Free Chat** — Talk about anything

## Quick Start

### Prerequisites

- [Node.js](https://nodejs.org/) >= 22
- [Ollama](https://ollama.com/download) installed

### Setup

```powershell
# 1. Run the setup script (installs model, copies skills)
powershell -ExecutionPolicy Bypass -File "d:\Develop\openclaw\setup.ps1"

# 2. Run OpenClaw onboarding
openclaw onboard --install-daemon

# 3. Start the gateway
openclaw gateway
```

### Telegram Setup

1. Message `@BotFather` on Telegram → `/newbot`
2. Copy the bot token
3. Configure via `openclaw config edit` or add to `~/.openclaw/openclaw.json`:
   ```json
   {
     "channels": {
       "telegram": {
         "enabled": true,
         "botToken": "YOUR_TOKEN_HERE",
         "dmPolicy": "pairing"
       }
     }
   }
   ```
4. DM your bot → run `openclaw pairing approve telegram <CODE>`

### Security / Secrets

- Copy `.env.example` to `.env` and fill in real values (e.g. `OPENCLAW_TELEGRAM_BOT_TOKEN` from BotFather).
- Do not commit `.env`; it is ignored by git.
- Use values from `.env` when editing OpenClaw config via `openclaw config edit` or `~/.openclaw/openclaw.json`.

### Daily News Automation

Set up Windows Task Scheduler:
- Program: `powershell.exe`
- Arguments: `-ExecutionPolicy Bypass -File "d:\Develop\openclaw\daily-news.ps1"`
- Trigger: Daily at your preferred time (e.g., 7:00 AM)

## Project Structure

```
d:\Develop\openclaw\
├── README.md                          # This file
├── .env.example                       # Env variable template (copy to .env)
├── .gitignore
├── setup.ps1                          # One-time setup script
├── daily-news.ps1                     # Daily automation script
├── openclaw.config.template.json      # Config reference
├── .agents/workflows/
│   └── language-rules.md              # Language rules
└── skills/
    ├── daily-news-vn/
    │   └── SKILL.md                   # Daily news briefing skill
    └── personality/
        └── SKILL.md                   # Bot personality config
```

## Useful Commands

```powershell
openclaw gateway status      # Check gateway status
openclaw doctor              # Diagnose issues
openclaw logs --follow       # Watch logs in real-time
openclaw channels status     # Check Telegram connection
openclaw models list         # List configured models
```
"# OpenClaw-Test" 
