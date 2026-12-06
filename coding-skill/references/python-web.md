# Python 项目结构与实施

用于 Python  项目设计、实现、跨层改造和部署验收。按 [Coding Skill 的工程原则](../SKILL.md#每个项目必须遵循的工程原则)确认客户端、关键用例、接口契约、数据存储和目标环境。API 契约、事务、缓存、限流和重试细节见[后端、API 与运行时](backend.md)。

交付项目结构方案时，给出与需求匹配的目录树和逐层职责，用一个业务请求串起各层，并列出本地启动和验收步骤。

## 整理请求链路与选择框架

选一个真实用例，确认客户端发出的 HTTP 方法、路径、请求头、参数或正文。确定服务端的路由、输入校验、业务规则以及对数据库、缓存或外部服务的调用。定义响应状态码、响应头和响应体。按客户端需求选择服务端返回 HTML 或由客户端渲染 JSON。

把职责落实到三处。请求处理负责协议与输入。业务逻辑负责规则、授权及用例编排。持久化负责长期保存数据，缓存服务于访问性能。博客和内容管理、订单系统、面向多端的数据接口及内部工具都可按这条链路拆解，再根据业务边界选择实现。

有既有生态时沿用现有框架、依赖和团队惯例。新项目可按需求比较 Flask 的轻量组合、FastAPI 的类型驱动 API 和 OpenAPI 文档，以及 Django 的内置 ORM、迁移和管理后台。用一个核心用例验证选择，纳入数据模型、输入校验、测试、部署和维护成本。具体库用法按项目版本确认。

## 项目结构

在原文第 3 节的 `db_manager_web` 示例上，补充 MCP 接入、Agent Harness 和项目技能。设计新项目时按实际需求选用目录，维护已有项目时沿用其框架与组织惯例。

```text
db_manager_web/
├── backend/
│   ├── app/
│   │   ├── routers/                     # REST 接口
│   │   │   ├── users.py                 # 用户查询
│   │   │   └── agent_runs.py            # 启动、查询、取消 Agent 运行
│   │   ├── mcp_server/                  # 对外 MCP 入口
│   │   │   └── server.py                # 入口认证、tools/list、tools/call
│   │   ├── agent_harness/               # Agent 运行层
│   │   │   ├── runner.py                # 模型与工具循环、超时、取消、步数预算
│   │   │   └── skill_loader.py          # 技能索引、选择与按需加载
│   │   ├── tools/                       # MCP 和 Harness 共用的工具层
│   │   │   ├── registry.py              # 工具名与参数契约
│   │   │   ├── dispatcher.py            # 参数校验、调用授权与执行
│   │   │   └── user_profile.py          # 示例工具 get_user_profile
│   │   ├── services/                    # 业务规则、资源授权、事务
│   │   ├── models/                      # 持久化模型
│   │   └── utils/                       # 通用辅助函数
│   ├── main.py                          # 组装 REST、MCP、Harness 和工具注册表
│   └── requirements.txt
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── views/
│   │   ├── stores/
│   │   └── utils/
│   ├── package.json
│   └── vite.config.js
├── skills/                              # 项目技能，随应用版本发布
│   └── user-profile-summary/
│       ├── SKILL.md
│       └── references/
│           └── output-example.md
└── docker-compose.yml
```

### Python 后端

| 路径 | 职责 |
| --- | --- |
| `backend/` | 提供 REST 和 MCP 入口，运行业务用例和 Agent。 |
| `backend/app/` | 收纳后端应用模块。 |
| `backend/app/routers/` | 将 HTTP 方法和 URL 映射到处理函数，解析与校验请求，调用服务并映射响应或错误。原文以 `/api/login` 和 `/api/users` 为例。`agent_runs.py` 负责启动、查询和取消运行，并为查询和取消操作校验运行记录的访问权限。 |
| `backend/app/mcp_server/` | 处理入口认证、协议请求和响应。`tools/list` 按调用者权限过滤工具列表，`tools/call` 将请求交给工具调度器重新校验。传输和契约细节见 [MCP 服务](integrations.md#mcp-服务)。 |
| `backend/app/agent_harness/` | 按任务选择技能、组装模型上下文、调用模型并执行工具循环。管理运行状态、超时、取消和步数预算。 |
| `backend/app/tools/` | 注册稳定的工具名和参数契约。调度器统一校验工具参数与调用权限，各工具通过 `services/` 执行业务用例。 |
| `backend/app/services/` | 实现业务用例和授权规则，例如登录时校验凭据、判断普通用户和管理员的权限、编排数据库导入或批量更新。 |
| `backend/app/models/` | 定义持久化模型、字段和表关系。可用所选框架的 ORM 映射数据库表，数据访问复杂时再考虑单独的仓储层。 |
| `backend/app/utils/` | 放置供多个模块复用的通用逻辑，例如日期格式转换、密码哈希辅助函数和日志工具。 |
| `backend/main.py` | 应用入口，加载配置、组装 REST、MCP、Agent Harness 和工具注册表，并向 Harness 注入工具调度器与技能目录。 |
| `backend/requirements.txt` | 声明该示例的 Python 依赖，供本地和容器安装。 |

### Vue 3 + Vite 前端

| 路径 | 职责 |
| --- | --- |
| `frontend/` | 实现页面展示和用户交互，通过 HTTP 调用后端。 |
| `frontend/src/` | 收纳 Vue 源码，包括页面、基础组件、共享状态和工具。 |
| `frontend/src/components/` | 提供可复用的界面单元，例如按钮、表单和弹窗。 |
| `frontend/src/views/` | 组合组件形成页面，例如登录页和数据管理页。 |
| `frontend/src/stores/` | 管理确需跨页面共享的状态，例如当前用户和全局设置。Pinia 和 Vuex 是原文列举的工具。 |
| `frontend/src/utils/` | 收纳前端通用辅助逻辑，例如 HTTP 请求封装和日期格式化。 |
| `frontend/package.json` | 声明前端依赖及开发、构建等脚本。 |
| `frontend/vite.config.js` | 集中配置 Vite 开发服务器和构建行为。 |

### 请求链路与部署

以数据管理页查询用户为例。`views/` 接收用户操作，调用 `utils/` 中的请求封装发出 `GET /api/users/1`。后端 `routers/` 匹配接口并校验输入，`services/` 检查访问权限并调用数据访问代码，通过 ORM 读取数据库。后端返回 `username`、`role` 和 `last_login` 等契约字段，页面渲染名称和角色，并按界面约定格式化登录时间。需要跨页面复用的状态由 `stores/` 管理。通过实际页面操作检查成功响应和适用的错误分支。前后端可通过 REST 或 GraphQL 约定数据契约。

根目录的 `docker-compose.yml` 集中定义前端、后端、数据库等服务的本地启动配置。原文以 `docker-compose up` 为例。实际使用项目文档约定的命令，启动后确认前端可访问后端接口、后端可连接数据库。生产部署仍需按实际环境验证配置、健康检查和日志。

### MCP 与 Agent 工具调用链路

以 `get_user_profile(user_id)` 为例，MCP 和 Agent 通过同一个工具调度器调用 `services/`，与 `GET /api/users/1` 共用用户查询和资源授权逻辑。

1. **MCP 调用。** 外部客户端通过 `tools/list` 发现有权调用的工具。收到 `tools/call` 后，`mcp_server/server.py` 将工具名、参数和已认证的调用者身份交给 `tools/dispatcher.py`，并将结果或错误映射为 MCP 响应。
2. **Agent 调用。** `routers/agent_runs.py` 启动运行并传入已认证的用户身份。Harness 选中 `user-profile-summary` 后按需加载技能内容，将模型提出的工具调用直接交给同进程的 `tools/dispatcher.py`，再把结果返回模型继续执行。
3. **共用执行。** 调度器按注册契约校验参数和工具调用权限。`services/` 只使用后端传递的已认证身份检查目标用户记录的访问权限，再执行查询。

启动后用实际 MCP 客户端调用 `tools/list` 和 `tools/call`，并从 REST 和 Agent 入口查询同一条用户记录。验证同一身份的资源授权结果一致，同时覆盖无权限工具、无效参数、Agent 超时和取消。分别测量普通查询延迟和 Agent 运行完成耗时。提供流式反馈时，另外测量 Agent 首个事件耗时。

### 项目技能的维护

- 在仓库根目录 `skills/` 下按业务任务建子目录。`SKILL.md` 的 `name` 与目录名一致，`description` 写明适用场景，正文维护任务步骤、使用的工具名和输出要求。示例和详细资料放在该技能的 `references/` 下。
- Harness 先索引 `name` 和 `description`，命中后读取 `SKILL.md` 正文，需要时再读取引用文件。工具调用权限由工具层和业务层校验。
- 技能与应用代码一起提交和发布。部署时将根目录 `skills/` 打包到后端镜像或按发布版本只读挂载，由应用配置指定路径。单次运行固定所用技能版本，日志记录运行 ID、技能名、版本和工具执行状态。
- 改动工具名或参数契约时，在同一个 PR 更新引用它的技能。CI 检查技能元数据、引用路径和工具契约，并用代表性任务验证技能选择与调用结果。评测方法见 [Agent 评测](evaluation-and-orchestration.md#agent-评测)。

## 后端核心能力

| 能力 | 实施要点 |
| --- | --- |
| 路由与 HTTP 契约 | 用 `GET` 查询资源，`POST` 提交创建或其他操作，`PUT` 替换，`PATCH` 局部修改，`DELETE` 删除。按契约验证成功与失败状态码，例如 `200`、`201`、`400`、`401`、`403`、`404`。现有调用方优先沿用原契约。 |
| 参数和异常 | 在 HTTP 边界校验输入，例如使用 FastAPI 的 Pydantic 模型，或在 Flask 项目按需使用 Marshmallow。将已知异常映射到稳定的错误格式，由 HTTP 状态码表达结果。日志应能关联请求和错误，响应中应避免暴露堆栈和敏感值。 |
| 认证和授权 | 分开验证身份、角色和资源权限。身份验证按契约使用会话、JWT 或外部身份提供方。按需用 OAuth 2.0 管理委托授权，用 RBAC 表达角色规则。注册时使用适合密码存储的哈希方案。验证未认证、无权限和可访问的分支。 |
| ORM 和数据库 | 按实际查询、数据约束和事务设计字段及一对一、一对多、多对多关系。按框架选用 SQLAlchemy、SQLModel 或 Django ORM。SQLite 可用于轻量本地验证，MySQL 或 PostgreSQL 按现有部署、查询需求和并发特征选择。结构变化用迁移验证读写，索引用代表性查询验证收益。 |
| 环境配置与日志 | 从环境变量或项目约定的配置入口加载开发、测试和生产设置。本地可用 `.env`，应用可在 `config.py` 中集中组织配置。通过受控渠道注入密钥，日志中避免记录凭据，容器中输出可关联的日志以便收集。 |
| 缓存和后台任务 | 对测得的热点查询评估 Redis，验证命中、隔离和写后失效。简单且允许丢失的工作可使用进程内后台任务。导出、文件导入或邮件等操作需要持久化或独立重试时，评估 Celery 等独立队列。验证主请求响应时间及任务的完成和失败。 |
| 异步和文件上传 | 在依赖支持的情况下试验异步 I/O，确认阻塞调用的处理方式，按相同数据、并发和负载比较延迟与错误率。需要上传时，确定大小和类型限制、存储位置、访问权限及失败清理。 |

## 工程化与交付

1. 用 `/ping` 或项目约定的入口验证 HTTP 连通性。再做一个具备输入校验、业务逻辑、持久化和响应的真实用例。交付时给出启动方法和可检验的结果。
2. 用项目现有测试框架验证关键业务及接口行为。Python 可用 pytest，HTTP API 用 OpenAPI 或现有文档说明契约。涉及登录、权限和写入时，按风险覆盖失败路径和数据一致性。
3. 需要容器和多服务环境时，用 `Dockerfile` 构建镜像、用 Compose 验证调用链。按 WSGI 或 ASGI 选择兼容的应用服务器。
4. 验证健康检查、日志和关键指标。按已有环境选择 Prometheus、Grafana 或集中日志方案。目标环境采用 Kubernetes 时，核对 `Deployment`、`Service` 与配置，检查服务发现、滚动更新和扩缩容。使用横向自动扩缩容时检查目标指标与实际副本数。就绪探针影响服务流量，存活探针判断是否需要重启容器。
5. 性能优化先记录基线，用代表性查询分析慢 SQL 和索引，再在相同数据量与负载下对比尾延迟、吞吐和错误率。按实测需求引入限流、超时、熔断或限次重试。业务边界、扩容或交付节奏有明确需求时再拆分服务。
6. 针对改动涉及的风险检查参数化查询、输出转义、基于 Cookie 的会话所需的 CSRF 防护、HTTPS 和密钥管理。用实际接口或页面行为验证，记录适用的失败分支。
