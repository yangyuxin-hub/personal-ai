param(
    [Parameter(Mandatory = $true)]
    [string]$EnvironmentId,
    [int]$Limit = 50
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

if (-not $env:T3_ACP_MCP_NODE) {
    Write-Error "T3_ACP_MCP_NODE is not set in current environment."
    exit 1
}

$payloadObj = @{
    allProjects      = $true
    environmentId    = $EnvironmentId
    includeSubagents = $false
    limit            = $Limit
    settled          = $false
}
$json = $payloadObj | ConvertTo-Json -Compress
$escaped = $json.Replace('"', '\"')

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = $env:T3_ACP_MCP_NODE
if ($env:T3_ACP_MCP_ENTRYPOINT) {
    $psi.Arguments = "`"$($env:T3_ACP_MCP_ENTRYPOINT)`" acp-mcp-call t3_thread_list `"$escaped`""
} else {
    $psi.Arguments = "acp-mcp-call t3_thread_list `"$escaped`""
}
$psi.EnvironmentVariables["ELECTRON_RUN_AS_NODE"] = "1"
$psi.UseShellExecute = $false
$psi.RedirectStandardOutput = $true
$psi.RedirectStandardError = $true
$psi.StandardOutputEncoding = [System.Text.Encoding]::UTF8
$psi.StandardErrorEncoding = [System.Text.Encoding]::UTF8

$proc = [System.Diagnostics.Process]::Start($psi)
$stdout = $proc.StandardOutput.ReadToEnd()
$stderr = $proc.StandardError.ReadToEnd()
$proc.WaitForExit()

if ($proc.ExitCode -ne 0) {
    Write-Error "acp-mcp-call failed (exit $($proc.ExitCode)): $stderr"
    exit $proc.ExitCode
}

$parsed = $stdout | ConvertFrom-Json
$threads = @()
if ($parsed.structuredContent -and $parsed.structuredContent.threads) {
    $threads = @($parsed.structuredContent.threads | ForEach-Object {
        [pscustomobject]@{
            threadId  = $_.threadId
            projectId = $_.projectId
            title     = $_.title
            link      = $_.link
            status    = $_.status
            pinned    = $_.pinned
            updatedAt = $_.updatedAt
            itemCount = $_.itemCount
        }
    })
}

[pscustomobject]@{
    environmentId = $EnvironmentId
    total         = $threads.Count
    threads       = $threads
} | ConvertTo-Json -Depth 5
