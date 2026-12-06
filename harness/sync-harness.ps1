param(
    [ValidateSet('apply', 'pull', 'sync', 'status')]
    [string]$Action = 'apply',
    [string]$Message = ''
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$RepoRoot = Split-Path -Parent $PSScriptRoot
$RulesDir = Join-Path $PSScriptRoot 'rules'
$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

function Merge-AndWriteRule {
    param(
        [string]$BasePath,
        [string]$LocalPath,
        [string]$TargetPath
    )

    if (-not (Test-Path -LiteralPath $BasePath)) {
        Write-Warning "跳过：找不到基线规则 $BasePath"
        return
    }

    $parts = @()
    $parts += ([System.IO.File]::ReadAllText($BasePath, $Utf8NoBom)).TrimEnd()
    if (Test-Path -LiteralPath $LocalPath) {
        $localText = ([System.IO.File]::ReadAllText($LocalPath, $Utf8NoBom)).Trim()
        if ($localText) {
            $parts += $localText
        }
    }

    $finalText = ($parts -join "`r`n`r`n") + "`r`n"
    $targetDir = Split-Path -Parent $TargetPath
    if (-not (Test-Path -LiteralPath $targetDir)) {
        New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
    }

    $changed = $true
    if (Test-Path -LiteralPath $TargetPath) {
        $existing = [System.IO.File]::ReadAllText($TargetPath, $Utf8NoBom)
        if ($existing -eq $finalText) {
            $changed = $false
        }
    }

    if ($changed) {
        [System.IO.File]::WriteAllText($TargetPath, $finalText, $Utf8NoBom)
        Write-Host "[已更新] $TargetPath" -ForegroundColor Green
    } else {
        Write-Host "[无变化] $TargetPath" -ForegroundColor DarkGray
    }
}

function Sync-Skills {
    $skillsSrc = Join-Path $PSScriptRoot 'skills'
    if (-not (Test-Path -LiteralPath $skillsSrc)) { return }

    $targets = @(
        (Join-Path $env:USERPROFILE '.gemini\skills'),
        (Join-Path $env:USERPROFILE '.codex\skills')
    )

    $skillDirs = Get-ChildItem -LiteralPath $skillsSrc -Directory -ErrorAction SilentlyContinue
    foreach ($tRoot in $targets) {
        if (-not (Test-Path -LiteralPath $tRoot)) {
            New-Item -ItemType Directory -Force -Path $tRoot | Out-Null
        }
        foreach ($sd in $skillDirs) {
            $dst = Join-Path $tRoot $sd.Name
            if (Test-Path -LiteralPath $dst) {
                Remove-Item -LiteralPath $dst -Recurse -Force
            }
            Copy-Item -LiteralPath $sd.FullName -Destination $dst -Recurse -Force
        }
        if ($skillDirs.Count -gt 0) {
            Write-Host "[已同步 Skills ($($skillDirs.Count))] $tRoot" -ForegroundColor Green
        }
    }
}

function Apply-Rules {
    Merge-AndWriteRule `
        -BasePath (Join-Path $RulesDir 'GEMINI.md') `
        -LocalPath (Join-Path $RulesDir 'GEMINI.local.md') `
        -TargetPath (Join-Path $env:USERPROFILE '.gemini\GEMINI.md')

    Merge-AndWriteRule `
        -BasePath (Join-Path $RulesDir 'AGENTS.md') `
        -LocalPath (Join-Path $RulesDir 'AGENTS.local.md') `
        -TargetPath (Join-Path $env:USERPROFILE '.codex\AGENTS.md')

    Sync-Skills
}

function Has-OriginRemote {
    $remotes = git -C $RepoRoot remote 2>$null
    return ($remotes -contains 'origin')
}

if ($Action -eq 'status') {
    git -C $RepoRoot status -sb
    exit 0
}

if ($Action -eq 'apply') {
    Apply-Rules
    exit 0
}

if ($Action -eq 'pull') {
    if (Has-OriginRemote) {
        git -C $RepoRoot pull --rebase
        if ($LASTEXITCODE -ne 0) { throw "git pull --rebase 失败，请先解决冲突。" }
    } else {
        Write-Host "[提示] 尚未配置 origin 远端，跳过 git pull。" -ForegroundColor Yellow
    }
    Apply-Rules
    exit 0
}

if ($Action -eq 'sync') {
    if (Has-OriginRemote) {
        $dirty = git -C $RepoRoot status --porcelain
        if ($dirty) {
            Write-Host "[提示] 本地有未提交改动，先暂存/提交后再 rebase..." -ForegroundColor Cyan
        } else {
            git -C $RepoRoot pull --rebase
            if ($LASTEXITCODE -ne 0) { throw "git pull --rebase 失败，请先解决冲突。" }
        }
    }

    Apply-Rules

    $status = git -C $RepoRoot status --porcelain
    if ($status) {
        git -C $RepoRoot add -A
        $commitMsg = if ($Message) { $Message } else { "sync: $(Get-Date -Format 'yyyy-MM-dd HH:mm')" }
        git -C $RepoRoot commit -m $commitMsg
        if ($LASTEXITCODE -ne 0) { throw "git commit 失败。" }
    } else {
        Write-Host "[无改动] 仓库已是最新提交。" -ForegroundColor DarkGray
    }

    if (Has-OriginRemote) {
        git -C $RepoRoot pull --rebase
        if ($LASTEXITCODE -ne 0) { throw "git pull --rebase 失败，请先解决冲突。" }
        Apply-Rules
        git -C $RepoRoot push -u origin main
        if ($LASTEXITCODE -ne 0) { throw "git push 失败。" }
        Write-Host "[同步完成] 已推送到 origin/main 并应用最新规则。" -ForegroundColor Green
    } else {
        Write-Host "[本地已完成] 尚未配置 origin 远端，待添加 GitHub 仓库地址后即可 push。" -ForegroundColor Yellow
    }
}
