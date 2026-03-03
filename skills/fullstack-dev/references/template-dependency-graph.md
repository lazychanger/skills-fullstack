# Module Dependency Graph Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "design"` and `title: "Module Dependency Graph"`

## Body Structure

```markdown
# 模块依赖图谱

## Dependency Diagram

\`\`\`mermaid
graph LR
    ModuleA -->|"sync call"| ModuleB
    ModuleA -->|"async event"| ModuleC
    ModuleB -->|"DB shared"| ModuleD
    ModuleC -->|"external API"| ExternalService["External Service"]
\`\`\`

## Dependency Types Explanation

| Type | Label | Description |
|------|------|------|
| Sync call | sync call | direct function/RPC call |
| Async event | async event | message queue/event bus |
| DB shared | DB shared | shared database table or view |
| External service | external API | third-party API call |

## Module Dependency Details

### {module-id}

- **Upstream dependencies** (modules this one depends on):
  - {upstream-module}：{调用方式}，{调用场景}
- **Downstream dependencies** (modules that depend on this one):
  - {downstream-module}：{调用方式}，{调用场景}

## Cyclic Dependency Detection

Known cyclic dependencies (if any):
- {module-a} <-> {module-b}：{原因}，{建议解耦方案}

## Change Log

| Date | Feature | Dependency change |
|------|------|---------|
| {date} | {feature-id} | {dependency_change} |
```
