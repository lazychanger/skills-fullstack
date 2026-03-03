# Third‑Party Integration Notes Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "design"` and `title: "Third-Party Integration Notes"`.

## Body Structure

```markdown
# Third-Party Integration Notes

## {Service Name}

**Purpose**: {role of this service in the project}
**Onboarded**: {YYYY-MM-DD}
**Associated Module**: {module-id}

### Integration Details

| Item | Value |
|------|-------|
| Official docs | {url} |
| SDK/Package | {package} |
| SDK version | {version} |
| Auth method | API Key / OAuth2 / ... |
| Environment variable | {VAR_NAME} |

### API Endpoints

| Environment | Base URL |
|-------------|----------|
| Development | {dev_url} |
| Production | {prod_url} |

### Usage Pattern

{entry point files and key call patterns}

### Limits & Notes

- Rate limit: {rate_limit}
- Timeout settings: {timeout}
- Known gotchas: {known_issues}

### Billing

{Billing model and estimated cost, if applicable}
```

## Filling Guidelines

- Create a separate section for each third‑party service
- Do not record actual credentials; only mention environment variable names
- Known gotchas are the most important part—document them thoroughly
