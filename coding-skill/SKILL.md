---
name: coding-skill
description: 统一编码工作流。用于开发方案、调查与调试、最小修复、安全重构、只读代码评审、提交消息、后端与 REST API、Bun、MCP、Codex 状态栏、OpenAI 或 Claude 或 X 集成、Agent 评测和已授权的并行开发。
---

# Coding Skill

## PyCharm MCP

- 仅 Codex 当前项目内的文件操作和命令执行必须使用 PyCharm MCP。用 `jetbrains_air_ide.execute_tool` 调用 `read_file --file_path` 读文件、`search_text --q` 搜正文、`list_directory_tree` 列目录、`apply_patch --input` 编辑。Git、构建、测试、运行及专用工具不可用的操作，在项目目录调用 `execute_terminal_command`。其他回退按项目 `AGENTS.md` 执行。
- 互不依赖、互不冲突的 PyCharm MCP 调用必须同批并发发起。平台支持时使用 `multi_tool_use.parallel`。有依赖或冲突时串行。

## 工作流入口

明确交付物、授权范围和验收条件。读取适用的项目指令，再按任务加载参考。需要确认 API、SDK、产品行为或版本时，优先通过 Context7 MCP 查询项目版本对应的文档。查询流程见[技术文档查询](references/integrations.md)。

| 任务 | 参考 |
| --- | --- |
| 故障、测试异常、性能回退、最小修复、行为保持型重构 | [排查、修复与重构](references/changes.md) |
| 编码减法、测试范围、Token Diet、模式切换 | [精简与验证](references/efficiency.md) |
| 只读评审指定 diff、分支或提交，拟写提交消息 | [评审与提交文案](references/review-and-commit.md) |
| REST 契约、服务端架构、数据库、缓存、队列、Bun 与 Node | [后端、API 与运行时](references/backend.md) |
| MCP 服务、Codex CLI 状态栏、OpenAI、Claude、X | [集成与产品文档](references/integrations.md) |
| Agent 能力与回归评测、获授权的并行开发 | [评测与协作](references/evaluation-and-orchestration.md) |

## 执行顺序

1. 已有 API 变更先核对路由、调用方和契约。仓库不可用但约束充分时，提供标注假设的最小补丁和关键测试。契约未知时标明相关行和缺少的信息，不编造实现标识符。
2. 只诊断时交付原因、证据和未知项。只评审且缺少 diff 时，可报告从已知描述直接推导的回归、触发条件、影响、严重度和修复方向，并标明无法核实的位置。只拟写提交消息时交付可粘贴文案。编辑产品代码、委派和外部写入均按任务授权执行。
3. 以现有业务规则和回归为基线，保护兼容性、错误处理、信任边界、无障碍和数据完整性。修改前列出影响范围。交付时报告行为差异、实测结果、关键验证缺口和剩余风险。关键覆盖优先于 Token Diet 预算。

保留 1 秒内返回数据的性能目标。按任务和目标环境确定测量范围，实测耗时与稳定性，关注死锁、内存泄漏和错误处理。业务规则冲突先确认。
