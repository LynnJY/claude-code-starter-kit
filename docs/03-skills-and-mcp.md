# Skills 和 MCP 工具

## Superpowers 插件

### 安装
```bash
/plugin marketplace add obra/superpowers-marketplace
/plugin install superpowers@superpowers-marketplace
```

### 核心 Skills

| Skill | 用途 | 调用方式 |
|-------|------|---------|
| brainstorming | 头脑风暴 | /brainstorming |
| planning | 任务规划 | /planning |
| subagent-driven-development | 子任务驱动开发 | /subagent-driven-development |

### 工作流
```
/brainstorming → /planning → /subagent-driven-development
```

## MCP 工具

### sequential-thinking

**用途**：深度思考复杂问题

**使用场景**：
- 架构设计
- 复杂问题分析
- 多方案对比

**调用**：
```markdown
请使用 sequential-thinking 分析...
```

### memory-bank

**用途**：持久化记忆存储

**使用场景**：
- 重要决策记录
- 经验教训总结
- 跨会话知识保留

**操作**：
```bash
# 写入
memory-bank write project-name key "content"

# 读取
memory-bank read project-name key
```

### context7

**用途**：查询最新库文档

**使用场景**：
- 需要最新 API 文档
- 库版本更新
- 代码示例查询

**调用**：
```markdown
使用 context7 查询 React 18 新特性
```

## 配置

### MCP 配置文件位置
- 用户级：`~/.claude/settings/mcp.json`
- 工作区级：`.claude/settings/mcp.json`

### 示例配置
```json
{
  "mcpServers": {
    "memory-bank": {
      "command": "uvx",
      "args": ["memory-bank-mcp"],
      "disabled": false
    }
  }
}
```

## Windows 注意事项

MCP 工具需要 `cmd /c` 包装器，详见 [Windows 指南](08-windows-guide.md)
