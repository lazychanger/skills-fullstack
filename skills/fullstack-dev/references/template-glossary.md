# Business Glossary Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "requirement"` and `title: "Business Glossary"`

## Body Structure

```markdown
# Business Glossary

| Term | English | Definition | Code entity | Module |
|------|------|------|---------|---------|
| {term_in_native_language} | {english_term} | {business_definition} | {ClassName / table_name} | {module-id} |

## Detailed Terms (for complex terms)

### {term}

**Definition**: {detailed business definition}
**Code entity**: `{package}.{ClassName}`
**Database table**: `{table_name}`
**Module**: {module-id}
**Related terms**: {related_terms}
**Notes**: {notes}
```

## Filling Guidelines

- Sort glossary alphabetically/by romanization
- When adding a term, check for conflicts or duplicates with existing entries
- Code naming should align with glossary terms
