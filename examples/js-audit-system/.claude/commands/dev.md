# /project:dev - 开发专用命令

遵循 Superpowers 完整开发工作流。

## 开发流程

1. **需求细化**
   - `/plugin brainstorming` 头脑风暴
   - 识别关键需求和边界条件

2. **任务规划**
   - `/plugin writing-plans` 拆分为小步骤
   - 每步骤 < 50 行代码

3. **子代理实现**
   - `/plugin subagent-driven-development`
   - 子代理使用 Haiku 模型（节省 tokens）
   - 并行实现多个独立模块

4. **查询文档**
   - 使用 context7 查 PyTorch/PyG/Joern API
   - 确保使用最新版本的 API

5. **架构决策**
   - 重要决策使用 sequential-thinking
   - 记录决策理由

6. **完成后操作**
   - git commit -m "描述"
   - 更新 docs/progress.md
   - 保存到 memory-bank
   - git push（使用 clash 代理）

$ARGUMENTS
