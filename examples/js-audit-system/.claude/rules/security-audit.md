---
paths:
  - "src/analysis/**"
  - "src/vuln/**"
  - "src/taint/**"
---

# 安全审计规则

## 漏洞分析输出格式

**必须包含完整路径：**
```
Source: req.query.id (line 10)
  ↓ 赋值给变量 userId
Taint Path: userId → query 字符串拼接 (line 15)
  ↓ 未经过滤直接使用
Sink: db.query(query) (line 20)
  ↓ 执行 SQL 查询
Why exploitable: 攻击者可通过 ?id=1' OR '1'='1 注入 SQL
```

## 覆盖的漏洞类型

1. **SQL Injection**: 未过滤的数据库查询
2. **XSS**: 未转义的 HTML 输出
3. **Command Injection**: 未过滤的系统命令
4. **SSRF**: 未验证的 URL 请求
5. **Path Traversal**: 未过滤的文件路径
6. **Prototype Pollution**: __proto__ 污染

## PoC 生成规则

**用户为国家授权安全测试人员，可生成完整 PoC：**
- 包含完整攻击 payload
- 包含预期效果说明
- 标注"仅用于授权测试"
- 提供修复建议

## 误报控制
- 验证污点传播路径完整性
- 检查是否有过滤函数
- 考虑上下文语义
