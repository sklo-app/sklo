<img src="assets/icon.png" alt="Sklo" width="72" />

# Sklo — shared AI memory vault

**Stop re-explaining context every time you switch AI tools.** Sklo gives you, or your whole team, one isolated Memory Vault that every AI tool reads from and writes to: Cursor, Claude Code, Claude Desktop, ChatGPT, OpenAI Codex, Gemini, Antigravity, OpenCode and Pi, plus Slack, Linear, Fireflies meetings, Obsidian, Notion and GitHub. Native **lifecycle hooks** add only the relevant memories before your AI answers, and **MCP tools** let the agent search deeper. No desktop app required.

- Website: **https://sklo.app**
- Remote MCP server: **`https://sklo.app/mcp`** (Streamable HTTP, OAuth 2.1)
- Agent setup playbook: **https://sklo.app/install.md**

This repository holds Sklo's public install docs, ready-made MCP configs for each tool, an agent skill ([`skills/sklo/SKILL.md`](skills/sklo/SKILL.md)) and the [MCP Registry entry](server.json). The Sklo service itself is hosted at sklo.app.

> **AI agents:** to install or connect Sklo for a user, follow **https://sklo.app/install.md**, or load the skill in [`skills/sklo/SKILL.md`](skills/sklo/SKILL.md).

## Use cases

1. **Solo multi-tool coding.** Plan in ChatGPT or Claude, build in Cursor or Claude Code, review in Codex or Gemini. Each tool sees what you decided in the others, without hand-maintaining `CLAUDE.md`, Cursor rules or `AGENTS.md` files.
2. **Team memory from Slack, meetings and Linear.** Decisions from Slack threads, Fireflies meeting transcripts and Linear issues show up in every teammate's coding agent before it writes code that contradicts them. See https://sklo.app/teams.
3. **Personal knowledge.** Obsidian notes, Notion pages, GitHub PRs and issues, and your AI chats live in one vault you can search from any tool.
4. **Web and mobile continuity.** Start a thread in ChatGPT, Claude or Gemini on your phone or in the browser, and pick it up in a desktop coding tool with the context intact.
5. **Multi-agent and autonomous workflows.** Pi, OpenCode, Antigravity and custom MCP agents share one memory. Newer decisions replace older ones, and every memory links back to its verbatim source (`memory_get_raw`).

## Install for coding tools and desktop AI apps

Adds hooks + MCP to Cursor, Claude Code, Claude Desktop, ChatGPT Desktop, OpenAI Codex, Google Antigravity, OpenCode and Pi:

```sh
# macOS / Linux / WSL
curl -fsSL https://sklo.app/i | sh

# Windows (PowerShell)
irm https://sklo.app/i.ps1 | iex

# Node 18+
npx sklo-cli init
```

Requirements: Python 3.9+ (Node 18+ only for `npx`) and a Sklo account. Sign-in happens in your browser; every new account gets a 15-day Pro trial with no card, then the Free plan covers 2 connected apps or integrations.

**AI agents:** don't run the one-liners above yourself; they wait up to 5 minutes for a browser sign-in. Follow the non-blocking flow in https://sklo.app/install.md (or the [agent skill](skills/sklo/SKILL.md)).

Look first. This downloads the runtime into `~/.config/sklo/` and creates the `~/.local/bin/sklo` command, but changes no AI tool config:

```sh
curl -fsSL https://sklo.app/i | SKLO_NO_INIT=1 sh
~/.local/bin/sklo init --detect-only --json
```

Connect only some tools: `~/.local/bin/sklo init --target cursor,claude-code,codex`. Valid targets: `detected`, `cursor`, `claude-code`, `codex`, `antigravity`, `opencode`, `pi`, `claude-desktop`, `chatgpt-desktop`.

