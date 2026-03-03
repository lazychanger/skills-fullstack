# Code Standards Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "project-init"` and `title: "Code Standards"`

## Body Structure

```markdown
# Code Standards

## Naming Conventions

| Object | Style | Example |
|------|------|------|
| Filename | {style} | {example} |
| Function/Method | {style} | {example} |
| Variable | {style} | {example} |
| Constant | {style} | {example} |
| Type/Struct | {style} | {example} |

## Code Organization

- Max file length: {max_lines} lines
- Max function length: {max_func_lines} lines
- Import grouping rule: {import_rule}

## Commenting Standards

- Public functions/methods: must have documentation comments
- Public types/structs: must have documentation comments
- Complex logic: inline comments explaining intent required
- Avoid meaningless comments (e.g., "// return result")

## Error Handling

{error_handling_convention}

## Lint Configuration

Lint tool: {linter}
Configuration file: {config_file}

## Project-specific Conventions

{project_specific_conventions}
```
