# 常见坑

## 1. 虚假未来承诺

### 问题
Claude 说"X分钟后汇报"、"稍后检查"

### 原因
Claude 没有定时器，无法主动执行未来操作

### 解决方案
用脚本替代承诺：
```python
import time
while True:
    # 执行任务
    print(f"{time.strftime('%H:%M:%S')} - 状态更新")
    time.sleep(60)
```

## 2. 时间感知错误

### 问题
Claude 不知道当前时间

### 原因
Claude 没有内置时钟

### 解决方案
```bash
# 获取当前时间
date

# Python
python -c "import datetime; print(datetime.datetime.now())"
```

## 3. 自动停止进程

### 问题
Claude 自动停止用户启动的进程

### 原因
误认为进程应该结束

### 解决方案
**硬性规则**：永远不要停止用户启动的进程

在 CLAUDE.md 中明确：
```markdown
## 硬性规则
- 永远不要自行停止用户启动的进程
```

## 4. 过度工程化

### 问题
添加未要求的功能、抽象、配置

### 原因
Claude 倾向于"完善"代码

### 解决方案
**硬性规则**：只做需求要求的

在 CLAUDE.md 中明确：
```markdown
## 硬性规则
- 避免过度工程化
- 只实现明确要求的功能
```

## 5. 修正循环

### 问题
同一错误重复尝试 3 次以上

### 原因
未识别根本问题

### 解决方案
**硬性规则**：三次未解决主动确认

在 CLAUDE.md 中明确：
```markdown
## 硬性规则
- 三次循环未解决主动确认
- 尝试不同方案而非重复相同操作
```

## 6. 昂贵的 compact

### 问题
频繁使用 /compact 导致高 Token 消耗

### 原因
/compact 本身消耗 Token

### 解决方案
优先使用 /clear：
```
/clear + 读取 CLAUDE.md + docs/progress.md
```

| 操作 | Token 消耗 | 节省 |
|------|-----------|------|
| /compact | 压缩过程消耗 | 30-40% |
| /clear + 读文件 | 只读文件消耗 | 100% |

## 7. progress.md 不自动加载

### 问题
progress.md 更新后 Claude 不知道

### 原因
progress.md 不会自动加载到上下文

### 解决方案
**进度更新规则**：同时更新两处
1. CLAUDE.md "当前状态"（自动加载）
2. docs/progress.md（按需读取）

## 总结表

| 坑 | 核心问题 | 解决方案 |
|----|---------|---------|
| 虚假未来承诺 | 无定时器 | 用脚本替代 |
| 时间感知错误 | 无时钟 | 执行 date 命令 |
| 自动停止进程 | 误判 | 硬性规则禁止 |
| 过度工程化 | 过度优化 | 只做需求要求的 |
| 修正循环 | 重复错误 | 三次未解决主动确认 |
| 昂贵的 compact | Token 浪费 | 优先 /clear |
| progress.md 不自动加载 | 不在上下文 | 同时更新 CLAUDE.md |
