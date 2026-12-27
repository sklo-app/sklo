# Sklo in Gemini Developer Mode

1. Open Gemini Developer Mode at https://gemini.google.com/devmode.
2. Add a remote MCP server with the URL `https://sklo.app/mcp`.
3. Leave Client ID and Client Secret blank. Sklo uses OAuth 2.1 with Dynamic Client Registration and PKCE.
4. Sign in to Sklo when the browser asks, and approve access.

Gemini can then call Sklo's memory tools (`memory_search`, `memory_recall`, `memory_get_raw` and the rest).

For automatic saving of your Gemini chats into the vault, and Gemini Tasks support, install the Sklo browser extension from the Sklo console at https://sklo.app/login.
