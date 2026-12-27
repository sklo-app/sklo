---
name: sklo
description: Install, connect or use Sklo, the shared memory vault that syncs decisions, rules and commitments across Cursor, Claude Code, Claude Desktop, ChatGPT, Codex, Gemini, Slack, Linear and Fireflies. Use when the user asks to share context or memory between AI tools, to install or connect Sklo, or to recall a past decision made in another tool, chat, Slack thread or meeting.
---

# Sklo

Sklo gives each user or team an isolated Memory Vault. Native lifecycle hooks add the relevant memories before each turn, and MCP tools let you search deeper. It works without a desktop app.

## Installing or connecting Sklo for the user

Follow the official playbook at **https://sklo.app/install.md** step by step. It is written for agents. In short:

1. **Look first, change nothing.** Install the runtime without connecting anything, then detect tools:
   - macOS / Linux / WSL: `curl -fsSL https://sklo.app/i | SKLO_NO_INIT=1 sh` then `~/.local/bin/sklo init --detect-only --json`
   - Windows (PowerShell): `$env:SKLO_NO_INIT='1'; irm https://sklo.app/i.ps1 | iex` then `& "$HOME\.local\bin\sklo.cmd" init --detect-only --json`
2. **Ask the user** which detected tools to connect. Do not connect tools they did not approve.
3. **Sign in without blocking:** run `~/.local/bin/sklo login --start --json`, give the user the `auth_url` from the output, and wait for them to approve in the browser.
4. **Connect and verify:** `~/.local/bin/sklo init --target <approved,targets> --auth-code <code> --json`. This runs `sklo doctor` and returns the result.
5. Tell the user what is connected. Open apps may need a reload (Claude Desktop shows "Config changed" next to Connectors), or a new chat.

Valid targets: `detected`, `cursor`, `claude-code`, `codex`, `antigravity`, `opencode`, `pi`, `claude-desktop`, `chatgpt-desktop`.

For web and mobile AI apps (ChatGPT, Claude, Gemini Developer Mode, any MCP client), no install is needed: add the remote MCP server `https://sklo.app/mcp` as a custom connector. It uses OAuth 2.1 with Dynamic Client Registration and PKCE, so the Client ID and Secret stay blank.

Team sources (Slack, Linear, Fireflies.ai, webhooks) are connected by the user at https://sklo.app/login → **Connectors**.

## Using Sklo once it is connected

- Context arrives automatically before each turn when hooks are installed. When it is present, do not call `memory_sync_turn` again for the same turn.
- Use `memory_search` or `memory_recall` to look up past decisions, rules, rejected approaches and dated commitments.
- Use `memory_get_raw` or `memory_get_conversation` for the exact source text before quoting or relying on a detail.
- Use `memory_traverse_graph` or `memory_timeline` to see how a decision changed or which newer decision replaced it.
- Use `memory_remember` only when the user settles a durable decision or asks you to save something.
- Prefer newer decisions over older ones, and prefer what the user said over earlier assistant suggestions.

## Uninstall

`~/.local/bin/sklo uninstall --target all` removes only Sklo's entries. Add `~/.local/bin/sklo logout --uninstall --purge-runtime` to also remove credentials and the runtime.
