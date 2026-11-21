# Compr plugin

Underwrite a US single-family property by address. Compr pulls comparable sales,
grades the condition from the photos, prices the rehab, and returns a maximum
offer with offer math across exit strategies (wholesale, novation, listing,
rehab and flip, rental, BRRRR), plus a confidence score, review flags, and a
shareable report. Most runs finish in under 60 seconds.

ARV is not a feeling.

This plugin is a thin wrapper around the hosted Compr MCP server at
`https://thecompr.ai/api/mcp`. It ships no server code and no credentials.
One remote server, plus three skills that tell the assistant when and how
to use it.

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

**Cursor**: install from the Cursor Marketplace once the listing is approved,
or copy `.mcp.json` into your project or user MCP settings.

**Grok Build**: once the plugin is in the catalog, run

```
grok plugin install compr --trust
```

or browse `/marketplace` and install `compr`.

**Any other MCP client**: add `https://thecompr.ai/api/mcp` as a custom
connector (remote Streamable HTTP), then sign in with your Compr account.

The connection is scoped to your workspace. Each new underwrite counts
against the same monthly quota as a dashboard run.

## Auth and network

Sign in with your Compr account through OAuth. Scopes: `underwrite:read`,
`underwrite:write`. No API key is stored in this repository.

Network endpoints this plugin calls:

- `https://thecompr.ai/api/mcp` - hosted MCP server (Streamable HTTP)
- `https://thecompr.ai/.well-known/oauth-protected-resource`
- `https://thecompr.ai/.well-known/oauth-authorization-server`
- `https://thecompr.ai/oauth/authorize`
- `https://thecompr.ai/api/oauth/token`
- `https://thecompr.ai/api/oauth/register`

## Links

- Documentation: https://thecompr.ai/docs/mcp
- Privacy: https://thecompr.ai/privacy
- Support: https://thecompr.ai/support or support@thecompr.ai
- Website: https://thecompr.ai

## License

MIT. See LICENSE.
