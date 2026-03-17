# [项目名称]

## 当前状态（由 Claude 每次子任务完成后更新此区块）
- **阶段**：[初始化/开发中/测试中/部署中]
- **版本**：[v0.1.0]
- **上次完成**：[最近完成的事项]
- **下一步**：[下一步计划]
- **阻塞问题**：[无/具体问题]

## 项目概述
[一句话描述项目]

## 技术栈
- **语言**：[Python/JavaScript/Java]
- **框架**：[React/Django/Spring]
- **数据库**：[PostgreSQL/MongoDB]

## 项目结构
```
项目根目录/
├── src/      # 源代码
├── tests/    # 测试
└── docs/     # 文档
```

## 工作流规则（IMPORTANT）
- 复杂任务：头脑风暴 → 计划 → 实现 → 审查
- 简单任务：直接执行
- 每完成功能：git commit → 更新"当前状态" → 更新 docs/progress.md

## 模型策略
- **Opus**：架构设计、复杂推理
- **Haiku**：文件读取、简单查询

## 硬性规则（IMPORTANT）
- 不读取大型数据文件
- 三次循环未解决主动确认
- 避免过度工程化

## 时间感知规则（CRITICAL）
- 你没有定时器，不要说"X分钟后汇报"
- 你没有时钟，需要时间时执行：`python -c "import datetime; print(datetime.datetime.now())"`
- 永远不要自行停止用户启动的进程

## 长时间任务规则（IMPORTANT）
- 脚本输出必须带时间戳
- 长时间任务必须包含心跳输出（每60秒）
- 启动后告知用户查看进度的命令

## 上下文管理规则（IMPORTANT）
### Claude 的职责：
- 完成子任务 → 更新"当前状态" + docs/progress.md
- 重要决策 → 保存 memory-bank
- 完成后提醒：「✅ 建议 /compact 或 /clear」

### 用户的职责：
- /compact 和 /clear 需手动执行
- 推荐：/clear + 读交接文件（比 /compact 更省）
- /compact 时附加：只保留任务目标、已完成项、下一步

## 进度更新规则（IMPORTANT）
每完成子任务同时更新两处：
1. 本文件"当前状态"区块（5行以内）
2. docs/progress.md（详细记录）
