# skills-fullstack

## Fullstack Dev 技能简介

本仓库包含**fullstack-dev**技能，它是一个标准化的框架，旨在帮助通用
的全栈软件工程师从项目初始化到文档维护自主完成需求。该技能与技术栈
无关，定义了一个九阶段生命周期（Phase 0–8），并在 `skills/<repo-name>/`
目录结构中保存各阶段产出物。

### 使用场景

- 启动新项目或为已有代码库建立文档基线
- 实现功能、修复问题或进行重构时
- 更新或维持项目文档的完整性
- AI 代理执行自动化开发流程

### 核心特性

- 所有文档遵循统一的 Markdown + YAML frontmatter 规范
- 关键节点自动生成 Conventional Commits，便于版本控制
- 阶段间遵循增量更新策略和冲突检测机制
- 支持 OpenAPI 模块化管理和知识库积累
- 附带 lint 脚本和注册流程（AGENTS.md）以确保一致性

## 快速开始

打开终端并运行下列命令之一即可启动技能交互式工具：

```bash
npx openskills    # 启动交互式技能 CLI
npx skills        # 同义命令
```

两者等价，将引导你完成初始项目注册以及后续各阶段操作。

### 安装此技能

要将本仓库的 `fullstack-dev` 技能添加到其他项目，请运行：

```bash
npx openskills install lazychanger/skills-fullstack
# 或短命令：
npx skills install lazychanger/skills-fullstack
```

此命令会从仓库中获取最新的元数据和模板，并在目标项目中启用该技能。
也可以根据需要指定 Git URL 或本地路径。

详细设计、流程和参考资料请查看 `skills/fullstack-dev/SKILL.md` 以及
`skills/fullstack-dev/references/` 文件夹中的文档。
