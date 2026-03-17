# 快速开始

## 安装

### 方式一：一键脚本
```bash
# Linux/Mac
curl -fsSL https://raw.githubusercontent.com/LynnJY/claude-code-starter-kit/main/scripts/setup.sh | bash

# Windows
irm https://raw.githubusercontent.com/LynnJY/claude-code-starter-kit/main/scripts/setup.ps1 | iex
```

### 方式二：手动配置
```bash
# 1. 复制模板
cp templates/CLAUDE.md your-project/
cp templates/.claudeignore your-project/
mkdir -p your-project/docs
cp templates/progress.md your-project/docs/

# 2. 编辑 CLAUDE.md 填入项目信息

# 3. 开始使用
```

## 核心文件说明

| 文件 | 用途 | 是否必需 |
|------|------|---------|
| CLAUDE.md | 项目配置，自动加载 | 必需 |
| .claudeignore | 排除文件，节省 Token | 推荐 |
| docs/progress.md | 详细进度记录 | 推荐 |
| .claude/rules/ | 领域知识，按需加载 | 可选 |

## 首次配置

编辑 CLAUDE.md，填入：
- 项目名称和概述
- 技术栈
- 项目结构
- 工作流规则

## 验证安装

```bash
# 检查文件
ls -la CLAUDE.md .claudeignore docs/progress.md

# 启动 Claude Code
# 发送消息测试
```

## 下一步

- 阅读 [CLAUDE.md 指南](02-claude-md-guide.md)
- 了解 [上下文管理](04-context-management.md)
- 查看 [常见坑](07-common-pitfalls.md)
