# Code Review Report Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "review"` and `title: "{requirement title} - Code Review"`.

## Body Structure

```markdown
# {requirement title} - Code Review

## Review Scope

- Files changed: {n}
- Lines added: {n}
- Lines modified: {n}
- Lines deleted: {n}

## Summary of Findings

| Level | Count | Fixed | Pending |
|-------|-------|-------|---------|
| Critical | {n} | {n} | {n} |
| Warning | {n} | {n} | {n} |
| Info | {n} | {n} | {n} |

## Issue List

### Critical (must fix)

#### CR-{001}: {issue title}

- **File**: {file_path}:{line}
- **Description**: {description}
- **Fix**: {fix}
- **Status**: fixed / pending

### Warning (should fix)

#### WR-{001}: {issue title}

- **File**: {file_path}:{line}
- **Description**: {description}
- **Suggestion**: {suggestion}
- **Status**: fixed / move to tech-debt

### Info (optional improvement)

#### IF-{001}: {issue title}

- **File**: {file_path}:{line}
- **Description**: {description}

## Dimension Scores

| Dimension | Score | Notes |
|-----------|-------|-------|
| Correctness | {1-5} | {note} |
| Security | {1-5} | {note} |
| Readability | {1-5} | {note} |
| Maintainability | {1-5} | {note} |
| Performance | {1-5} | {note} |
| Consistency | {1-5} | {note} |
| Design compliance | {1-5} | {note} |
```
