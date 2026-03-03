# Module-Level OpenAPI File Template

This template defines the standard structure for `modules/{module-id}.openapi.yaml`.

## File Structure

```yaml
# {module-name} module API definition

paths:
  /api/{module}/{version}/{resource}:
    get:
      summary: "{description}"
      operationId: {operationId}
      tags:
        - {module-name}
      parameters:
        - $ref: '../../common/parameters.openapi.yaml#/components/parameters/PageParam'
        - $ref: '../../common/parameters.openapi.yaml#/components/parameters/PageSizeParam'
      responses:
        '200':
          description: Success
          content:
            application/json:
              schema:
                allOf:
                  - $ref: '../../common/schemas.openapi.yaml#/components/schemas/ListResponse'
                  - type: object
                    properties:
                      data:
                        type: array
                        items:
                          $ref: '#/components/schemas/{EntityName}'
        '400':
          description: Bad request parameters
          content:
            application/json:
              schema:
                $ref: '../../common/schemas.openapi.yaml#/components/schemas/ErrorResponse'

    post:
      summary: "{description}"
      operationId: {operationId}
      tags:
        - {module-name}
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/{RequestSchema}'
      responses:
        '200':
          description: Success
          content:
            application/json:
              schema:
                $ref: '../../common/schemas.openapi.yaml#/components/schemas/SuccessResponse'

components:
  schemas:
    {EntityName}:
      type: object
      description: "{entity_description}"
      properties:
        id:
          type: integer
          description: "primary key ID"
        {field_name}:
          type: {field_type}
          description: "{field_description}"
      required:
        - id
```

## Filling Guidelines

- Shared components are referenced via $ref to files under `../../common/`
- Tags should consistently use the module name
- operationId must be globally unique: `{action}{Resource}` (e.g. `listUsers`, `createOrder`)
