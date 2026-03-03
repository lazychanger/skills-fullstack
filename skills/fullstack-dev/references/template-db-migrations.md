# Database Migration Log Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "design"` and `title: "Database Migration Log"`

## Body Structure

```markdown
# Database Migration Log

Record all schema changes in reverse chronological order.

## {YYYY-MM-DD} - {change title}

**Associated feature**: {feature-id}
**Change type**: add table / modify table / drop table / add column / modify column / add index / ...

### Migration SQL

\`\`\`sql
-- forward migration
{forward_migration_sql}
\`\`\`

### Rollback SQL

\`\`\`sql
-- rollback migration
{rollback_migration_sql}
\`\`\`

### Impact Notes

- Tables affected: {tables}
- Data impact: {data_impact}
- Notes: {notes}
```

## Filling Guidelines

- Append a new dated section for each schema change
- Latest change appears at the top (reverse order)
- Rollback SQL must be included
- For large-table changes, note estimated execution time and lock impact
