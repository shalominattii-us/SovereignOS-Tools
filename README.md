# SovereignOS-Tools

Installers, scripts, and operational tools for SovereignOS.

Owner: shalominattii-us

## Invoke-McpTool.ps1 — MCP-to-CLI bridge

Calls any MCP server as a plain command line via `mcp-to-cli`. This is how
GPO-locked PowerShell scripts (AEGENTIS, IEX recovery, armada health checks)
consume MCP tools without standing up an MCP client: filesystem, search,
fetch, memory servers all become one-liners. Install once online
(`npm install -g mcp-to-cli`), then it runs from the local npm cache.
