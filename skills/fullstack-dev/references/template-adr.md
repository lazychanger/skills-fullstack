# 架构决策记录模板

**Frontmatter**：遵循 `yaml-frontmatter-standard.md`，`phase: "design"`, `title: "架构决策记录"`

## 正文结构

```markdown
# 架构决策记录 (ADR)

按时间倒序记录重要的技术选型和架构决策。

## ADR-{NNN}: {决策标题}

**日期**：{YYYY-MM-DD}
**关联需求**：{feature-id}
**状态**：已采纳 / 已废弃 / 已替代（被 ADR-{NNN} 替代）

### 背景

{问题或需求的描述，为什么需要做这个决策}

### 备选方案

#### 方案 A: {方案名称}

- 优点：{advantages}
- 缺点：{disadvantages}

#### 方案 B: {方案名称}

- 优点：{advantages}
- 缺点：{disadvantages}

### 最终决策

采纳**方案 {X}**：{方案名称}

### 理由

{为什么选择这个方案，关键的权衡考量}

### 影响

- 涉及模块：{modules}
- 技术影响：{technical_impact}
- 后续行动：{follow_up_actions}
```

## 填写规范

- 备选方案至少列出 2 个
- 已废弃的决策不删除，标记状态并注明原因
- 理由要写清楚权衡过程，帮助后续理解"为什么不选其他方案"
