# Agent Teams 策略

## 使用原则

**90% 单 Agent + 10% Teams**

| 场景 | 使用 | 原因 |
|------|------|------|
| 常规开发 | 单 Agent | 简单、高效 |
| 并行任务 | Teams | 加速、分工 |
| 独立模块 | Teams | 隔离、专注 |

## 何时使用 Teams

### 适用场景
- 前后端并行开发
- 多个独立功能同时开发
- 需要不同专业领域知识

### 不适用场景
- 单一功能开发
- 任务间有强依赖
- 简单任务

## Teams 配置

### 创建 Team
```bash
/team create team-name
```

### 添加成员
```bash
/team add agent-name --role role-name
```

### 分配任务
```bash
/team assign task-id agent-name
```

## 角色定义

| 角色 | 职责 | 工具权限 |
|------|------|---------|
| Leader | 协调、决策 | 全部 |
| Developer | 代码实现 | 读写文件、执行命令 |
| Reviewer | 代码审查 | 只读文件 |
| Tester | 测试验证 | 读写测试文件、执行测试 |

## 通信模式

### 同步通信
```bash
/team broadcast "消息内容"
```

### 异步通信
- 通过共享文件（docs/progress.md）
- 通过 git commit 消息

## 成本考虑

| 模式 | Token 消耗 | 适用场景 |
|------|-----------|---------|
| 单 Agent | 1x | 常规任务 |
| 2 Agent Team | 2-3x | 并行任务 |
| 3+ Agent Team | 3-5x | 复杂项目 |

## 最佳实践

1. **明确分工**：每个 Agent 职责清晰
2. **减少通信**：通过文件共享状态
3. **及时解散**：任务完成立即解散 Team
4. **优先单 Agent**：能用单 Agent 就不用 Teams
