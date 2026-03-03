# OpenAPI Main Entry File Template

This template defines the standard structure of the main `openapi.yaml` file. The main file contains only `$ref` references and no concrete definitions.

## File Structure

```yaml
openapi: 3.1.0
info:
  title: "{repo-name} API"
  version: "{api-version}"
  description: "{brief description of the project’s APIs}"

servers:
  - url: "{base-url}"
    description: "{environment}"

paths:
  # --- {module-name} ---
  {path}:
    $ref: 'references/modules/{module-id}.openapi.yaml#/paths/~1{escaped-path}'

components:
  schemas:
    # --- shared ---
    Pagination:
      $ref: 'references/common/schemas.openapi.yaml#/components/schemas/Pagination'
    ListResponse:
      $ref: 'references/common/schemas.openapi.yaml#/components/schemas/ListResponse'
    ErrorResponse:
      $ref: 'references/common/schemas.openapi.yaml#/components/schemas/ErrorResponse'

    # --- {module-name} ---
    {SchemaName}:
      $ref: 'references/modules/{module-id}.openapi.yaml#/components/schemas/{SchemaName}'

  parameters:
    PageParam:
      $ref: 'references/common/parameters.openapi.yaml#/components/parameters/PageParam'
    PageSizeParam:
      $ref: 'references/common/parameters.openapi.yaml#/components/parameters/PageSizeParam'
```

## Filling Guidelines

- When adding a new module, append the corresponding paths and schemas $refs.
- In components, list shared components first, then group module‑specific components.
