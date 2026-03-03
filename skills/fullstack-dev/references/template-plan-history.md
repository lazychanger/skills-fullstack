# 年度需求计划历史模板

**Frontmatter**：遵循 `yaml-frontmatter-standard.md`，`phase: "changelog"`, `title: "{year} 需求计划历史"`

## 正文结构

```markdown
# {year} 需求计划历史

## 需求列表

| Feature ID | 需求标题 | 优先级 | 提出日期 | 完成日期 | 预估工期 | 实际工期 | 状态 | 涉及模块 |
|------------|---------|--------|---------|---------|---------|---------|------|---------|
| {feature-id} | {title} | P0/P1/P2/P3 | {date} | {date} | {est} | {actual} | 已完成/进行中/已取消 | {modules} |

## 需求详情

### {feature-id}: {需求标题}

- **优先级**：P1
- **提出日期**：{date}
- **完成日期**：{date}
- **预估工期**：{est}
- **实际工期**：{actual}
- **排期依据**：{优先级与依赖分析}
- **状态**：已完成
- **涉及模块**：{module-1}, {module-2}
- **简述**：{一段话描述需求内容和实现结果}
- **关联文档**：
  - [任务文档](features/{feature-id}/task.md) — SOP: `sop-deliverables.md#SOP-1`
  - [需求文档](features/{feature-id}/requirement.md) — SOP: `sop-deliverables.md#SOP-2`
  - [设计文档](features/{feature-id}/design.md) — SOP: `sop-deliverables.md#SOP-3`
  - [测试报告](features/{feature-id}/test-report.md) — SOP: `sop-deliverables.md#SOP-4`
  - [审查报告](features/{feature-id}/review.md) — SOP: `sop-deliverables.md#SOP-5`
```

## 填写规范

- 最新的需求在最上面（表格和详情都是倒序）
- 多需求并行时按 P0 > P1 > P2 > P3 排序，同优先级按提出日期排序
- 每个需求都必须关联到 features/ 下的阶段性文档
- 已取消的需求也要保留记录，注明取消原因
