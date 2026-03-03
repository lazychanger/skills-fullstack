# Common Conventions Document Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "design"` and `title: "Common Conventions"`.

## Body Structure

```markdown
# Common Conventions

## Unified Pagination Parameters

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| page | int | 1 | Page number (starting from 1) |
| page_size | int | 20 | Items per page (max 100) |

Corresponding OpenAPI definitions live in `parameters.openapi.yaml`.

## Unified List Response

```json
{
  "code": 0,
  "message": "success",
  "data": {
    "list": [],
    "total": 0,
    "page": 1,
    "page_size": 20,
    "columns": [
      {"key": "id", "title": "ID", "width": 80}
    ]
  }
}
```

- The `columns` field provides frontend table header definitions
- See `schemas.openapi.yaml` for the corresponding `ListResponse` schema

## Unified Error Response

```json
{
  "code": {error_code},
  "message": "{error_message}",
  "details": {}
}
```

## Error Code Guidelines

| Range | Description |
|-------|-------------|
| 0 | Success |
| 1000-1999 | Common errors (parameter errors, permission denied, etc.) |
| 2000-2999 | Business errors (segmented by module) |

## Naming Conventions

| Scenario | Convention | Example |
|----------|------------|---------|
| API path | /api/{module}/v{n}/{resource} | /api/user/v1/users |
| Resource names | plural form | users, orders |

## Change Log

| Date | Feature | Changes |
|------|---------|---------|
| {date} | {feature-id} | {change} |
```
