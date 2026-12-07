# claude-skill-history

Claude Code plugin. Part 3 of 3 of the claude-history setup (see [claude-history-mcp](https://github.com/woutersf/claude-history-mcp)).

It does three things:

- Registers the `history` MCP server (`claude-history serve`) with four read-only tools: `sessions_search`, `sessions_read`, `sessions_list`, `sessions_query`.
- Adds a skill that explains the search then read workflow.
- Adds a `SessionStart` hook that tells Claude to search the log before it guesses about past work. If the binary is missing it tells Claude to point you to the installer.

## Install

1. Install the binary: `curl -fsSL https://raw.githubusercontent.com/woutersf/claude-history-mcp/main/install.sh | sh`
2. Add the plugin:

       /plugin marketplace add woutersf/woutersf-marketplace
       /plugin install history@woutersf-marketplace

3. Add live indexing with [claude-skill-history-hooks](https://github.com/woutersf/claude-skill-history-hooks).
   Without it the server still catches up each time it starts.
4. Optional: put one line in `~/.claude/CLAUDE.md` for sessions where plugins are off:
   "Before guessing about past work, decisions or errors, search history with sessions_search."

## More skills

More Claude Code plugins and skills by the same author are in the [woutersf-marketplace](https://github.com/woutersf/woutersf-marketplace).

## License

MIT

Made by [Frederik Wouters](https://frederikwouters.be/).
