# /project:go - 万能启动命令

## 可用工具
- **sequential-thinking**: 复杂决策和架构设计
- **context7**: 查询第三方库最新文档
- **memory-bank**: 加载/保存项目上下文
- **谷歌搜索**: 查资料、论文、技术方案

## 启动流程

1. **读取项目状态**
   - 读取 CLAUDE.md 了解项目概况
   - 读取 docs/progress.md 判断当前阶段

2. **加载上下文**
   - 使用 memory-bank 加载项目记忆
   - 了解最近的工作和决策

3. **判断任务类型**
   - 复杂开发任务 → 遵循 Superpowers 工作流
     * `/plugin brainstorming` 细化需求
     * `/plugin writing-plans` 拆分任务
     * `/plugin subagent-driven-development` 实现+审查
   - 论文相关 → 使用 cnki-skills + docx-format
   - 前端任务 → 使用 ant-design-skill
   - 简单修改 → 直接执行

4. **执行任务**
   $ARGUMENTS
