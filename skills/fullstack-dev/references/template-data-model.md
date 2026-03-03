# Data Model Document Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "design"` and `title: "Data Model"`

## Body Structure

```markdown
# 数据模型

## ER Diagram

\`\`\`mermaid
erDiagram
    USER {
        int id PK
        string name
        string email UK
        datetime created_at
    }
    ORDER {
        int id PK
        int user_id FK
        decimal total
        string status
        datetime created_at
    }
    USER ||--o{ ORDER : "place order"
\`\`\`

## Entity Descriptions

### {EntityName}

| Field | Type | Constraints | Description |
|------|------|------|------|
| {field} | {type} | {constraint} | {description} |

**Business Rules**:
- {rule_1}
- {rule_2}

**Relationships**:
- {relationship_description}

## Change Log

| Date | Feature | Change Description |
|------|------|---------|
| {date} | {feature-id} | {change_description} |
```
