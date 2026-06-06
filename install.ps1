# Dev Workflow Pack — 安装脚本 (Windows PowerShell)
$ErrorActionPreference = "Stop"

$SkillsDir = "$env:USERPROFILE\.claude\skills"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "╔══════════════════════════════════════════╗"
Write-Host "║  🛠️  Dev Workflow Pack 安装程序          ║"
Write-Host "╚══════════════════════════════════════════╝"
Write-Host ""

# Create skills directory if needed
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

# Copy all skills
$SkillCount = 0
Get-ChildItem -Path "$ScriptDir\skills" -Directory | ForEach-Object {
    $dest = Join-Path $SkillsDir $_.Name
    Copy-Item -Path $_.FullName -Destination $dest -Recurse -Force
    Write-Host "  ✅ $($_.Name)"
    $SkillCount++
}

Write-Host ""
Write-Host "  已安装 $SkillCount 个 Skill 到 $SkillsDir"
Write-Host ""
Write-Host "  现在打开 Claude Code，输入开发需求即可自动触发相应 Skill。"
Write-Host '  试试输入："帮我做一个用户注册页面"看看 brainstorming 的效果！'
