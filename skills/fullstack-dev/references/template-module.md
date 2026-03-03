# 模块描述文档模板

**Frontmatter**：遵循 `yaml-frontmatter-standard.md`，`phase: "design"`, `title: "{module-name} 模块"`

## 正文结构

```markdown
# {module-name} 模块

## 概述

{模块的业务定位和核心职责，2-3 句话}

## 功能清单

| 功能 | 说明 | 状态 |
|------|------|------|
| {feature} | {description} | 已实现 / 规划中 |

## 依赖声明

### 上游依赖（本模块依赖的）

| 模块 | 调用方式 | 场景 |
|------|---------|------|
| {module} | sync / async / DB | {scenario} |

### 下游依赖（依赖本模块的）

| 模块 | 调用方式 | 场景 |
|------|---------|------|
| {module} | sync / async / DB | {scenario} |

### 外部依赖

| 服务 | 用途 | 说明 |
|------|------|------|
| {service} | {purpose} | {notes} |

## API 概要

详细定义见 `{module-id}.openapi.yaml`。

| 方法 | 路径 | 说明 |
|------|------|------|
| {method} | {path} | {description} |

## 数据模型

涉及的核心实体：{entity-1}, {entity-2}
详见 [data-model.md](../data-model.md)

## 关键设计

{核心业务逻辑、算法、架构决策的简要说明}

## 变更历史

| 日期 | 需求 | 变更内容 |
|------|------|---------|
| {date} | {feature-id} | {change} |
```
