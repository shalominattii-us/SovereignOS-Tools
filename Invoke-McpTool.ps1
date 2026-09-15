# Invoke-McpTool — call any MCP server as a plain CLI command (mcp-to-cli shim)
# GPO-safe: no .ps1 execution needed if invoked via iex pattern, or dot-sourced.
# Prereq (once, online): npm install -g mcp-to-cli
# After that the package is cached locally and works offline.
#
# Examples:
#   .\Invoke-McpTool.ps1 -ServerCmd "npx -y @modelcontextprotocol/server-filesystem C:\Sovereign" -Tool list_directory -ArgsJson '{"path":"C:\Sovereign"}'
#   .\Invoke-McpTool.ps1 -ListTools -ServerCmd "npx -y @modelcontextprotocol/server-filesystem C:\Sovereign"

param(
    [Parameter(Mandatory=$true)][string]$ServerCmd,
    [string]$Tool,
    [string]$ArgsJson = "{}",
    [switch]$ListTools
)

if (-not (Get-Command mcp-to-cli -ErrorAction SilentlyContinue)) {
    throw "mcp-to-cli not installed. Run once online: npm install -g mcp-to-cli"
}

if ($ListTools) {
    mcp-to-cli --server $ServerCmd --list
    return
}

if (-not $Tool) { throw "Pass -Tool <name> or use -ListTools to see available tools." }
mcp-to-cli --server $ServerCmd --tool $Tool --args $ArgsJson
