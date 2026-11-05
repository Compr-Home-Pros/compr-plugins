# compr-plugins

Plugins that connect AI assistants and coding agents to Compr, the real estate underwriting
engine at https://thecompr.ai. One plugin, `compr/`, carries manifests for Claude
(`.claude-plugin`), Codex and ChatGPT (`.codex-plugin`) and Cursor (`.cursor-plugin`), the
remote MCP server definition (`.mcp.json`) and three skills.

This repository is a marketplace for Claude Code:

```
/plugin marketplace add Compr-Home-Pros/compr-plugins
/plugin install compr@compr
```

See `compr/README.md` for every client. `scripts/package-openai.sh` builds the ZIP the OpenAI
plugin directory takes.

No Compr source code and no credentials live here. The server, its OAuth flow and its data
handling are documented at https://thecompr.ai/docs/mcp and https://thecompr.ai/privacy.

MIT, see LICENSE.
