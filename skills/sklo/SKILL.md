---
name: sklo
description: Install, connect or use Sklo, the shared AI memory vault that syncs decisions, rules, rejected ideas and commitments across Cursor, Claude Code, Claude Desktop, ChatGPT, Codex, Gemini, Antigravity, OpenCode, Pi, Slack, Linear, Fireflies, Obsidian, Notion and GitHub. Use when the user asks to share context or memory between AI tools, to replace hand-maintained CLAUDE.md, Cursor rules or AGENTS.md files, to install or connect Sklo, to sync Obsidian, Notion or GitHub into their AI tools, to recall a past decision made in another tool, chat, Slack thread or meeting, or to manage which conversations Sklo saves or mutes and other Sklo settings.
---

# Sklo

Sklo gives each user or team an isolated Memory Vault. Native lifecycle hooks add the relevant memories before each turn, and MCP tools let you search deeper. It works without a desktop app.

## Installing or connecting Sklo for the user

Follow the official playbook at **https://sklo.app/install.md** step by step. It is written for agents. Sklo needs **Python 3.9+** (Node 18+ only for `npx`). Never run the bare one-liners (`curl -fsSL https://sklo.app/i | sh`, `irm https://sklo.app/i.ps1 | iex`, `npx sklo-cli init`): they wait up to 5 minutes for a browser sign-in. In short:

1. **Look first.** Download the runtime and the `~/.local/bin/sklo` command without changing any AI tool config, then detect tools:
   - macOS / Linux / WSL: `curl -fsSL https://sklo.app/i | SKLO_NO_INIT=1 sh` then `~/.local/bin/sklo init --detect-only --json`
   - Windows (PowerShell): `$env:SKLO_NO_INIT='1'; irm https://sklo.app/i.ps1 | iex` then `& "$HOME\.local\bin\sklo.cmd" init --detect-only --json`
   - Node 18+ (any OS): `npx sklo-cli init --detect-only --json`. This also installs the `~/.local/bin/sklo` command used below.
2. **Ask the user** which detected tools to connect. Do not connect tools they did not approve.
3. **Sign in without blocking:** run `~/.local/bin/sklo login --start --json`, give the user the `auth_url` from the output, and wait for them to approve in the browser. A Sklo account is needed; new accounts start with a free 15-day Pro trial and no card. After the trial the Free plan covers 2 connected apps or integrations, so tell the user before connecting more than 2 tools.
4. **Connect and verify:** `~/.local/bin/sklo init --target <approved,targets> --auth-code <code> --json`. This runs `sklo doctor` and returns the result. It also adds a short, backed-up Sklo block to the tool's instruction file (`~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, or `~/.gemini/GEMINI.md` and Antigravity's `AGENTS.md`); tell the user.
5. **Check it worked:** run `~/.local/bin/sklo doctor --json` and confirm it returns `"ok": true`. If it does not, read the failing check in the output and fix that before telling the user it is done.
6. Tell the user what is connected. Open apps may need a reload (Claude Desktop shows "Config changed" next to Connectors), or a new chat.

Valid targets: `detected`, `cursor`, `claude-code`, `codex`, `antigravity`, `opencode`, `pi`, `claude-desktop`, `chatgpt-desktop`.

For web and mobile AI apps (ChatGPT, Claude, Gemini Developer Mode, any MCP client), no install is needed: add the remote MCP server `https://sklo.app/mcp` as a custom connector. It uses OAuth 2.1 with Dynamic Client Registration and PKCE, so the Client ID and Secret stay blank.

Team and knowledge sources (Slack, Linear, Fireflies.ai, webhooks, Obsidian, Notion, GitHub) are connected by the user at https://sklo.app/app/plugins.

## Using Sklo once it is connected

- Context arrives automatically before each turn when hooks are installed. When it is present, do not call `memory_sync_turn` again for the same turn.
- Use `memory_search` or `memory_recall` to look up past decisions, rules, rejected approaches and dated commitments.
- Use `memory_get_raw` or `memory_get_conversation` for the exact source text before quoting or relying on a detail.
- Use `memory_traverse_graph` or `memory_timeline` to see how a decision changed or which newer decision replaced it.
- Use `memory_remember` only when the user settles a durable decision or asks you to save something.
- Prefer newer decisions over older ones, and prefer what the user said over earlier assistant suggestions.

## Managing privacy and settings via MCP

- `sklo_conversation_rules`: list, save, mute or exclude specific conversations, projects or Slack channels, including the current chat. Use it when the user asks Sklo to stop saving or stop recalling something.
- `sklo_settings`: switch vaults, manage API keys and connectors, check billing and activity, and see which local AI tools are connected.
- `sklo_plugins`: list and manage cloud and local plugins.

Change settings only when the user asks. Use `memory_forget` to delete a specific memory the user wants gone.

## Uninstall

`~/.local/bin/sklo uninstall --target all` removes only Sklo's entries. Add `~/.local/bin/sklo logout --uninstall --purge-runtime` to also remove credentials and the runtime.
