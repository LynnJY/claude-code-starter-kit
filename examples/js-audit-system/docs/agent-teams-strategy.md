ultrathink

请仔细阅读、理解并记住以下内容。这是基于大量社区实战经验总结的 Claude Code Agent Teams 使用原则和本项目的工作策略。请将关键规则保存到 memory-bank，并在后续所有工作中严格遵循。

---

# Claude Code Agent Teams 实战原则与本项目工作策略

## 一、Agent Teams 的本质认知

Agent Teams 不是"人越多越好"的人海战术。每个 teammate 是一个独立的 Claude 实例，拥有独立的上下文窗口，独立消耗 tokens。3 个 agent = 3 倍 token 成本。因此 Agent Teams 是一把手术刀，不是锤子——只在真正需要并行时使用。

核心判断标准：只有当"并行节省的时间 > 2 倍 token 成本增加"时，Agent Teams 才值得开。

## 二、什么时候用什么工具

### 单 Agent（90% 的时间）

- 日常编码、bug 修复、单模块开发
- 论文格式化、文献搜索
- 架构设计和深度规划（ultrathink + plan mode）
- 代码审查（单模块）

单 Agent 配合 Superpowers 的 subagent-driven-development，子代理在独立上下文中实现代码、主 agent 做审查——效果等同于 2 人团队但只花一半 tokens。大多数任务用这个就够了。

### Agent Teams（10% 的时间，大任务才开）

- 代码大重构且可以按目录拆分给不同 agent 并行
- 代码和论文需要同时赶进度
- 多视角全面审查（安全审计 + 架构审查 + 可复现性审查并行）

### 绝对不要用 Agent Teams 的场景

- 顺序依赖的任务（B 依赖 A 的输出）
- 多个 agent 需要编辑同一个文件（会覆盖冲突）
- 一次性短任务（格式化、单个 bug、查资料）
- Agent 之间需要频繁通信协调的任务

## 三、Agent Teams 的五条铁律

### 铁律 1：先 Plan 再开团，绝不跳过

Plan mode 大约消耗 ~10k tokens。一个走偏方向的团队消耗 500k+。

正确流程：

1. 单 agent + ultrathink 做详细规划
2. 输出计划到 docs/plans/ 目录
3. 人工审阅计划
4. 确认后才 spawn teammates 执行

### 铁律 2：文件所有权是第一规则

两个 teammate 编辑同一个文件会导致覆盖。这是实现类任务中最重要的规则。

每个 teammate 的 spawn prompt 必须明确：

- 你只能修改哪些目录/文件
- 你不得触碰哪些目录/文件
- 你的输出文件是什么

### 铁律 3：Team Lead 必须用 Delegate Mode

开团后立即 Shift+Tab 进入 delegate mode。Lead 只做协调、审查、任务分配，不直接写代码。没有 delegate mode，lead 会抢 teammates 的活，造成权责混乱和上下文污染。

### 铁律 4：Spawn Prompt 必须给足上下文

Teammates 以空白对话起步，不继承 Lead 的对话历史。在 spawn prompt 中必须包含：

- 项目背景（一句话）
- 具体任务目标
- 文件所有权边界
- 技术规范和约束
- 需要遵循的工作流（如 Superpowers）
- 完成标准（什么算做完了）

在上下文上吝啬是 teammate 产出平庸成果的头号原因。

### 铁律 5：主动监控，不要放养

用 Ctrl+T 检查进度。让团队无人看管太久会增加浪费风险。Lead 协调，但人类做战略决策：何时重新引导、何时 spawn 替代者、何时关闭卡住的 teammate。

## 四、本项目的团队策略

### 本项目不使用固定编制的常驻团队

原因：

1. 代码任务和论文任务是完全独立的两条线，不需要互相通信——这种场景子代理就够了，不需要 Agent Teams 的通信能力
2. 论文格式化是一次性短任务，不需要长时间运行的 agent
3. 所有 teammates 必须跑同一模型（Opus），无法给论文 agent 分配更便宜的 Haiku

### 本项目按需组队的三种阵型

阵型 A——代码大重构（按目录拆分）：

- Lead（delegate mode）：协调 + 审查
- Teammate 1：负责 src/cpg/ + src/ast/ + src/cfg/ + src/dataflow/（H-CPG 构建）
- Teammate 2：负责 src/model/ + src/train/ + src/gnn/（GNN 模型）
- 严格的文件所有权边界，互不触碰对方目录

阵型 B——赶进度（代码 + 论文并行）：

- Lead（delegate mode）：协调 + 审查
- Teammate 1：代码实现（src/**）
- Teammate 2：论文写作/格式化（docs/** + *.docx）
- 两个 teammate 完全独立，无需通信

阵型 C——全面审查（多视角并行）：

- Lead（delegate mode）：综合审查报告
- Teammate 1：安全审计视角
- Teammate 2：架构合理性视角
- Teammate 3：论文可复现性视角

### 日常模式（不开 Teams）的标准工作流

1. 开新会话 → 读 CLAUDE.md + docs/progress.md + memory-bank
2. 复杂任务 → Superpowers 流程（brainstorm → plan → subagent-implement → review）
3. 简单任务 → 直接做
4. 上下文 50% → /compact
5. 切换任务 → /clear
6. 结束工作 → 更新 docs/progress.md + 保存 memory-bank + git commit

## 五、会话交接的黄金标准

### 结束会话时必须做的三件事

1. 更新 docs/progress.md（当前阶段、完成了什么、下一步是什么）
2. 保存关键上下文到 memory-bank（架构决策、踩过的坑、重要发现）
3. 如果任务未完成，写 HANDOFF.md 包含：
    - 目标是什么
    - 尝试了什么
    - 什么成功了
    - 什么失败了
    - 下一步具体做什么

### 新会话接续时的标准流程

1. 读 CLAUDE.md → docs/progress.md → HANDOFF.md（或 docs/plans/）
2. 从 memory-bank 加载上下文
3. 看 git log --oneline -20 了解最近变更
4. 用子代理扫描 src/ 目录结构（不读内容）
5. 向用户汇报理解，等确认后再行动

绝不要跳过汇报直接编码。全新上下文的 agent 对项目的理解可能有偏差，必须先校准。

## 六、Token 节省的核心策略

1. 精简的 CLAUDE.md（< 80 行）：3 个 agent 都读，精简 = 省 3 倍
2. .claudeignore 排除数据文件：每个 agent 都受益
3. 子代理替代全流程 Teams：大多数并行需求子代理就够了
4. 先 Plan 后 Team：plan 花 10k tokens，走偏的团队花 500k+
5. 明确文件所有权：避免 agent 探索不属于它的目录
6. 阶段之间清理上下文：前一阶段的陈旧上下文会污染下一阶段
7. 50% 上下文时 /compact：不要等到 90% 被动触发

## 七、常见陷阱

1. "更多 agent = 更快"——错。协调开销随 agent 数量超线性增长
2. "让 agent 自己探索代码库"——错。探索消耗巨量 tokens，应该在 spawn prompt 中直接告诉它文件位置
3. "开着 ultrathink 跑两小时"——错。上下文扭曲到 agent 记不住自己做了什么。ultrathink 只用于关键决策点
4. "纠正再纠正"——错。两次纠正失败后 /clear，写更好的初始提示词
5. "Agent Teams 常驻开着"——错。任务完成立刻关闭 teammates，释放成本

---

请确认你已理解以上所有内容，将核心规则保存到 memory-bank，然后简要复述本项目的团队策略和日常工作流。