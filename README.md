# setup-frontend-qa

A Claude Code skill that installs closed-loop frontend QA for any project with a single command.

After setup, Claude will **automatically test your frontend changes in a real browser**, analyze screenshots with AI vision, and auto-fix issues before you even look at it.

## The Problem

Every time AI modifies frontend code, you have to manually open the browser, check if it looks right, report issues, wait for fixes, and repeat. This wastes your time.

## The Solution

```
/setup-frontend-qa
```

One command. After that:

1. AI modifies a `.tsx` file → **PostToolUse hook auto-triggers**
2. Dev server starts automatically
3. Playwright opens a real browser
4. Screenshots are captured
5. AI vision analyzes the result
6. If issues found → **auto-fix and re-test** (up to 5 iterations)
7. Only when everything passes → **you get notified**

You only see the final result. No more manual checking.

## Install

```powershell
# Windows
git clone https://github.com/esmatcm/setup-frontend-qa.git
cd setup-frontend-qa
.\install.ps1
```

```bash
# macOS / Linux
git clone https://github.com/esmatcm/setup-frontend-qa.git
cd setup-frontend-qa
chmod +x install.sh && ./install.sh
```

## Usage

Open Claude Code in **any frontend project** and type:

```
/setup-frontend-qa
```

Everything is automatic. After setup, these commands are available:

| Command | What it does |
|---------|-------------|
| `/frontend-dev` | Full closed-loop: implement → test → AI validate → auto-fix → re-test |
| `/frontend-dev - <task>` | Implement a specific task with auto-verification |
| `/test-frontend` | Quick visual validation of current state |

## What Gets Installed

```
~/.claude/
├── plugins/
│   └── frontend-dev/          # 8 AI sub-agents for visual testing
│       ├── agents/            # Coordinator, tester, validator, UX, SEO...
│       ├── commands/          # /frontend-dev and /test-frontend
│       └── hooks/             # Auto-trigger on file changes
└── skills/
    └── playwright-skill/      # Browser automation (model-invoked)

your-project/
├── .mcp.json                  # Playwright MCP server config
├── .claude/settings.json      # PostToolUse hook
└── CLAUDE.md                  # QA workflow instructions
```

## 8 AI Sub-Agents

| Agent | Role |
|-------|------|
| closed-loop-coordinator | Orchestrates implement → test → fix cycle |
| dev-server-manager | Auto-detects framework, starts dev server |
| frontend-tester | Playwright browser automation, screenshots |
| frontend-validator | AI vision analysis, pass/fail decisions |
| ux-design-specialist | UX/usability review |
| seo-specialist | SEO audit |
| auth-tester | Authentication flow testing |
| project-config-manager | Framework detection and config |

## Supported Frameworks

React, Vue, Svelte, Next.js, Nuxt, Angular, Vite, and any framework with a dev server.

## Prerequisites

- Node.js 18+
- Python 3.10+
- Claude Code

## Credits

- [claude-code-frontend-dev](https://github.com/hemangjoshi37a/claude-code-frontend-dev) by hemangjoshi37a
- [playwright-skill](https://github.com/lackeyjb/playwright-skill) by lackeyjb
- [Playwright](https://playwright.dev/)
