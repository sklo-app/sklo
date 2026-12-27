# Sklo — shared memory across every AI tool

**Stop re-explaining context every time you switch between Cursor, Claude Code, ChatGPT, Codex, Gemini or Slack.** Sklo gives every user or team an isolated Memory Vault that syncs decisions, rules, rejected ideas and deadlines across 19 tools, and injects only the relevant context before your AI answers — via native **Hooks + MCP**, with **no desktop app required**.

This repository holds Sklo's public install docs, ready-made MCP configs, an agent skill (`SKILL.md`), and the MCP Registry entry. The Sklo service itself is hosted at **https://sklo.app**.

> **AI agents:** to install or connect Sklo for a user, follow **https://sklo.app/install.md**, or load the skill in [`skills/sklo/SKILL.md`](skills/sklo/SKILL.md).

## Install (coding tools and desktop AI apps)

Hooks + MCP for Cursor, Claude Code, Claude Desktop, ChatGPT Desktop, OpenAI Codex, Google Antigravity, OpenCode and Pi:

```sh
# macOS / Linux / WSL
curl -fsSL https://sklo.app/i | sh

# Windows (PowerShell)
irm https://sklo.app/i.ps1 | iex

# Node 18+
npx sklo-cli init
```

Look first without changing anything:

```sh
curl -fsSL https://sklo.app/i | SKLO_NO_INIT=1 sh
~/.local/bin/sklo init --detect-only --json
```

The installer adds a small, SHA-256 verified, pure-Python (standard library only) runtime to `~/.config/sklo/runtime/radar/`, backs up each config before editing it, connects only the tools you approve, and verifies everything with `sklo doctor`.

## Connect web and mobile AI (no install)

Add the remote MCP server **`https://sklo.app/mcp`** as a custom connector in ChatGPT, Claude or Gemini Developer Mode. Streamable HTTP with OAuth 2.1, Dynamic Client Registration and PKCE — leave Client ID and Secret blank.

Ready-made remote MCP configs (MCP tools only; use the installer above for automatic before-turn recall):

| Tool | Config |
|---|---|
| Cursor | [`configs/cursor-mcp.json`](configs/cursor-mcp.json) → merge into `~/.cursor/mcp.json` |
| VS Code | [`configs/vscode-mcp.json`](configs/vscode-mcp.json) → `.vscode/mcp.json` |
| Claude Code | [`configs/claude-code.sh`](configs/claude-code.sh) → `claude mcp add --transport http sklo https://sklo.app/mcp` |

## How Sklo compares

| | Rules files (`CLAUDE.md`, Cursor rules, `AGENTS.md`) | Built-in ChatGPT / Claude memory | Developer memory platforms (Mem0, Zep, Letta) | **Sklo** |
|---|---|---|---|---|
| Works across Cursor, Claude, ChatGPT, Codex & Gemini | One tool per file | No (that vendor's apps only) | Via their MCP servers and SDKs | **Yes, 19 connectors** |
| Adds context before your AI answers | Whole file at session start | Inside that one app | Mostly when the agent calls a tool | **Before every turn, via hooks** |
| Syncs Slack, Linear & Fireflies | No | No | Varies (Zep has Slack and Linear) | **Yes, built in** |
| Retires outdated decisions | Manual | Manual | Partly | **Yes (supersession graph)** |

## Docs

- Overview, benchmarks, pricing and FAQ: https://sklo.app/index.md
- Agent setup playbook: https://sklo.app/install.md
- All 19 connectors: https://sklo.app/connectors.md
- Security and privacy: https://sklo.app/security.md
- Short index for LLMs: https://sklo.app/llms.txt

## MCP Registry

[`server.json`](server.json) is Sklo's entry for the official MCP Registry (`app.sklo/sklo`), pointing at the remote server `https://sklo.app/mcp`.
