#!/bin/bash
set -e

echo "Claude Code Starter Kit 安装"

# 检查是否在项目目录
if [ ! -d ".git" ]; then
    echo "错误：请在 git 项目根目录运行此脚本"
    exit 1
fi

# 复制核心文件
cp templates/CLAUDE.md ./
cp templates/.claudeignore ./

# 创建目录
mkdir -p docs .claude/rules

# 复制文档
cp templates/progress.md docs/
cp templates/architecture.md docs/

echo "✓ 安装完成"
echo ""
echo "下一步："
echo "1. 编辑 CLAUDE.md 填入项目信息"
echo "2. 根据需要添加 .claude/rules/ 规则文件"
echo "3. 开始使用 Claude Code"
