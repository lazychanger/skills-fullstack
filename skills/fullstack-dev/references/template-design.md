# Technical Design Document Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "design"` and `title: "{requirement title} - Technical Design"`

## Body Structure

```markdown
# {requirement title} - Technical Design

## Design Overview

{high-level summary, 1–2 paragraphs}

## Architecture Design

### Module Interactions

\`\`\`mermaid
sequenceDiagram
    participant Client
    participant {ModuleA}
    participant {ModuleB}
    participant DB

    Client->>+{ModuleA}: {request}
    {ModuleA}->>+{ModuleB}: {call}
    {ModuleB}->>+DB: {query}
    DB-->>-{ModuleB}: {result}
    {ModuleB}-->>-{ModuleA}: {response}
    {ModuleA}-->>-Client: {response}
\`\`\`

### Core Flow

\`\`\`mermaid
flowchart TD
    A["{step-1}"] --> B{"{condition}"}
    B -->|是| C["{step-2a}"]
    B -->|否| D["{step-2b}"]
    C --> E["{step-3}"]
    D --> E
\`\`\`

## Data Model Design

### New/Modified Entities

{entity names and field descriptions, refer to template-data-model.md format}

### ER 变更

{增量 ER 图变更说明}

## API Design

### New/Modified Interfaces

| Method | Path | Description |
|------|------|------|
| {method} | {path} | {description} |

### 请求/响应示例

\`\`\`json
// POST {path} Request
{request_example}

// Response
{response_example}
\`\`\`

## Key Implementation Strategies

{核心算法、技术选型、缓存策略等}

## Refactoring Plan (if any)

{对已有模块的局部重构说明，包括原因、范围、方案}

## Risk Assessment

| Risk | Impact | Mitigation |
|------|------|---------|
| {risk} | {impact} | {mitigation} |
```
