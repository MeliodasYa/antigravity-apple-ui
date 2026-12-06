param(
    [string]$TargetDir = (Join-Path $env:USERPROFILE ".gemini\config\plugins\apple-ui")
)

$ErrorActionPreference = "Stop"

$sourceDir = (Resolve-Path (Split-Path -Parent $MyInvocation.MyCommand.Path)).Path
$targetFull = [System.IO.Path]::GetFullPath($TargetDir)

function Copy-PluginFiles {
    param([string]$Src, [string]$Dst)

    $skipDirs = @(".git", "__pycache__")
    $skipExts = @(".zip")

    New-Item -ItemType Directory -Path $Dst -Force | Out-Null

    Get-ChildItem -Path $Src -Force | ForEach-Object {
        $item = $_
        if ($item.PSIsContainer) {
            if ($skipDirs -contains $item.Name) { return }
            Copy-PluginFiles -Src $item.FullName -Dst (Join-Path $Dst $item.Name)
        } else {
            if ($skipExts -contains $item.Extension.ToLowerInvariant()) { return }
            Copy-Item -Path $item.FullName -Destination (Join-Path $Dst $item.Name) -Force
        }
    }
}

$sameDir = $sourceDir.TrimEnd('\').Equals($targetFull.TrimEnd('\'), [System.StringComparison]::OrdinalIgnoreCase)
if (-not $sameDir) {
    Write-Host "正在安装插件到: $targetFull"
    Copy-PluginFiles -Src $sourceDir -Dst $targetFull
} else {
    Write-Host "插件已在目标目录: $targetFull"
}

Write-Host ""
Write-Host "✅ Apple UI Design System 插件安装完成！"
Write-Host "   安装目录: $targetFull"
Write-Host "   提示    : 无需重启 Antigravity，在 Customizations 页面确认开启 apple-ui 后次轮对话即可生效。"
