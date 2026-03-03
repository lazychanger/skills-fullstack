# Project Directory Structure Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "project-init"` and `title: "Project Directory Structure"`

## Body Structure

```markdown
# Project Directory Structure

## Root Directory

\`\`\`
{repo-name}/
├── {entry-file}                    # entry file
├── {config-dir}/                   # config directory
├── {source-dir}/                   # source code
│   ├── {module-a}/                 # module A
│   ├── {module-b}/                 # module B
│   └── ...
├── {test-dir}/                     # test directory
├── {build-config}                  # build configuration
└── ...
\`\`\`

## Layer Descriptions

| Layer/Directory | Responsibility | Convention |
|-----------|------|------|
| {dir} | {responsibility} | {convention} |

## Key Files

| File | Purpose |
|------|------|
| {file} | {purpose} |

## Module Directory Structure (generic)

\`\`\`
{module}/
├── {layer-1}/          # {layer-1-desc}
├── {layer-2}/          # {layer-2-desc}
└── {layer-3}/          # {layer-3-desc}
\`\`\`
```