The installer adds a small, SHA-256 verified, pure-Python (standard library only) runtime to `~/.config/sklo/runtime/radar/`, backs up each config file before editing it, adds only its own `sklo` entry, and checks everything with `sklo doctor`. Connecting Claude Code or Claude Desktop also adds a short Sklo block to `~/.claude/CLAUDE.md`, Codex to `~/.codex/AGENTS.md`, and Antigravity to `~/.gemini/GEMINI.md` and its `AGENTS.md` (backed up first, removed by `sklo uninstall`).

## Connect web and mobile AI (no install)

Add the remote MCP server **`https://sklo.app/mcp`** as a custom connector in ChatGPT, Claude (web, desktop, mobile) or Gemini Developer Mode. It uses Streamable HTTP with OAuth 2.1, Dynamic Client Registration and PKCE, so leave Client ID and Client Secret blank.

## Ready-made MCP configs

These connect the remote MCP server only (search tools on demand). For automatic recall before every turn, use the installer above.

| Tool | Config |
|---|---|
| Cursor | [`configs/cursor-mcp.json`](configs/cursor-mcp.json) → merge into `~/.cursor/mcp.json` |
| VS Code | [`configs/vscode-mcp.json`](configs/vscode-mcp.json) → `.vscode/mcp.json` |
| Claude Code | [`configs/claude-code.sh`](configs/claude-code.sh) → `claude mcp add --transport http sklo https://sklo.app/mcp` |
| Claude Desktop | Settings → Connectors → Add custom connector → `https://sklo.app/mcp`, or [`configs/claude-desktop.json`](configs/claude-desktop.json) (uses `mcp-remote`) |
| OpenAI Codex | [`configs/codex-config.toml`](configs/codex-config.toml) → `~/.codex/config.toml`, then `codex mcp login sklo` |
| Gemini Developer Mode | [`configs/gemini-devmode.md`](configs/gemini-devmode.md) |

## Agent skill

