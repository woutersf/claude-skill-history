#!/usr/bin/env bash
# SessionStart hook: tells Claude to search past sessions instead of guessing.
# If the binary is missing, tells Claude to tell the user how to install it.
if command -v claude-history >/dev/null 2>&1 || [ -x "$HOME/.local/bin/claude-history" ]; then
  MSG='Before guessing about past work, earlier decisions, errors, commands or instructions from previous sessions, search the raw session log with the history MCP tool sessions_search (then sessions_read for context). Do not rely on memory notes alone for such questions.'
else
  MSG='The history plugin is installed but the claude-history binary is missing. Tell the user once to run: curl -fsSL https://raw.githubusercontent.com/woutersf/claude-history-mcp/main/install.sh | sh'
fi
printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$MSG"
