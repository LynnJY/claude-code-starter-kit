# Claude Code Starter Kit 安装脚本
$ErrorActionPreference = "Stop"

Write-Host "Claude Code Starter Kit 安装"

# 检查是否在项目目录
if (-not (Test-Path ".git")) {
    Write-Host "错误：请在 git 项目根目录运行此脚本" -ForegroundColor Red
    exit 1
}

# 复制核心文件
Copy-Item templates/CLAUDE.md ./
Copy-Item templates/.claudeignore ./

# 创建目录
New-Item -ItemType Directory -Force -Path docs, .claude/rules | Out-Null

# 复制文档
Copy-Item templates/progress.md docs/
Copy-Item templates/architecture.md docs/

Write-Host "✓ 安装完成" -ForegroundColor Green
Write-Host ""
Write-Host "下一步："
Write-Host "1. 编辑 CLAUDE.md 填入项目信息"
Write-Host "2. 根据需要添加 .claude/rules/ 规则文件"
Write-Host "3. 开始使用 Claude Code"
