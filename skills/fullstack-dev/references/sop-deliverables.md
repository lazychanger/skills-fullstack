# 产出物 SOP（标准操作规程）

plan_history 关联的 5 个核心产出物的标准化生产流程。

---

## SOP-1: task.md — 任务文档

**文件**：`features/{feature-id}/task.md`
**创建时机**：Phase 2 开始，确定 feature-id 后立即创建（所有文档中最先创建）
**模板**：`template-task.md`

**操作步骤**：
1. 用 feature-id 和需求标题填充 YAML frontmatter，todos 初始化 7 个阶段（phase-2 ~ phase-8）
2. 每个 Phase 完成时：更新对应 todo 状态、重算 progress、追加进度日志
3. Phase 8 完成后：status 改为「已完成」，progress 设为 100%

**质量标准**：todos 状态与实际阶段进度一致；每个已完成阶段有进度日志条目

---

## SOP-2: requirement.md — 需求文档

**文件**：`features/{feature-id}/requirement.md`
**创建时机**：Phase 2（task.md 之后）
**模板**：`template-requirement.md`
**关联 Phase**：`phase-2-requirement.md`

**操作步骤**：
1. 填充 frontmatter（phase: requirement）
2. 编写需求背景、功能目标、范围界定
3. 明确验收标准（可度量）
4. 确定涉及模块、数据变更、接口变更预估
5. 用户确认

**质量标准**：验收标准明确可度量；涉及模块和变更范围已列出；用户已确认

---

## SOP-3: design.md — 设计文档

**文件**：`features/{feature-id}/design.md`
**创建时机**：Phase 3
**模板**：`template-design.md`
**关联 Phase**：`phase-3-design.md`

**操作步骤**：
1. 填充 frontmatter（phase: design）
2. 编写设计概述 + 架构设计（必须含 Mermaid 时序图/流程图）
3. 数据模型设计（新增/修改实体，含 ER 变更说明）
4. API 设计（接口定义 + 请求/响应示例）
5. 关键实现方案 + 重构方案（若有） + 风险评估
6. 用户确认

**质量标准**：含 Mermaid 图；数据变更已反映到 ER 图；API 定义完整；用户已确认

---

## SOP-4: test-report.md — 测试报告

**文件**：`features/{feature-id}/test-report.md`
**创建时机**：Phase 5
**模板**：`template-test-report.md`
**关联 Phase**：`phase-5-testing.md`

**操作步骤**：
1. 填充 frontmatter（phase: testing）
2. 规划测试范围（单元 / 集成 / 边界）
3. 有 OpenAPI 定义时，自动生成接口测试骨架
4. 补充业务逻辑测试，执行全部测试
5. 记录用例清单、通过率、覆盖率、问题修复情况

**质量标准**：所有测试通过；核心路径覆盖完整；API endpoints 全覆盖（若有 OpenAPI）

---

## SOP-5: review.md — 代码审查报告

**文件**：`features/{feature-id}/review.md`
**创建时机**：Phase 6
**模板**：`template-review.md`
**关联 Phase**：`phase-6-review.md`

**操作步骤**：
1. 填充 frontmatter（phase: review）
2. 审查代码正确性（逻辑、边界、错误处理）
3. 审查安全性（注入、认证、敏感数据）
4. 审查性能（N+1 查询、内存泄漏、并发安全）
5. 审查规范（编码标准、注释完整性、命名一致性）
6. 给出结论（通过 / 有条件通过 / 需返工）+ 问题清单

**质量标准**：必须有明确结论；问题项有严重级别标注；发现的技术债务已记录
