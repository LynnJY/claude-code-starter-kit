# Windows 指南

## MCP 工具配置

### 问题
Windows 上 MCP 工具无法直接运行

### 原因
Windows 需要 `cmd /c` 包装器

### 解决方案

**错误配置**：
```json
{
  "mcpServers": {
    "memory-bank": {
      "command": "uvx",
      "args": ["memory-bank-mcp"]
    }
  }
}
```

**正确配置**：
```json
{
  "mcpServers": {
    "memory-bank": {
      "command": "cmd",
      "args": ["/c", "uvx", "memory-bank-mcp"]
    }
  }
}
```

## 路径问题

| 场景 | Linux/Mac | Windows |
|------|-----------|---------|
| 用户目录 | `~/.claude/` | `C:\Users\用户名\.claude\` |
| 路径分隔符 | `/` | `\` 或 `/`（都支持） |
| 环境变量 | `$HOME` | `%USERPROFILE%` |

## Shell 差异

### Bash vs PowerShell

| 操作 | Bash | PowerShell |
|------|------|-----------|
| 列出文件 | `ls -la` | `Get-ChildItem` 或 `ls` |
| 删除文件 | `rm file` | `Remove-Item file` 或 `rm` |
| 查看文件 | `cat file` | `Get-Content file` 或 `cat` |
| 环境变量 | `$VAR` | `$env:VAR` |

### 推荐
使用 Git Bash 或 WSL 获得一致的 Bash 体验

## 安装脚本

使用 PowerShell 脚本：
```powershell
irm https://raw.githubusercontent.com/LynnJY/claude-code-starter-kit/main/scripts/setup.ps1 | iex
```

## 常见问题

### 1. uvx 未找到
```powershell
# 安装 uv
pip install uv
```

### 2. 权限问题
```powershell
# 以管理员身份运行 PowerShell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 3. 路径空格
```bash
# 使用引号
cd "C:\Program Files\Project"
```
