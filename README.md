# compr-plugins

Plugins that connect assistants and coding agents to Compr, the real estate
underwriting engine at https://thecompr.ai. One plugin, `compr/`, carries
the client manifests, the remote MCP server definition (`.mcp.json`), and
three skills.

This repository is the source for the Compr marketplace listings, including
the Cursor Marketplace (`.cursor-plugin/marketplace.json`). It is also a
marketplace for Claude Code:

```
/plugin marketplace add Compr-Home-Pros/compr-plugins
/plugin install compr@compr
```

See `compr/README.md` for install steps, tools, auth and network endpoints.

No Compr source code and no credentials live here. The server, its OAuth
flow, and its data handling are documented at https://thecompr.ai/docs/mcp
and https://thecompr.ai/privacy.

MIT, see LICENSE.
