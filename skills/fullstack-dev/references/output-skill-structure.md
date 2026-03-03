# 产出物 Skill 目录结构标准

fullstack-dev 在项目中生成的文档以 Skill 标准格式组织，存放在 `skills/<repo-name>/` 下。

## 完整目录结构

```
skills/<repo-name>/
├── SKILL.md                               # [必需] 项目概述 + 模块索引
├── openapi.yaml                           # [必需] OpenAPI 主入口（$ref 聚合）
└── references/
    ├── tech-stack.md                      # [必需] 技术栈 + 运行环境基准
    ├── code-standards.md                  # [必需] 编码规范
    ├── project-structure.md               # [必需] 项目目录结构
    ├── data-model.md                      # [必需] 数据模型 + Mermaid ER 图
    ├── dependency-graph.md                # [必需] 模块依赖图谱
    ├── db-migrations.md                   # [必需] 数据库 schema 迁移记录
    ├── {year}-changelog.md                # [必需] 年度变更日志
    ├── {year}-plan-history.md             # [必需] 年度需求/计划历史
    │
    ├── common/                            # [必需] 公共约定
    │   ├── conventions.md                 # [必需] 公共封装规范
    │   ├── schemas.openapi.yaml           # [按需] 共享 OpenAPI schemas
    │   └── parameters.openapi.yaml        # [按需] 共享 OpenAPI parameters
    │
    ├── knowledge/                         # [必需] 知识积累
    │   ├── troubleshooting.md             # [必需] 故障排查知识库
    │   ├── architecture-decisions.md      # [必需] 架构决策记录
    │   ├── tech-debt.md                   # [必需] 技术债务清单
    │   ├── external-integrations.md       # [必需] 第三方集成备忘
    │   ├── glossary.md                    # [必需] 业务术语表
    │   └── environments.md                # [必需] 环境与部署备忘
    │
    ├── modules/                           # [必需] 模块文档
    │   ├── {module-id}.md                 # 每个模块一个文档
    │   ├── {module-id}.openapi.yaml       # 每个有 API 的模块一个 OpenAPI
    │   └── ...
    │
    └── features/                          # [必需] 需求产出
        └── {feature-id}/                  # 每个需求一个目录
            ├── requirement.md             # [必需] 需求文档
            ├── design.md                  # [必需] 技术设计
            ├── test-report.md             # [必需] 测试报告
            └── review.md                  # [必需] 代码审查
```

## 命名规范

- **repo-name**：仓库名称，小写字母、数字、连字符
- **module-id**：模块标识，小写字母、数字、连字符（如 `user-auth`）
- **feature-id**：`YYYYMMDD-简短描述`（如 `20260303-user-auth`）
- **year**：四位年份（如 `2026`）

## 文件必需性

- `[必需]` 标记的文件在 Phase 0 初始化时必须创建
- `[按需]` 标记的文件在首次需要时创建
- 所有 `.md` 文件必须包含合规的 YAML frontmatter

## 软连接

产出 Skill 通过软连接注册到 `.claude/skills/`：

```bash
ln -s ../../skills/<repo-name> .claude/skills/<repo-name>
```

注意：软连接使用相对路径，确保仓库移动后仍然有效。

## Skill Lint 校验规范

lint-skill.sh 应检查以下项目：

1. **结构完整性**：所有 [必需] 文件和目录存在
2. **Frontmatter 合规**：所有 .md 文件的 YAML frontmatter 符合 `yaml-frontmatter-standard.md`
3. **索引一致性**：SKILL.md 中的模块列表与 `modules/` 下的文件一一对应
4. **OpenAPI 引用有效性**：`openapi.yaml` 中所有 `$ref` 指向的文件和路径存在
5. **模块 OpenAPI 对应**：`modules/` 下有 API 的模块（在 SKILL.md 中标记）应有对应的 `.openapi.yaml`
6. **依赖图谱存在**：`dependency-graph.md` 存在且包含 Mermaid 图

校验结果以 exit code 体现：0 = 全部通过，非 0 = 有错误。
