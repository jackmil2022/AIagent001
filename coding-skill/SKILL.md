---
name: coding-skill
description: 统一编码工作流。为每个项目落实职责划分、边界保护、可复现交付和实测验收。用于开发方案、调查与调试、最小修复、安全重构、只读代码评审、提交消息、后端与 REST API、Python Web 前后端目录规范、开发与交付、Bun、MCP、Codex 状态栏、OpenAI 或 Claude 或 X 集成、Agent 评测和获授权的并行开发。Skill 文件本身的创建、评审和优化由 skill-creator 或 skill-optimizer 处理。
---

# Coding Skill

## 工具选择

- 在 PyCharm 当前打开的项目范围内，文件操作、Git、构建、测试和运行等项目操作必须使用 PyCharm MCP。模型根据任务自主选择具体的 PyCharm MCP 工具及调用方式。项目范围之外，模型按任务选择合适的工具。
- 优先使用 PyCharm 专用 MCP 搜索工具，仅在其能力不足时使用 `execute_terminal_command`。

### PyCharm MCP 并发调用

- 同一阶段有两项或以上参数已知、结果互不依赖的 PyCharm MCP 只读调用时，使用 `multi_tool_use.parallel` 在一次工具调用中并发发出。当前环境没有该工具时，使用环境提供的并行调用能力。环境不支持并行调用时，按顺序执行。
- 独立的 `search_text`、`search_symbol`、`search_regex`、`search_file` 可以在同一批执行。路径已知时，将多个 `read_file` 放在同一批，并按需限制读取行数。需要搜索结果才能确定路径或行号时，先发搜索批次，再按命中结果发读取批次。
- 批次返回后统一检查各项结果。个别调用失败时，保留已成功的结果，只在仍需要该结果时重试失败项。

## 工作流入口

| 任务 | 参考 |
| --- | --- |
| 故障、测试异常、性能回退、最小修复、行为保持型重构 | [排查、修复与重构](references/changes.md) |
| 编码减法、测试范围、Token Diet、模式切换 | [精简与验证](references/efficiency.md) |
| 只读评审指定 diff、分支或提交，拟写提交消息 | [评审与提交文案](references/review-and-commit.md) |
| REST 契约、服务端架构、数据库、缓存、队列、Bun 与 Node | [后端、API 与运行时](references/backend.md) |
| Python Web 前后端目录、模块与类文件组织、初始化、文件归属、部署验收 | [Python Web 项目结构与实施](references/python-web.md) |
| MCP 服务、Codex CLI 状态栏、OpenAI、Claude、X | [集成与产品文档](references/integrations.md) |
| Agent 能力与回归评测、获授权的并行开发 | [评测与协作](references/evaluation-and-orchestration.md) |

## 执行顺序

涉及 Python Web 项目的目录设计、初始化，或新增、拆分、移动 Python 类和模块时，新建前后端分离仓库且未指定其他布局时，采用 [Python Web 默认目录](references/python-web.md#前后端分离项目的默认目录)。维护已有项目时，沿用已落地的路径，目录迁移单独安排。交付前按同一规则核对本次相关路径。


涉及性能要求或可能影响延迟、吞吐或稳定性时，按项目或用户目标设定阈值。没有明确目标时，用代表性负载测量基线并报告结果，不自行承诺通用 SLA。涉及并发、重试或后台任务时，检查超时、资源释放、死锁及失败后的状态。业务规则冲突先确认。
