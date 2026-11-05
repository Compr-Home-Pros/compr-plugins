# Compr plugin

Underwrite a US single-family property by address from Claude, Codex, ChatGPT or Cursor.
Compr pulls comparable sales, grades the condition from the photos, prices the rehab and
returns a maximum offer across six exit strategies (wholesale, novation, listing, rehab and
flip, rental, BRRRR) with a confidence score, review flags and a shareable report. Most runs
finish in under 60 seconds.

The plugin is a thin wrapper around the Compr MCP server at `https://thecompr.ai/api/mcp`.
It ships no code of its own: one remote server, three skills that tell the assistant when and
how to use it.

## Tools

| Tool | What it does | Quota |
|---|---|---|
| `underwrite_address` | Runs a new underwrite for a street, city, state and zip, with optional photo links. | One run |
| `search` | Finds the team's past reports by address, zip or id. | None |
| `fetch` | Opens one report: ARV, rehab, offers, confidence, comps. | None |

## Install

**Claude Code**

```
/plugin marketplace add Compr-Home-Pros/compr-plugins
/plugin install compr@compr
```

**claude.ai and Claude Desktop**: Settings, Connectors, Add custom connector, paste
`https://thecompr.ai/api/mcp`, sign in.

**ChatGPT**: Settings, Connectors, Developer mode, Create, paste the same URL with OAuth.

**Cursor**: copy `.mcp.json` into your project or user MCP settings, or use the one-click
link on https://thecompr.ai/docs/mcp.

Sign in with your Compr account when prompted. Any paid Compr plan works; the connection is
scoped to your workspace and every run bills to it exactly like a dashboard run.

## Links

- Documentation: https://thecompr.ai/docs/mcp
- Privacy: https://thecompr.ai/privacy
- Support: https://thecompr.ai/support or support@thecompr.ai

## License

MIT. See LICENSE.
