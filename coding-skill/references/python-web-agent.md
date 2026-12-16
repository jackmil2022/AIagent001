# MCP 与 Agent 工具调用链路

**工具层负责调用权限，领域服务负责资源授权。** 同一身份通过不同入口访问同一记录时，资源授权规则一致。

以用户资料摘要为例，REST 的 `GET /api/users/1` 和工具 `get_user_profile(user_id)` 共用用户领域服务 `domain/users/services/profile.py`。

## 入口与职责

以下应用模块的路径相对于 `backend/app/`。完整路径见[目录树](python-web-layout.md#完整目录树)。

| 入口 | 调用顺序 |
| --- | --- |
| [REST 用户查询](python-web.md#用户查询示例) | `routers/users.py` → 用户服务 → 用户仓储 |
| [MCP 客户端](#mcp-调用) | `mcp_server/server.py` → 工具调度器 → 适配器 → 用户服务 |
| [Agent 摘要任务](#agent-调用) | 运行服务 → `agent_harness/runner.py` → 工具调度器 → 适配器 → 用户服务 |

只启用 MCP 时，可直接通过 MCP 入口提供业务工具。同时启用 MCP 和 Agent 时，由 `backend/main.py` 组装运行组件并注入同一个调度器。

### MCP 调用

1. `mcp_server/server.py` 负责接入认证和协议处理，传输方式与输入输出格式遵循服务契约。
2. 客户端通过 `tools/list` 发现当前身份有权调用的工具。
3. 收到 `tools/call` 后，入口把工具名、参数和已认证的调用者身份交给[工具调度器](#共用执行)，将结果或错误映射为 MCP 响应。

### Agent 调用

1. **发起任务**　`AgentRunView.vue` 通过 `api/agentRuns.js` 发送 `POST /api/agent-runs`。
2. **分配运行 ID**　`routers/agent_runs.py` 将请求交给 `domain/agent_runs/services/lifecycle.py`，运行服务仅为有权限的调用者创建任务并分配运行 ID。
3. **加载上下文**　`agent_harness/runner.py` 持有后端传入的已认证身份。`agent_harness/skill_loader.py` 选中 `user-profile-summary`，按需加载正文及引用。
4. **运行模型**　`agent_harness/providers/model_client.py` 适配模型调用、超时和上游错误。`runner.py` 将模型提出的工具调用交给同进程的[调度器](#共用执行)，再把结果返回给模型。
5. **跟踪进度**　页面通过运行 ID 查询状态和结果，或按契约请求取消。运行服务限制调用者只能访问获准的运行记录。`AgentRunStatus.vue` 展示状态并发出取消事件，取消结果以运行状态为准。

模型与工具循环在**数据库写事务之外**运行。`runner.py` 负责超时、取消和步数预算。

### 共用执行

| 文件 | 职责 |
| --- | --- |
| `tools/registry.py` | 注册稳定的工具名和参数契约。 |
| `tools/dispatcher.py` | 只将参数符合契约且调用者有权执行的请求分派给对应适配器。 |
| `tools/user_profile.py` | 把已认证身份和用户 ID 传给用户服务，按工具契约映射获准返回的字段。 |
| `domain/users/services/profile.py` | 执行与 REST 相同的资源授权规则，通过用户仓储 `domain/users/repository/queries.py` 查询资料。 |

## 按需增加文件

启用 Agent 时，由运行层、运行路由和领域服务共同管理任务生命周期。在 `docs/api/agent-runs.md` 记录启动、查询、取消及状态转换。

- **前端**在 `frontend/src/` 下增加 `api/agentRuns.js`、`views/agent/AgentRunView.vue` 和 `components/agent/AgentRunStatus.vue`。
- **需要持久化时**，在 `domain/agent_runs/` 下增加 `models/`、`schemas/` 和 `repository/`，并添加迁移。运行服务通过 `domain/agent_runs/repository/records.py` 读写记录。
- **实体和记录**遵循[类文件规则](python-web.md#python-类文件规则)。`AgentRun` 映射 `agent_runs` 表，`AgentRunRecord` 描述运行 ID、发起者、状态和时间戳。

## 项目技能的维护

项目技能随应用发布。仓库根 `AGENTS.md` 记录开发者与编码 Agent 的工作约定。

| 阶段 | 做法 |
| --- | --- |
| 编写 | 按任务在根 `skills/` 下建子目录。`SKILL.md` 的 `name` 与目录名一致，`description` 写明适用场景，正文说明步骤、工具名和输出要求。 |
| 示例 | `user-profile-summary/SKILL.md` 说明何时调用 `get_user_profile` 及如何生成摘要。`references/output-example.md` 用虚构用户名、角色和最近登录时间展示格式。 |
| 加载 | Harness 先索引 `name` 和 `description`，命中后读正文，需要时再读 `references/` 中的资料。 |
| 变更 | 工具名或参数契约变更时，在同一 PR 更新引用它的技能。 |
| 发布 | 技能和应用代码一起提交和发布。将 `skills/` 打包进后端镜像或按发布版本只读挂载，由应用配置指定路径。 |
| 运行 | 单次运行固定技能版本。日志记录运行 ID、技能名、版本和工具执行状态。 |
