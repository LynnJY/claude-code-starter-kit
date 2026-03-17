---
paths:
  - "src/cpg/**"
  - "src/ast/**"
  - "src/cfg/**"
  - "src/dataflow/**"
  - "src/data_processing/**"
---

# H-CPG 构建审查规则

## 核心要求

**AST 正确性：**
- 必须完整解析 JS 语法（ES6+）
- 处理闭包、箭头函数、async/await
- 保留作用域信息

**结构化 CFG（非线性近似）：**
- 分支节点必须有明确的 true/false 边
- 循环必须有 back-edge
- try-catch-finally 必须有异常边
- 函数调用必须有 call/return 边

**作用域感知 DataFlow：**
- 定义-使用链必须考虑作用域
- 闭包变量捕获必须正确
- this 绑定必须准确

**Source/Sink 判定：**
- Source: req.query, req.body, req.params, process.env
- Sink: eval(), exec(), res.send(), db.query(), fs.readFile()
- 必须严谨，避免误报

**异构边构建：**
- AST_EDGE, CFG_EDGE, DATAFLOW_EDGE, CALL_EDGE
- 每种边必须有明确语义

## JS 特有陷阱
- 闭包作用域（变量捕获）
- 动态 this 绑定
- Prototype 链污染
- 异步回调的控制流

## 编码时使用 context7 查询
- PyG 图构建 API
- Joern CPG 解析方法
