# YAML Frontmatter Standard

All Markdown files produced by fullstack-dev must begin with standardized YAML frontmatter.

## Required Fields

| Field | Type | Description | Example |
|-------|------|-------------|---------|
| title | string | Document title | "User Authentication Module Design" |
| feature | string | Associated requirement identifier | "20260303-user-auth" |
| version | string | Document version (semantic) | "1.0.0" |
| created | string | Creation date (ISO 8601) | "2026-03-03" |
| updated | string | Last updated date | "2026-03-03" |
| author | string | Author identifier | "agent:fullstack-dev" |
| status | enum | Document status | draft / active / deprecated |
| phase | enum | Associated phase | see enum values below |

## phase Enum Values

- `project-init` — Phase 0 project initialization output
- `context` — Phase 1 context loading (typically no output files)
- `requirement` — Phase 2 requirement analysis output
- `design` — Phase 3 technical design output
- `implementation` — Phase 4 documentation updates during coding implementation
- `testing` — Phase 5 testing output
- `review` — Phase 6 code review output
- `changelog` — Phase 7 change log output
- `maintenance` — Phase 8 documentation maintenance updates

## status State Transitions

- `draft` -> `active`: after review and approval
- `active` -> `deprecated`: when feature is retired or replaced
- Documents marked `deprecated` are retained but no longer updated

## Versioning Rules

Use semantic versioning (SemVer):
- **major** (x.0.0): major rewrites of structure or content
- **minor** (0.x.0): added sections or significant content updates
- **patch** (0.0.x): corrections or minor updates

For global documents (e.g., data-model.md), the `feature` field records the requirement associated with the most recent update.

## Example

```yaml
---
title: "User Authentication Module"
feature: "20260303-user-auth"
version: "1.2.0"
created: "2026-03-01"
updated: "2026-03-03"
author: "agent:fullstack-dev"
status: active
phase: design
---
```

## Validation Rules

lint-skill.sh frontmatter validation checks:
1. File begins with `---`
2. All required fields are present and not empty
3. status value is one of [draft, active, deprecated]
4. phase value is one of the enums above
5. created/updated formats match YYYY-MM-DD
6. version format matches x.y.z
