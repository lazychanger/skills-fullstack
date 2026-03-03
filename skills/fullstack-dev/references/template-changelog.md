# 变更日志模板

**Frontmatter**：遵循 `yaml-frontmatter-standard.md`，`phase: "changelog"`, `title: "{year} 变更日志"`

## 正文结构

```markdown
# {year} 变更日志

## [{YYYY-MM-DD}] {feature-id} - {需求标题}

**类型**：feat / fix / refactor / perf / docs / chore
**涉及模块**：{module-1}, {module-2}

### 变更摘要

- {变更点 1}
- {变更点 2}

### API 变更（若有）

| 操作 | 路径 | 说明 |
|------|------|------|
| 新增 | POST /api/xxx | {description} |
| 修改 | GET /api/xxx | {description} |

### 数据库迁移（若有）

- {migration_description}

### Breaking Changes（若有）

- {breaking_change_description}
```

## 填写规范

- 最新的变更在最上面（倒序）
- 每个条目关联一个 feature-id
- API 变更和数据库迁移必须标注（若有）
- Breaking Changes 单独列出，便于快速识别
