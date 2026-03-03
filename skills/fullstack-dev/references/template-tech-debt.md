# Technical Debt List Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "review"` and `title: "Technical Debt List"`

## Body Structure

```markdown
# 技术债务清单

## Summary

| Priority | Open | Resolved |
|--------|--------|--------|
| 高 | {n} | {n} |
| 中 | {n} | {n} |
| 低 | {n} | {n} |

## Open Items

### TD-{NNN}: {债务标题}

**发现日期**：{YYYY-MM-DD}
**Discovered in Phase**: {N} ({phase-name})
**Associated feature**: {feature-id}
**Priority**: high / medium / low
**Impact scope**: {modules}

**Description of issue**:
{具体的技术债务描述}

**Suggested solution**:
{如何解决这个债务}

**Estimated effort**: {estimate}

## Resolved Items

### TD-{NNN}: {debt title} (resolved)

**发现日期**：{YYYY-MM-DD}
**Resolved on**: {YYYY-MM-DD}
**Resolution feature**: {feature-id}

**Resolution**:
{实际采用的解决方案}
```

## 填写规范

- 已解决的条目从"待解决"移动到"已解决"，保留原始信息
- 优先级参考：高 = 影响正确性/安全性；中 = 影响性能/维护性；低 = 代码风格/优化
- 每次需求开发的 Phase 1 应检查是否有可顺带消除的债务
