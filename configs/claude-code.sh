#!/bin/sh
# Remote MCP only (search tools). For automatic before-turn recall, use the installer instead:
#   curl -fsSL https://sklo.app/i | sh -s -- --target claude-code
claude mcp add --transport http sklo https://sklo.app/mcp
