# Test Report Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "testing"`, `title: "{requirement title} - Test Report"`

## Body Structure

```markdown
# {requirement title} - Test Report

## Test Scope

{features and modules covered by this test}

## Test Strategy

- Unit tests: {coverage_target}
- Integration tests: {scope}
- Boundary tests: {scope}

## Test Cases

### Unit Tests

| ID | Scenario | Input | Expected | Actual | Status |
|------|---------|------|---------|---------|------|
| UT-001 | {scenario} | {input} | {expected} | {actual} | PASS/FAIL |

### Integration Tests

| ID | Scenario | Precondition | Steps | Expected | Status |
|------|---------|---------|------|---------|------|
| IT-001 | {scenario} | {precondition} | {steps} | {expected} | PASS/FAIL |

## Test Results Summary

| Type | Total | Passed | Failed | Skipped |
|------|------|------|------|------|
| Unit tests | {n} | {n} | {n} | {n} |
| Integration tests | {n} | {n} | {n} | {n} |

## Coverage

{coverage data, if available}

## Issues Found

| ID | Issue Description | Severity | Status | Fix Notes |
|------|---------|---------|------|---------|
| BUG-001 | {description} | Critical/Warning/Info | fixed/pending | {fix} |
```
