# OpenAPI 模块化拆分规范

## 核心原则

1. **主文件仅聚合**：`openapi.yaml` 只包含 `$ref` 引用，不含具体 paths/schemas 定义
2. **按模块拆分**：每个模块的 API 定义独立存放在 `modules/{module-id}.openapi.yaml`
3. **共享组件独立**：跨模块共用的 schemas 和 parameters 存放在 `common/` 下
4. **YAML 格式**：所有 OpenAPI 文件使用 YAML（非 JSON）

## 主文件结构（openapi.yaml）

结构模板见 `template-openapi-main.md`。

## 模块级文件结构（modules/{module-id}.openapi.yaml）

结构模板见 `template-openapi-module.md`。

## 共享组件

### schemas.openapi.yaml（通用数据结构）

存放跨模块共享的数据结构：
- `Pagination` — 分页信息
- `ListResponse` — 统一列表响应（含前端表格表头）
- `ErrorResponse` — 标准错误响应
- `SuccessResponse` — 标准成功响应

### parameters.openapi.yaml（通用参数）

存放跨模块共享的请求参数：
- `PageParam` — 页码参数
- `PageSizeParam` — 每页条数参数
- `SortParam` — 排序参数

## $ref 路径规则

1. 主文件引用模块：`references/modules/{id}.openapi.yaml#/paths/...`
2. 主文件引用共享组件：`references/common/schemas.openapi.yaml#/components/...`
3. 模块文件引用共享组件：`../../common/schemas.openapi.yaml#/components/...`（相对路径）
4. 路径中的 `/` 转义为 `~1`（OpenAPI $ref 规范）

## 增量更新规则

- **新增模块**：创建 `{module-id}.openapi.yaml` + 在主文件新增 $ref
- **修改接口**：直接修改模块文件，主文件通常无需改动（除非路径变了）
- **删除接口**：移除模块文件中的 path，清理主文件中的 $ref
- **新增共享组件**：添加到 `common/` 对应文件，各模块通过 $ref 引用
