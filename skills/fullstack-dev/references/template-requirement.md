# Requirement Document Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "requirement"` and `title: "{requirement title}"`.

## Body Structure

```markdown
# {requirement title}

## Background

{Why is this feature needed? What is the business driver?}

## Goals

{What exactly should be implemented? Describe in 1–3 paragraphs.}

## Scope Definition

### Included

- {in-scope-item-1}
- {in-scope-item-2}

### Excluded

- {out-of-scope-item-1}

## Acceptance Criteria

- [ ] {acceptance-criteria-1}
- [ ] {acceptance-criteria-2}
- [ ] {acceptance-criteria-3}

## Modules Involved

| Module | Type of Impact | Details |
|--------|----------------|---------|
| {module} | add/modify/depend | {detail} |

## Estimated Data Changes

{Will this involve new tables, field changes, data migration? Brief description.}

## Estimated API Changes

{Will this involve adding/modifying APIs? Brief description.}

## Risks & Dependencies

| Risk/Dependency | Description | Mitigation |
|----------------|-------------|------------|
| {risk} | {description} | {mitigation} |
```
