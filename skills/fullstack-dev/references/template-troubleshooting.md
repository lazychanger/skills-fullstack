# Troubleshooting Knowledge Base Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "implementation"` and `title: "Troubleshooting Knowledge Base"`

## Body Structure

```markdown
# Troubleshooting Knowledge Base

Record problems encountered during development and their solutions in reverse chronological order.

## [{YYYY-MM-DD}] {issue title}

**Associated feature**: {feature-id}
**Associated module**: {module-id}
**Severity**: Critical / Warning / Info

### Problem Symptoms

{specific error messages, description of abnormal behavior}

### Root Cause Analysis

{root cause of the problem}

### Solution

{specific fix steps or code changes}

### Preventive Measures

{how to prevent similar issues in future}
```

## Filling Guidelines

- Preserve original error messages for easier search matching
- Solutions should be detailed as executable steps
- If a problem involves a third-party service, update `external-integrations.md` accordingly