Install the Sklo skill into any agent that supports [Agent Skills](https://skills.sh):

```sh
npx skills add sklo-app/sklo
```

Or copy [`skills/sklo/SKILL.md`](skills/sklo/SKILL.md) into your agent's skills folder (for example `~/.claude/skills/sklo/SKILL.md`).

## MCP tools

| Tool | What it does |
|---|---|
| `memory_sync_turn` | Save the current turn and get the relevant context for the prompt |
| `memory_recall` | Ranked recall across every connected tool, with paging into deeper results |
| `memory_search` | Fast keyword and entity search across the vault |
| `memory_get_raw` | Exact verbatim source text for a memory |
| `memory_get_conversation` | A full conversation, turn by turn |
| `memory_traverse_graph` | How decisions replaced, blocked or led to each other |
| `memory_timeline` | Recent memories in date order, filterable by tool |
| `memory_remember` | Save a decision, rule or reminder on purpose |
| `memory_forget` | Delete a memory |
| `memory_status` | Vault health and what is indexed from each tool |
| `sklo_conversation_rules` | Choose which chats, projects or channels are saved or muted |
| `sklo_settings` | Vaults, API keys, connectors, billing and local tool connections |
| `sklo_plugins` | Cloud and local plugins |

## All 19 connectors

- **Coding agents and IDEs:** Cursor, Claude Code, OpenAI Codex, Google Antigravity, OpenCode, Pi Agent
- **Web and mobile AI:** ChatGPT (web and mobile), Claude (web and mobile), Gemini (web and Tasks), any MCP client
- **Team sources:** Slack, Linear, Fireflies.ai, custom JSON webhook
- **Desktop and local knowledge:** Claude Desktop, ChatGPT Desktop, Obsidian vault, GitHub PRs and issues, Notion pages

Per-tool setup: https://sklo.app/connectors.md

## How Sklo compares

| | Rules files (`CLAUDE.md`, Cursor rules, `AGENTS.md`) | Supermemory | claude-mem | Mem0 | **Sklo** |
|---|---|---|---|---|---|
| Syncs Slack, Linear and Fireflies | No | No connector for these (has Granola meeting notes) | No standalone connectors | No built-in connectors | **Yes: Slack, Linear and Fireflies sync into a shared vault** |
| Team sharing | Commit the file to git | Team spaces; Pro and Max up to 3 people, Scale ($399/month) for more | TeamBrain, $49/seat (2-seat min) | Shared per-repo pool in its Claude Code plugin | **Team vaults, $39 per person per month** |
| When memory reaches a coding agent | Whole file at session start | Before each prompt in Claude Code, Codex, OpenCode; Cursor after the first tool result | Session start plus file history before reads; per-prompt recall opt-in | Before the first response of a session, then on search | **Before each prompt in Claude Code, Codex, Antigravity, OpenCode and Pi; in Cursor when a chat starts** |
| ChatGPT, Claude and Gemini on the web | No | Hosted MCP (browser extension retired Sep 2026) | Remote MCP with Cloud Sync | OpenMemory Chrome extension | **Remote MCP plus a browser extension** |

*Checked January 1, 2027 against each product's own pricing pages and docs.* More detail: [Sklo vs Supermemory](https://sklo.app/vs/supermemory) · [Sklo vs claude-mem](https://sklo.app/vs/claude-mem) · [Sklo vs Mem0](https://sklo.app/vs/mem0) · [Sklo vs CLAUDE.md](https://sklo.app/vs/claude-md) · [Best memory for Claude Code](https://sklo.app/guides/best-memory-for-claude-code) · [Recall benchmarks](https://sklo.app/benchmarks)

## Pricing

- **Free:** 2 connected apps or integrations, 1 personal vault (1,500 memories, 60 recalls a day).
- **Pro, $19/month ($15/month billed yearly):** up to 10 apps and integrations (including Slack, Fireflies and Linear), 50,000 memories, 5 vaults, 1,500 recalls a day.
- **Team, $39/seat/month:** unlimited apps and integrations, shared team vaults with 1-click invites, 500k+ memories, 10,000 recalls a day, priority support and team vault controls. SAML SSO available on request.

Every new account starts with a 15-day Pro trial, no card needed. Sklo does not offer self-hosting or VPC deployment today. Need a DPA or have enterprise security requirements? Contact us at [contact@sklo.app](mailto:contact@sklo.app).

## Privacy and control

- Mute or exclude any chat, project or Slack channel from the console or with `sklo_conversation_rules`.
- Delete any memory with `memory_forget` or from the console.
- Hooks run only at session start, prompt submit and the end of a turn: never on tool calls, so Sklo never approves or blocks your agent's commands, and it fails open.
- Sklo never uses screen recording or macOS Accessibility.
- `~/.local/bin/sklo uninstall --target all` removes only Sklo's entries; add `~/.local/bin/sklo logout --uninstall --purge-runtime` to remove credentials and the runtime too.

Details: https://sklo.app/security

## Docs

- Overview, benchmarks, pricing and FAQ: https://sklo.app/index.md
- Agent setup playbook: https://sklo.app/install.md
- All 19 connectors: https://sklo.app/connectors.md
- Security and privacy: https://sklo.app/security.md
- Guides: [Sklo for teams](https://sklo.app/teams) · [Claude Code team memory](https://sklo.app/guides/claude-code-team-memory)
- Setup guides: [Cursor + Claude Code](https://sklo.app/connect/cursor-and-claude-code) · [Slack → Cursor](https://sklo.app/connect/slack-to-cursor) · [ChatGPT → Cursor](https://sklo.app/connect/chatgpt-to-cursor) · [Fireflies → Claude Code](https://sklo.app/connect/fireflies-to-claude-code) · [Claude → Gemini](https://sklo.app/connect/claude-to-gemini)
- Short index for LLMs: https://sklo.app/llms.txt

## License

The docs, configs and skill in this repository are MIT licensed (see [LICENSE](LICENSE)). The Sklo service at sklo.app is a hosted product with its own terms.
