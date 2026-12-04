param(
    [ValidateSet('status', 'pull', 'push')]
    [string]$Mode = 'status',
    [string]$RemoteHost = 'school-pc',
    [string]$LocalRoot = 'D:\PersonalAI',
    [string]$RemoteRoot = 'D:/PersonalAI'
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

function Test-SchoolConnection {
    $out = ssh -o BatchMode=yes -o ConnectTimeout=5 $RemoteHost "echo OK" 2>$null
    if ($LASTEXITCODE -ne 0 -or ($out -join '').Trim() -ne 'OK') {
        throw "无法通过 SSH 连接到 $RemoteHost。请先确认校园网 VPN 已连接，且 ~/.ssh/config 中 $RemoteHost 的 IP 有效。"
    }
}

Test-SchoolConnection

if ($Mode -eq 'status') {
    Write-Host "=== 本地 ($LocalRoot\data) ===" -ForegroundColor Cyan
    Get-ChildItem -LiteralPath (Join-Path $LocalRoot 'data') -Recurse -File |
        Where-Object { $_.Extension -notin '.log', '.sqlite3' -and $_.FullName -notmatch '\\\.backup\\' } |
        Select-Object @{N='RelPath';E={$_.FullName.Substring($LocalRoot.Length + 1)}}, Length, LastWriteTime |
        Sort-Object RelPath | Format-Table -AutoSize

    Write-Host "=== 学校端 ($RemoteHost : $RemoteRoot/data) ===" -ForegroundColor Green
    $remoteCmd = @'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
$root = 'D:\PersonalAI'
Get-ChildItem -LiteralPath "$root\data" -Recurse -File |
    Where-Object { $_.Extension -notin '.log', '.sqlite3' -and $_.FullName -notmatch '\\\.backup\\' } |
    Select-Object @{N='RelPath';E={$_.FullName.Substring($root.Length + 1)}}, Length, LastWriteTime |
    Sort-Object RelPath | Format-Table -AutoSize
'@
    $b64 = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($remoteCmd))
    ssh -o BatchMode=yes $RemoteHost "powershell -NoProfile -EncodedCommand $b64"
    exit 0
}

$stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
$tmpName = "personalai_sync_$stamp.tar"
$tmpLocal = Join-Path $env:TEMP $tmpName
$tmpRemote = "C:/Users/18113/$tmpName"

if ($Mode -eq 'pull') {
    $backupDir = Join-Path $LocalRoot "data\.backup\$stamp"
    $localProfile = Join-Path $LocalRoot 'data\个人档案.md'
    if (Test-Path -LiteralPath $localProfile) {
        New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
        Copy-Item -LiteralPath $localProfile -Destination $backupDir -Force
    }

    Write-Host "正在从 $RemoteHost 拉取 data/ 文档到本地 $LocalRoot ..." -ForegroundColor Cyan
    ssh -o BatchMode=yes $RemoteHost "tar -C $RemoteRoot --exclude=data/*.log --exclude=data/*.sqlite3 --exclude=data/.backup -cf $tmpRemote data"
    scp -o BatchMode=yes "${RemoteHost}:$tmpRemote" "$tmpLocal"
    tar -C ($LocalRoot -replace '\\', '/') -xf "$tmpLocal"
    Remove-Item -Force "$tmpLocal" -ErrorAction SilentlyContinue
    ssh -o BatchMode=yes $RemoteHost "del C:\Users\18113\$tmpName" | Out-Null
    Write-Host "Pull 完成！（旧版个人档案已备份至 $backupDir）" -ForegroundColor Green
}

if ($Mode -eq 'push') {
    Write-Host "正在备份学校端个人档案并推送本地 data/ 文档至 $RemoteHost ..." -ForegroundColor Cyan
    $backupCmd = @"
`$b = 'D:\PersonalAI\data\.backup\$stamp'
if (Test-Path -LiteralPath 'D:\PersonalAI\data\个人档案.md') {
    New-Item -ItemType Directory -Force -Path `$b | Out-Null
    Copy-Item -LiteralPath 'D:\PersonalAI\data\个人档案.md' -Destination `$b -Force
}
"@
    $b64Backup = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($backupCmd))
    ssh -o BatchMode=yes $RemoteHost "powershell -NoProfile -EncodedCommand $b64Backup"

    tar -C ($LocalRoot -replace '\\', '/') --exclude=data/*.log --exclude=data/*.sqlite3 --exclude=data/.backup -cf "$tmpLocal" data
    scp -o BatchMode=yes "$tmpLocal" "${RemoteHost}:$tmpRemote"
    ssh -o BatchMode=yes $RemoteHost "tar -C $RemoteRoot -xf $tmpRemote && del C:\Users\18113\$tmpName"
    Remove-Item -Force "$tmpLocal" -ErrorAction SilentlyContinue
    Write-Host "Push 完成！（学校端旧版个人档案已备份至 data\.backup\$stamp）" -ForegroundColor Green
}
