# 🚀 Claude Code Starter Kit

> 5分钟配置最优 Claude Code 工作环境 | 基于真实项目实战经验,部分内容ai生成

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## 为什么需要这个？

| 问题 | 解决方案 |
|------|---------|
| 💸 Token 消耗失控 | 减少 50-60% 消耗 |
| 🧠 AI 记不住上下文 | 三层记忆体系 |
| 🔄 重复工作 | 标准化配置 |
| 🐛 AI 犯低级错误 | 7大常见坑规避 |

## 快速开始

### 方式一：一键脚本

```bash
# Linux/Mac
curl -fsSL https://raw.githubusercontent.com/LynnJY/claude-code-starter-kit/main/scripts/setup.sh | bash

# Windows
irm https://raw.githubusercontent.com/LynnJY/claude-code-starter-kit/main/scripts/setup.ps1 | iex
```

### 方式二：手动配置（3步）

```bash
# 1. 复制模板
cp templates/CLAUDE.md your-project/
cp templates/.claudeignore your-project/
mkdir -p your-project/docs && cp templates/progress.md your-project/docs/

# 2. 编辑 CLAUDE.md 填入项目信息

# 3. 安装 Superpowers
# /plugin marketplace add obra/superpowers-marketplace
# /plugin install superpowers@superpowers-marketplace
```

## 文档

| 文档 | 说明 | 优先级 |
|------|------|--------|
| [快速开始](docs/01-quick-start.md) | 5分钟配置 | ⭐⭐⭐ |
| [CLAUDE.md 指南](docs/02-claude-md-guide.md) | 核心配置 | ⭐⭐⭐ |
| [Skills 和 MCP](docs/03-skills-and-mcp.md) | 工具集成 | ⭐⭐ |
| [上下文管理](docs/04-context-management.md) | Token 优化 | ⭐⭐⭐ |
| [工作流模式](docs/05-workflow-patterns.md) | 工作流程 | ⭐⭐ |
| [Agent Teams](docs/06-agent-teams-strategy.md) | 多 Agent | ⭐ |
| [常见坑](docs/07-common-pitfalls.md) | 避坑指南 | ⭐⭐⭐ |
| [Windows 指南](docs/08-windows-guide.md) | Windows 专项 | ⭐⭐ |

## 核心理念

1. **精简配置** - CLAUDE.md < 80行
2. **按需加载** - 领域知识放 .claude/rules/
3. **外部记忆** - 用文件做持久化
4. **小步快跑** - 频繁 /compact 或 /clear
5. **脚本替代承诺** - 用监控脚本替代"稍后汇报"

## 独特价值

| 对比 | 官方文档 | awesome-claude | Superpowers | 本项目 |
|------|---------|---------------|-------------|--------|
| 配置模板 | ❌ | ❌ | ❌ | ✅ |
| 上下文管理 | ❌ | ❌ | ❌ | ✅ |
| 常见坑总结 | ❌ | ❌ | ❌ | ✅ |
| 真实案例 | ❌ | ❌ | ❌ | ✅ |
| 一键脚本 | ❌ | ❌ | ❌ | ✅ |

## 案例

- [JS 漏洞审计系统](examples/js-audit-system/) - 完整真实配置
  - CLAUDE.md + progress.md
  - .claude/rules/ - 6个领域规则
  - .claude/commands/ - 5个自定义命令
  - .claude/skills/ - 自定义技能
  - .claude/agents/ - 自定义 agent
  - .claude/settings/ - MCP 配置

## 内容来源

- Anthropic 官方文档
- Reddit r/ClaudeAI 和 r/ClaudeCode 社区
- GitHub 开源项目（Superpowers 等）
- 作者在 JS 漏洞审计系统项目中的实战经验

## License

MIT
