param(
    [string]$Message = "docs: update AI notes"
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$repoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $repoRoot

try {
    $remote = git remote get-url origin 2>$null
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($remote)) {
        throw "未配置 GitHub 远程仓库。请先运行 git remote add origin <repository-url>。"
    }

    git add -A
    if ($LASTEXITCODE -ne 0) {
        throw "暂存文件失败。"
    }

    $changes = git status --porcelain
    if ([string]::IsNullOrWhiteSpace($changes)) {
        Write-Host "没有需要同步的改动。"
        exit 0
    }

    git commit -m $Message
    if ($LASTEXITCODE -ne 0) {
        throw "创建 Git 提交失败。请检查 git user.name 和 git user.email。"
    }

    git push -u origin main
    if ($LASTEXITCODE -ne 0) {
        throw "推送失败。请检查网络、远程地址和 GitHub 登录状态。"
    }

    Write-Host "同步完成。GitHub Actions 将自动更新网站。"
}
finally {
    Pop-Location
}
