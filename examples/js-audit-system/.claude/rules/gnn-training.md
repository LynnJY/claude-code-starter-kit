---
paths:
  - "src/model/**"
  - "src/models/**"
  - "src/train/**"
  - "src/training/**"
  - "src/gnn/**"
---

# GNN 训练审查规则

## 模型架构要求

**必须使用 relation-aware attention：**
- 不同边类型有不同的注意力权重
- 使用 edge_type embedding
- 体现异构图优势

**避免信息泄漏：**
- 按项目划分数据集（不是随机划分）
- 验证集不能包含训练集项目的代码
- 测试集必须是全新项目

**类别不平衡处理：**
- 使用 Focal Loss（alpha, gamma 参数）
- 考虑过采样/欠采样
- 监控每类的 F1-score

## 实验设计要求

**必须包含 baseline：**
- 简化 CPG vs 真实 CPG
- BoW 特征 vs CodeBERT 特征
- GAT vs GraphTransformer

**必须包含消融实验：**
- 移除某类边的影响
- 移除 CodeBERT 的影响
- 移除污点分析的影响

## 训练监控
- 训练/验证准确率差距（过拟合检测）
- 每类 F1-score（类别不平衡检测）
- 混淆矩阵（误分类模式分析）

## 使用 context7 查询
- PyTorch DDP 分布式训练
- PyG 异构图模型 API
- Focal Loss 实现
