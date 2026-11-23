# 来源覆盖与冲突处理

## 已核实的冲突

| 冲突 | 合并后的规则 |
| --- | --- |
| `token-diet` 建议把大范围检索委派给更便宜的模型。用户要求子 Agent 与主 Agent 模型相同。`dmux-workflows` 还提供使用不同宿主的示例。 | 同模型规则优先。受授权时才委派。跨宿主仍须满足模型条件。 |
| `token-diet` 原有每会话最多 10 个测试，`ponytail` 偏向小测试或自检。`systematic-debugging` 要求修复前验证失败，`eval-harness` 要求预定义及重复跑评测。 | 将 10 个用例作为新增用例的精简预算。回归证明、强制用例、资金、鉴权、数据丢失覆盖及评测重复次数按各自要求执行。 |
| `token-diet` 建议完成时执行完整套件，`surgical-patch` 以定向和直接受影响验证通过作为停止条件，`safe-refactor` 要求前后同项验证。 | 按任务确定必需验证。修补执行回归和受影响检查，重构执行前后同项验证。适用且可行时再运行完整套件。 |
| `api-design` 的新契约示例采用结构化 `error`、版本路径，公共 API 默认 cursor。`backend-patterns` 路由示例不含版本，使用 offset，并有字符串 `error` 的实现示例。 | 现有 API 保持既定契约。新公共 API 由 `api-design` 决定默认外部契约，`backend-patterns` 用于内部实现。分页和版本按场景选择。 |
| `api-design` 给出生产限流契约，`backend-patterns` 提供不共享状态的内存限流样例。直接照搬到多副本服务会改变配额行为。 | 单进程可评估本地限流。多副本一致配额使用共享状态，外部保持约定的状态码和限流反馈。 |
| `dmux-workflows` 研究加实现示例允许实现先启动，通用规则要求依赖明确的事项按顺序。专职 `review-agent` 同时禁止转委派。 | 只并行无前置依赖的阶段。独立实现部分可先行。上层评审编排须获授权，专职评审者直接完成所分配目标。 |
| `normal mode` 被 Ponytail、Token Diet、Caveman Commit 和 Ultracave 共用，调整的行为不同。 | 无修饰口令按各自原规则退出或恢复。点名技能时只改变对应能力，专用口令互不影响。 |

## 按场景合并的边界

- `investigate-first` 在原因或阻碍明确时可结束。`systematic-debugging` 的实施阶段仅在任务授权修复时执行。
- `surgical-patch` 修正已确认的错误行为。`safe-refactor` 保持其范围内的行为。两者都需要时分开验收，行为变更和结构验证各自留证。
- `review-agent` 只交付评审，`caveman-commit` 只交付文案。执行权限来自用户当前任务，独立于通用编码流程。
- Bun 与 Node 是运行时决策。迁移时验证真实依赖和部署兼容性，既有项目以其运行时为基线。
- OpenAI 首次接入、已有集成、显式模型迁移分别走对应文档流程。Claude、X、通用 MCP、Codex 状态栏各用自身的接口、授权和版本。原文模型、版本、配额、命令与性能示例在实际实施时核对。

## 18 项索引

`references/sources/` 里的 `source.md` 对应原 `SKILL.md`，旁边保留资源、示例、脚本和元数据。每项安装入口仍为本技能的顶层 `SKILL.md`。原文保持来源语言与示例内容，当前中文参考定义合并后的流程。

| 来源材料 | 中文执行入口 | 原技能位置类别 |
| --- | --- | --- |
| [investigate-first](sources/investigate-first/source.md) | [排查、修复与重构](changes.md) | 常规技能 |
| [systematic-debugging](sources/systematic-debugging/source.md) | [排查、修复与重构](changes.md) | 常规技能 |
| [surgical-patch](sources/surgical-patch/source.md) | [排查、修复与重构](changes.md) | 常规技能 |
| [safe-refactor](sources/safe-refactor/source.md) | [排查、修复与重构](changes.md) | 常规技能 |
| [ponytail](sources/ponytail/source.md) | [精简与验证](efficiency.md) | 常规技能 |
| [token-diet](sources/token-diet/source.md) | [精简与验证](efficiency.md) | 常规技能 |
| [caveman-commit](sources/caveman-commit/source.md) | [评审与提交文案](review-and-commit.md) | 常规技能 |
| [review-agent](sources/review-agent/source.md) | [评审与提交文案](review-and-commit.md) | 系统技能 |
| [create-statusline](sources/create-statusline/source.md) | [集成与产品文档](integrations.md) | 系统技能 |
| [openai-docs](sources/openai-docs/source.md) | [集成与产品文档](integrations.md) | 系统技能 |
| [api-design](sources/api-design/source.md) | [后端、API 与运行时](backend.md) | 停用归档 |
| [backend-patterns](sources/backend-patterns/source.md) | [后端、API 与运行时](backend.md) | 停用归档 |
| [bun-runtime](sources/bun-runtime/source.md) | [后端、API 与运行时](backend.md) | 停用归档 |
| [mcp-server-patterns](sources/mcp-server-patterns/source.md) | [集成与产品文档](integrations.md) | 停用归档 |
| [claude-api](sources/claude-api/source.md) | [集成与产品文档](integrations.md) | 停用归档 |
| [x-api](sources/x-api/source.md) | [集成与产品文档](integrations.md) | 停用归档 |
| [eval-harness](sources/eval-harness/source.md) | [评测与协作](evaluation-and-orchestration.md) | 停用归档 |
| [dmux-workflows](sources/dmux-workflows/source.md) | [评测与协作](evaluation-and-orchestration.md) | 停用归档 |
