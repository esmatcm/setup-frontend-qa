---
name: setup-frontend-qa
description: One-command install for closed-loop frontend QA — Playwright browser testing + AI visual validation + auto-fix iteration. Works on any frontend project.
trigger: /setup-frontend-qa
---

# /setup-frontend-qa

Install and configure automated frontend QA for the current project. After setup, Claude will automatically test frontend changes in a real browser, analyze screenshots with AI vision, and auto-fix issues — all before bothering the human.

## Usage

```
/setup-frontend-qa              # full setup on current directory
/setup-frontend-qa --check      # check if already installed, report status
```

## What You Must Do When Invoked

Follow these steps in order. Do not skip steps. Do not ask the user for confirmation between steps — just do everything.

### Step 1 — Check prerequisites

Verify Node.js and Python are available:

```bash
node --version && npm --version && python --version
```

If any are missing, tell the user what to install and stop.

### Step 2 — Install Playwright globally (skip if exists)

```bash
npm list -g playwright 2>/dev/null || npm install -g playwright
npx playwright install chromium
```

### Step 3 — Clone frontend-dev plugin (skip if exists)

Check if `~/.claude/plugins/frontend-dev` exists. If not:

```bash
git clone https://github.com/hemangjoshi37a/claude-code-frontend-dev.git ~/.claude/plugins/frontend-dev
```

**CRITICAL Windows fix**: After cloning, fix the emoji encoding issue in the auto_visual_test.py hook. The file at `~/.claude/plugins/frontend-dev/hooks/auto_visual_test.py` uses emoji characters that crash on Windows cp950/cp936 encodings. Apply this fix:

1. Change shebang from `#!/usr/bin/env python3` to `#!/usr/bin/env python`
2. In the `main()` function, before the first `print()` call inside the `if frontend_files:` block, add:
   ```python
   import io
   sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
   ```
3. Replace all emoji characters in print statements with plain text equivalents:
   - `🎨 FRONTEND FILE MODIFIED` → `[VISUAL TEST] FRONTEND FILE MODIFIED`
   - `🚀 Automatically launching` → `Automatically launching`

### Step 4 — Install playwright-skill (skip if exists)

Check if `~/.claude/skills/playwright-skill` exists. If not:

```bash
git clone https://github.com/lackeyjb/playwright-skill.git /tmp/playwright-skill-temp
mkdir -p ~/.claude/skills/playwright-skill
cp -r /tmp/playwright-skill-temp/skills/playwright-skill/* ~/.claude/skills/playwright-skill/
rm -rf /tmp/playwright-skill-temp
cd ~/.claude/skills/playwright-skill && npm install
```

### Step 5 — Configure Playwright MCP server

Create or merge `.mcp.json` in the current project directory:

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["-y", "@executeautomation/playwright-mcp-server"],
      "env": {
        "PLAYWRIGHT_HEADLESS": "false"
      }
    }
  }
}
```

If `.mcp.json` already exists, merge the playwright entry into the existing `mcpServers` object. Do not overwrite other MCP servers.

### Step 6 — Configure hooks in .claude/settings.json

Read the existing `.claude/settings.json` in the project directory. Add or merge these hooks:

**PostToolUse hook** — triggers visual testing when frontend files are edited:

```json
{
  "matcher": "Edit|Write",
  "hooks": [
    {
      "type": "command",
      "command": "python \"$HOME/.claude/plugins/frontend-dev/hooks/auto_visual_test.py\"",
      "description": "Auto-trigger visual testing when frontend files are modified"
    }
  ]
}
```

Merge this into the existing hooks. Do NOT remove any existing hooks (e.g., graphify PreToolUse hooks).

### Step 7 — Update CLAUDE.md

Add this section to CLAUDE.md (create if not exists). Do NOT overwrite existing content:

```markdown
## Frontend QA (closed-loop)

This project has automated visual testing via claude-code-frontend-dev plugin.

Workflow:
- After modifying frontend files (.tsx/.jsx/.vue/.css), the PostToolUse hook auto-triggers visual testing
- Use `/frontend-dev` for full closed-loop: implement → test → AI validates screenshot → auto-fix → re-test (up to 5 iterations)
- Use `/test-frontend` for quick validation of current state
- Playwright MCP is configured in .mcp.json with headed browser (PLAYWRIGHT_HEADLESS=false)
```

### Step 8 — Verify everything

Run a quick check:

1. Confirm `~/.claude/plugins/frontend-dev/` exists with agents/ and commands/
2. Confirm `~/.claude/skills/playwright-skill/` exists with SKILL.md and run.js
3. Confirm `.mcp.json` has the playwright entry
4. Confirm `.claude/settings.json` has the PostToolUse hook
5. Test the hook doesn't crash: `echo '{"tool_name":"Edit","tool_input":{"file_path":"test.tsx"}}' | python ~/.claude/plugins/frontend-dev/hooks/auto_visual_test.py`

### Step 9 — Report results

Print this summary:

```
=== Frontend QA Setup Complete ===

Installed:
  [OK] frontend-dev plugin    → ~/.claude/plugins/frontend-dev/
  [OK] playwright-skill       → ~/.claude/skills/playwright-skill/
  [OK] Playwright MCP         → .mcp.json
  [OK] PostToolUse hook       → .claude/settings.json
  [OK] CLAUDE.md updated

Available commands:
  /frontend-dev              Full closed-loop: code → test → AI validate → auto-fix → re-test
  /frontend-dev - <task>     Implement + auto-verify a specific task
  /test-frontend             Quick visual validation of current state

Auto-triggers:
  Edit/Write .tsx/.jsx/.vue/.css → PostToolUse hook → suggests /test-frontend

IMPORTANT: Restart Claude Code to load the new Playwright MCP server.
After restart, run /mcp to verify Playwright tools are available.
```

## 8 AI Sub-Agents Included

The frontend-dev plugin comes with specialized agents:

| Agent | Role |
|-------|------|
| closed-loop-coordinator | Orchestrates the full implement→test→fix cycle |
| dev-server-manager | Auto-detects framework, starts dev server |
| frontend-tester | Browser automation, screenshot capture |
| frontend-validator | AI vision analysis, pass/fail decisions |
| ux-design-specialist | UX/usability review |
| seo-specialist | SEO audit |
| auth-tester | Authentication flow testing |
| project-config-manager | Framework detection and config |

## Tested On

- Windows 10/11 (PowerShell + Git Bash)
- macOS
- Linux
- Frameworks: React, Vue, Svelte, Next.js, Nuxt, Vite, Angular
