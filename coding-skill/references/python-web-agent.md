# MCP 与 Agent 工具调用链路

初始化项目、新增目录或重构 Agent、MCP、工具和项目技能时，先按[完整目录树](python-web-layout.md#完整目录树)确定文件归属。下文后端模块的相对路径以 `backend/app/` 为起点。

**工具层负责调用权限，领域服务负责资源授权。** 同一身份通过不同入口访问同一记录时，资源授权规则一致。

## 入口与职责

以用户资料摘要为例，REST 的 `GET /api/users/1001` 和工具 `get_user_profile(user_id)` 共用 `domain/users/services/user_service.py` 中的 `UserService.get_profile()`。

| 入口 | 调用顺序 |
| --- | --- |
| [REST 用户查询](python-web.md#用户查询示例) | `routers/users.py` → 用户服务 → 用户仓储 |
| [外部客户端调用本地 MCP 工具](#mcp-调用) | `mcp/server.py` → 工具调度器 → 用户工具适配器 → 用户服务 |
| [Agent 摘要任务](#agent-调用) | 运行服务 → `agent_harness/runner.py` → 工具调度器 → 用户工具适配器 → 用户服务 |
| [Agent 调用外部 MCP 工具](#mcp-调用) | `agent_harness/runner.py` → 工具调度器 → `mcp/client.py` → 外部 MCP 服务 |

只启用 MCP 时，可直接通过 MCP 入口提供业务工具。同时启用 MCP 和 Agent 时，由 `backend/main.py` 组装运行组件并注入同一个调度器。

### MCP 调用

1. `mcp/server.py` 负责接入认证和协议处理，传输方式与输入输出格式遵循服务契约。
2. 客户端通过 `tools/list` 发现当前身份有权调用的工具。
3. 收到 `tools/call` 后，入口把工具名、参数和已认证的调用者身份交给[工具调度器](#共用执行)，将结果或错误映射为 MCP 响应。

接入外部 MCP 服务时，`mcp/client.py` 发起调用，`mcp/manager.py` 管理连接的建立、恢复和释放，`mcp/transport.py` 适配传输协议。调用须设置超时并响应取消。仅提供本地工具时，无需创建外部客户端。

### Agent 调用

1. **发起任务**　`frontend/src/domain/agent_runs/routes.ts` 将页面地址 `/agent-runs` 映射到 `frontend/src/domain/agent_runs/views/AgentRun.vue`。用户提交任务时，页面通过 `frontend/src/domain/agent_runs/api.ts` 和 `frontend/src/api/client.ts` 发送 `POST /api/agent-runs`。
2. **分配运行 ID**　`routers/agent_runs.py` 将请求交给 `domain/agent_runs/services/agent_run_service.py` 中的 `AgentRunService`，仅为有权限的调用者创建任务并分配运行 ID。
3. **加载上下文**　`agent_harness/runner.py` 持有后端传入的已认证身份。在 `agent_harness/` 内，`context.py` 组织运行上下文，`memory.py` 按需读取记忆，`skill_loader.py` 选择并加载 `user-profile-summary`，`prompt.py` 组装提示词。
4. **运行模型**　按实际模型选用 `agent_harness/providers/openai_client.py` 或 `agent_harness/providers/anthropic_client.py` 等适配器，处理模型调用、超时和上游错误。`runner.py` 将模型提出的工具调用交给同进程的[调度器](#共用执行)，再把结果返回给模型。
5. **跟踪进度**　页面通过运行 ID 查询状态和结果，或按契约请求取消。运行服务限制调用者只能访问获准的运行记录。前端展示状态并发出取消请求，取消结果以服务端确认的运行状态为准。

模型与工具循环在**数据库写事务之外**运行。`runner.py` 负责超时、取消和步数预算。执行结束、失败或取消时释放本次运行占用的资源，并由运行服务记录最终状态。

### 异常与恢复

遵循[流式请求与任务异常](python-web-errors.md#流式请求与任务异常)。`mcp/server.py` 按协议区分请求错误与工具执行失败。`AgentRunService` 按运行 ID 记录失败或取消的终态。页面断流时由 `frontend/src/api/stream.ts` 清理连接，运行页面用原运行 ID 查询状态，避免再次提交任务。

### 共用执行

| 文件 | 职责 |
| --- | --- |
| `tools/registry.py` | 注册稳定的工具名和参数契约。 |
| `tools/dispatcher.py` | 只将参数符合契约且调用者有权执行的请求分派给对应适配器。 |
| `tools/users.py` | 把已认证身份和用户 ID 传给用户服务，按工具契约映射获准返回的字段。订单工具同理归 `tools/orders.py`。 |
| `domain/users/services/user_service.py` | `UserService` 执行与 REST 相同的资源授权规则，通过 `domain/users/repository/user_repository.py` 中的 `UserRepository.get_by_id()` 查询资料。 |

## 按需增加文件

- **配置与运行**　`routers/agents.py` 和 `domain/agents/` 管理 Agent 配置及权限，`routers/agent_runs.py` 和 `domain/agent_runs/` 管理每次运行。对应的前端目录分别为 `frontend/src/domain/agents/` 和 `frontend/src/domain/agent_runs/`。
- **运行界面**　在 `frontend/src/domain/agent_runs/` 下，`routes.ts` 定义[页面路由](python-web.md#前端页面路由)，`api.ts` 封装请求，`types.ts` 定义类型，`store.ts` 管理共享状态，`composables/` 处理流式响应、重连和取消，`components/` 与 `views/` 分别放置组件和页面。
- **管理界面**　需要管理 MCP 服务或项目技能时，前端使用 `frontend/src/domain/mcp/` 或 `frontend/src/domain/skills/`，HTTP 管理接口分别放在 `routers/mcp.py`、`routers/skills.py`。
- **共享契约**　在仓库根目录的 `docs/api/agent-runs.md` 记录启动、查询、取消及状态转换。有跨端共享的流式事件和任务状态时，分别维护 `contracts/agent_events.json` 和 `contracts/task_status.json`，变更时同步更新前后端实现和测试。
- **运行记录**　在 `domain/agent_runs/` 下遵循[领域四层与类文件](python-web.md#领域四层与类文件)规则。`models/agent_run.py` 中的 `AgentRun` 定义前端可见字段，`schemas/agent_run_record.py` 中的 `AgentRunRecord` 映射 `agent_runs` 表结构。
- **运行服务与读写**　`domain/agent_runs/services/agent_run_service.py` 中的 `AgentRunService` 处理启动、查询、取消和状态转换。它通过 `domain/agent_runs/repository/agent_run_repository.py` 中的 `AgentRunRepository` 完成该表全部增删改查。四个类各自独占一个文件，表结构变更同步添加迁移。

## 项目技能的维护

项目技能随应用发布。仓库根 `AGENTS.md` 记录开发者与编码 Agent 的工作约定。

| 阶段 | 做法 |
| --- | --- |
| 编写 | 按任务在根 `skills/` 下建子目录。`SKILL.md` 的 `name` 与目录名一致，`description` 写明适用场景，正文说明步骤、工具名和输出要求。 |
| 示例 | `skills/user-profile-summary/SKILL.md` 说明何时调用 `get_user_profile` 及如何生成摘要。技能内的 `references/output-example.md` 用虚构数据展示格式，辅助脚本放在 `scripts/`，模板及资源放在 `assets/`，均按需创建。 |
| 加载 | Harness 先索引 `name` 和 `description`，命中后读正文，需要时再读 `references/` 中的资料。 |
| 变更 | 工具名或参数契约变更时，在同一 PR 更新引用它的技能。 |
| 发布 | 技能和应用代码一起提交和发布。将 `skills/` 打包进后端镜像或按发布版本只读挂载，由应用配置指定路径。 |
| 运行 | 单次运行固定技能版本。日志记录运行 ID、技能名、版本和工具执行状态。 |
