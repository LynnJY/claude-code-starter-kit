# JS 漏洞审计系统

基于 H-CPG + Graph Transformer + GNN-LLM 的 JavaScript 静态代码漏洞检测系统（毕业论文项目）

## 技术栈
- Python 3.10 (conda env: `js-audit-2`)
- PyTorch 2.0.1+cu118, PyG 2.7.0
- Joern 2.0.262 (WSL), CodeBERT
- 2×NVIDIA TITAN V (12GB)

## 项目结构
```
src/
  analysis/      # 漏洞分析
  data_processing/  # CPG处理
  llm/          # LLM协同
  models/       # GNN模型
  training/     # 训练逻辑
scripts/        # 数据生成、训练、推理脚本
configs/        # hyperparameters.yaml
docs/           # 论文、实验报告
data/           # 数据集（不要读取完整文件）
```

## 工作流规则

**IMPORTANT: 复杂开发任务必须遵循 Superpowers 工作流：**
1. `/plugin brainstorming` - 头脑风暴细化需求
2. `/plugin writing-plans` - 拆分任务为小步骤
3. `/plugin subagent-driven-development` - 子代理实现 + 两阶段审查
4. 简单修改可直接做，不需要全流程
5. 仔细思考后决定是独立完成还是子智能体还是teams，依据agent-teams-strategy.md

**IMPORTANT: 每完成功能模块：**
```bash
git add . && git commit -m "描述"
# 更新 docs/progress.md
git push  # 使用 clash 代理 localhost:7890
```

## 模型策略
- **Opus**: 架构设计、论文审查、复杂推理
- **Haiku**: 文件读取、格式检查、简单查询
- 无 Sonnet 服务

## 工具使用指引

**MCP 工具：**
- `sequential-thinking`: 架构决策、复杂问题分解时使用
- `memory-bank`: 会话开始加载上下文，重要决策后保存
- `context7`: 编码时查 PyTorch/PyG/Joern 等库最新 API
- `谷歌搜索`: 查技术方案、论文资料

**Skills：**
- `Superpowers`: 复杂开发的核心工作流（见上）
- `cnki-skills`: 论文写作时搜索知网文献
- `ant-design-skill`: 前端页面开发
- `docx-format`: 修改论文 Word 格式

## 硬性规则

**IMPORTANT:**
- 不读取 `data/` 下完整数据文件（节省 tokens）
- 三次循环未解决主动向用户确认
- 避免过度工程化，只写必需代码
- 代码注释用中文
- 汇报给用户使用中文
- 上下文 >50% 时执行 `/compact`
- 切换任务时执行 `/clear`
- 一切时间和时间戳以北京时间为主
- 提出一定时间后检查任务等汇报后，一定要记住且及时完成且汇报

## 快速启动
- `/project:go` - 万能启动命令
- `/project:plan` - 规划任务
- `/project:dev` - 开发模式
- `/project:thesis` - 论文模式
- `/project:review` - 代码审查

## 上下文管理规则（IMPORTANT）

### Claude 的职责：
1. 首先阅读docs/progress.md（不需要用户提醒）
2. 每完成一个新的任务阶段 → 必须立刻更新 docs/progress.md（不需要用户提醒）
3. 每个重要决策 → 立刻保存到 memory-bank（不需要用户提醒）
4. 完成子任务后 → 在回复末尾加上提醒：「✅ 子任务完成。建议 /compact」
5. 连续对话超过 5 轮 → 在回复末尾加上提醒：「⚠️ 对话较长，建议 /compact」
6. 任务方向切换时 → 提醒：「🔄 任务切换，建议 /clear 开新会话」

### 用户的职责：
- /compact 和 /clear 需要用户手动执行
- 建议每 3-4 轮对话 compact 一次
- compact 时附加指令：/compact 只保留任务目标、已完成项、下一步、关键问题。
