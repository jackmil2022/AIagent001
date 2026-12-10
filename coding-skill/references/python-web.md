# Python 项目结构与实施

用于 Python Web 项目结构设计、实现、跨层改造、目录维护和部署验收。新增、拆分或移动 Python 类时，也按本参考的“一类一文件”规则组织模块。按 [Coding Skill 的工程原则](../SKILL.md#每个项目必须遵循的工程原则)确认客户端、关键用例、接口契约、数据存储和目标环境。API 契约、事务、缓存、限流和重试细节见[后端、API 与运行时](backend.md)。

## Python 类文件规则

- Python 后端源码及 Python 测试代码中的每个项目自有类必须独占一个 `.py` 文件。含类的文件最多声明一个类，禁止嵌套类。规则适用于 ORM 实体、Pydantic 或 Schema 模型、数据类、枚举、异常、服务类和测试类，不适用于 Vue 或 TypeScript 类。第三方及生成代码不手工改写。
- 文件名使用类名的 `snake_case`，并放入对应职责和领域包。例如 `AgentRun` 放在 `agent_runs/agent_run.py`。`__init__.py` 可以重导出类，但不定义类。
- 新增类时新建独立模块。修改包含多个类的旧模块时，将其中全部项目自有类拆到各自文件，并更新导入和测试。只处理本次涉及的模块，不扩大到无关目录。只有用户或项目规范明确允许时才例外，并记录在根 `AGENTS.md`。
- 交付前检查本次新增、修改或移动的 Python 文件。确认每个含类文件最多一个类、文件名与类名匹配，并验证导入和相关测试。

交付项目结构方案时，给出与需求匹配的目录树。为每个主要目录列出有代表性的子目录和文件，说明文件放在哪里、由谁调用、负责什么。用实际业务请求串起各层，并列出本地启动和验收步骤。

## 整理请求链路与选择框架

选一个真实用例，确认客户端发出的 HTTP 方法、路径、请求头、参数或正文。确定服务端的路由、输入校验、业务规则以及对数据库、缓存或外部服务的调用。定义响应状态码、响应头和响应体。按客户端需求选择服务端返回 HTML 或由客户端渲染 JSON。

把职责落实到三处。请求处理负责协议与输入。业务逻辑负责规则、授权及用例编排。持久化负责长期保存数据，缓存服务于访问性能。博客和内容管理、订单系统、面向多端的数据接口及内部工具都可按这条链路拆解，再根据业务边界选择实现。

有既有生态时沿用现有框架、依赖和团队惯例。新项目可按需求比较 Flask 的轻量组合、FastAPI 的类型驱动 API 和 OpenAPI 文档，以及 Django 的内置 ORM、迁移和管理后台。用一个核心用例验证选择，纳入数据模型、输入校验、测试、部署和维护成本。具体库用法按项目版本确认。

## 前后端分离项目的默认目录

新建 Python Web 前后端分离同仓项目时，若用户或仓库未指定其他布局，使用 `backend/` 和 `frontend/` 作为两个应用根。下图以 `db_manager_web` 的用户管理和用户资料摘要为例，展示 Python REST 后端、Vue 3 + Vite 前端、MCP、Agent Harness 和项目技能在同一仓库里的完整布局。文件名用于说明归属。目录随首个实际用例创建，图中标记「启用能力时」的路径按需采用。纯后端、纯前端和分仓项目只采用适用部分。采用不同框架时，在仓库内记录实际路径与职责的对应关系。已有项目以仓库约定和实际路径为基线，历史差异可记录在目录规范中。目录迁移单独安排。

```text
repo/
├── README.md                            # 安装、启动和验证命令
├── AGENTS.md                            # 仓库工作约定和目录规范入口
├── docs/
│   ├── architecture.md                  # 目录职责、依赖方向和例外
│   └── api/
│       ├── users.md                     # 用户接口的字段、响应与错误
│       └── agent-runs.md                # Agent 接口和状态约定，启用 Agent 时
├── backend/
│   ├── app/
│   │   ├── config.py                    # 读取并校验服务端配置
│   │   ├── routers/                     # REST 接口
│   │   │   ├── users.py                 # 用户查询路由、请求参数和响应结构
│   │   │   └── agent_runs.py            # Agent 启动、查询、取消路由及 HTTP 契约，启用 Agent 时
│   │   ├── services/                    # 按领域组织业务规则、资源授权、用例编排和事务
│   │   │   ├── users/
│   │   │   │   └── profile.py           # 查询用户并检查资料访问权限
│   │   │   └── agent_runs/
│   │   │       └── lifecycle.py         # 检查任务权限、启动、查询与请求取消
│   │   ├── models/                      # 按领域和类名组织 ORM 实体，每类一文件，使用数据库时
│   │   │   ├── users/
│   │   │   │   └── user.py              # User ORM 实体类
│   │   │   └── agent_runs/
│   │   │       └── agent_run.py         # AgentRun ORM 实体类
│   │   ├── schemas/                     # 按领域和类名组织持久化 Schema，每类一文件，使用数据库时
│   │   │   ├── users/
│   │   │   │   └── user_record.py       # UserRecord 持久化 Schema 类
│   │   │   └── agent_runs/
│   │   │       └── agent_run_record.py  # AgentRunRecord 持久化 Schema 类
│   │   ├── db/                          # 共享会话及各领域的数据库访问，使用数据库时
│   │   │   ├── session.py               # 创建并按请求或任务释放会话
│   │   │   ├── users/
│   │   │   │   └── queries.py           # 查询用户记录
│   │   │   └── agent_runs/
│   │   │       └── records.py           # 写入和查询 Agent 运行记录
│   │   ├── utils/                       # 通用辅助函数
│   │   │   └── datetime_helpers.py      # 统一时间处理
│   │   ├── mcp_server/                  # 对外 MCP 入口，启用 MCP 时
│   │   │   └── server.py                # 入口认证、tools/list、tools/call
│   │   ├── agent_harness/               # Agent 运行层，启用 Agent 时
│   │   │   ├── runner.py                # 模型与工具循环、超时、取消、步数预算
│   │   │   ├── skill_loader.py          # 技能索引、选择与按需加载
│   │   │   └── providers/
│   │   │       └── model_client.py      # 模型调用适配与上游错误映射
│   │   └── tools/                       # MCP 和 Harness 共用的工具接口，启用其一时
│   │       ├── registry.py              # 工具名与参数契约
│   │       ├── dispatcher.py            # 校验参数与工具调用权限，分派给工具适配器
│   │       └── user_profile.py          # 将 get_user_profile 调用适配到用户领域服务
│   ├── migrations/                     # 版本化数据库变更，使用数据库时
│   │   ├── 0001_create_users.sql         # 建立用户表
│   │   └── 0002_create_agent_runs.sql   # 建立 Agent 运行记录表
│   ├── tests/
│   │   ├── unit/
│   │   │   ├── test_user_service.py     # 用户访问授权
│   │   │   └── test_agent_runner.py     # 超时、取消、步数耗尽
│   │   └── integration/
│   │       ├── test_users_api.py        # 用户接口、响应与权限
│   │       ├── test_agent_runs_api.py    # 启动、查询、取消及记录权限
│   │       └── test_mcp_tools.py        # 工具发现、参数校验及权限
│   ├── main.py                          # 组装应用与入口
│   └── requirements.txt
├── frontend/                            # Vue 3 + Vite
│   ├── src/
│   │   ├── main.js                      # 创建并挂载 Vue 应用
│   │   ├── App.vue                      # 应用布局和页面出口
│   │   ├── router/
│   │   │   └── index.js                 # URL 与页面的映射，采用客户端路由时
│   │   ├── api/                         # 后端 API 客户端与请求封装
│   │   │   ├── client.js                # 请求配置、取消和错误映射
│   │   │   ├── users.js                 # 用户列表与详情请求
│   │   │   └── agentRuns.js             # 启动、查询与取消 Agent 运行
│   │   ├── views/                       # 页面入口
│   │   │   ├── users/
│   │   │   │   └── UserListView.vue     # 用户列表、筛选和状态展示
│   │   │   └── agent/
│   │   │       └── AgentRunView.vue     # 发起任务、显示进度与结果
│   │   ├── components/                  # 可复用界面组件
│   │   │   ├── users/
│   │   │   │   └── UserTable.vue        # 渲染用户表格并发出选中事件
│   │   │   └── agent/
│   │   │       └── AgentRunStatus.vue   # 展示运行状态并发出取消事件
│   │   ├── stores/                      # 跨页面共享状态
│   │   │   └── session.js               # 多页面共用的登录用户信息
│   │   └── utils/                       # 纯辅助逻辑
│   │       └── formatDate.js            # 格式化界面展示时间
│   ├── tests/
│   │   ├── unit/
│   │   │   └── users-api.test.js        # 校验请求参数与错误映射
│   │   └── e2e/
│   │       ├── users.spec.js            # 验证浏览器端用户查询
│   │       └── agent-runs.spec.js       # 验证发起任务、状态反馈和取消
│   ├── index.html                       # Vite 的 HTML 入口
│   ├── package.json                     # 前端依赖、启动和构建脚本
│   └── vite.config.js                   # Vite 开发与构建配置
├── skills/                              # 项目技能，随应用版本发布，启用 Agent 时
│   └── user-profile-summary/
│       ├── SKILL.md                     # 适用任务、步骤、工具名和输出要求
│       └── references/
│           └── output-example.md       # 摘要输出示例
└── docker-compose.yml                    # 本地多服务编排，采用 Compose 时
```

同一仓库内，每类职责沿用一个约定位置。Vue 项目已采用 `views/` 时，新增页面继续放这里。启用 Agent 时，加入 `routers/agent_runs.py`、`services/agent_runs/`、`agentRuns.js`、`views/agent/`、`components/agent/` 及相关文档和测试。需要持久化运行记录时，加入 `models/`、`schemas/` 和 `db/` 下的 `agent_runs/` 及相关迁移。共享状态、路由配置和部署配置按需求引入。依赖清单、入口文件、配置文件扩展名、迁移格式和测试位置以选用的工具与仓库约定为准，实际差异写入目录规范。

### 仓库采纳与验收

初始化项目或采纳本规范时，把实际目录、职责及例外写进仓库根 `AGENTS.md`。规则较长时，把完整说明放在仓库内的 `docs/architecture.md`，由根 `AGENTS.md` 指向它。随代码一起提交，目录规则变更时同步更新。下面的条款可按实际路径合并进根 `AGENTS.md`。

```markdown
## 目录规范

新增或移动源码前，先确认文件职责和目标路径。REST 路由及其请求与响应结构在 `backend/app/routers/`。所有业务规则、资源授权、用例编排和事务边界在 `backend/app/services/<领域>/`，供 REST、MCP 和 Agent 工具复用。

Python 后端源码及 Python 测试代码中的每个自有类必须独占一个 `.py` 文件，文件名使用类名的 `snake_case`。每个文件最多声明一个类，不使用嵌套类。适用于 ORM 实体、Pydantic 或 Schema 模型、数据类、枚举、异常、服务类和测试类，不适用于 Vue 或 TypeScript 类。`__init__.py` 只重导出，不定义类。修改包含多个类的旧文件时拆分其中全部类，并更新导入和测试。第三方及生成代码不手工修改。例外必须由用户或项目规范明确允许，并记录在本节。

`backend/app/models/`、`backend/app/schemas/` 和 `backend/app/db/` 并列，按相同的业务领域划分。每张应用管理的表对应一个 ORM 实体类和一个内部持久化 Schema 类，两个类分别放在以类名 `snake_case` 命名的独立文件中，例如 `models/users/user.py` 和 `schemas/users/user_record.py`。服务通过 `db/<领域>/` 访问数据库，由 `db/session.py` 管理共享连接和会话。

前端页面在 `frontend/src/views/`，可复用组件在 `frontend/src/components/`，API 客户端在 `frontend/src/api/`，跨页面状态在 `frontend/src/stores/`。同类代码沿用约定目录。新增目录或变更职责时，同步更新本节或其引用的目录说明。

启用 Agent 时，运行层在 `backend/app/agent_harness/`，应用加载的项目技能在 `skills/`。MCP 协议入口在 `backend/app/mcp_server/`，将工具调用交给 `backend/app/tools/`。工具层负责契约、参数校验与工具调用权限，并将请求适配到对应的领域服务。
```

1. 开工前对照仓库约定和现有路径，确认新增文件的归属。交付前检查改动清单，确认前后端文件符合约定、每个类独占文件，并记录本次使用的例外。
2. 团队需要阻止目录偏离时，把路径规则及一类一文件规则纳入项目的 CI 必过检查。使用受版本管理的路径与变更清单作为输入，检查项目声明的必需入口、新增目录和明确禁止的并行目录。对新增、修改或移动的自有 Python 文件做静态检查，确保每个文件最多一个类且文件名与类名匹配。维护旧项目时可先检查新增和移动路径，历史例外记入仓库规则。文件职责和依赖方向由评审或架构测试核对。

### 仓库根目录与文档

| 路径 | 职责与文件示例 |
| --- | --- |
| `README.md` | 写清前后端安装、启动、测试命令，以及需要预先启动的服务。保留一条可在本地验证的用户查询路径。 |
| `AGENTS.md` 与 `docs/architecture.md` | `AGENTS.md` 给出仓库工作约定并链接架构说明。`architecture.md` 记录实际目录、职责、依赖方向与例外，并说明 REST、MCP、Agent 如何共用用户查询。 |
| `docs/api/` | `users.md` 记录用户列表和详情的请求参数、响应字段与错误。`agent-runs.md` 记录启动、查询、取消的契约与状态转换。已有生成式 API 文档时，这里可补充业务语义并链接对应接口。 |
| `docker-compose.yml` | 采用 Compose 时，在仓库根定义前端、后端和数据库如何一起启动，包括构建上下文、网络与健康检查。 |
| `skills/` | 存放随应用发布、由 Agent Harness 加载的项目技能。`user-profile-summary/` 中的 `SKILL.md` 定义任务，`references/output-example.md` 提供输出示例。 |

### Python 后端

`routers/` 直接调用领域服务。`mcp_server/` 和 `agent_harness/` 通过 `tools/` 调用领域服务。接口层校验协议、参数与入口权限，`services/<领域>/` 集中实现业务规则和资源授权。数据库访问统一经服务层调用 `db/<领域>/`，由数据访问模块使用同领域的 ORM 实体和持久化 Schema。

| 路径 | 职责与文件示例 |
| --- | --- |
| `backend/main.py` 与 `backend/requirements.txt` | `main.py` 读取配置、组装依赖并注册 REST 入口。启用 MCP 和 Agent 时组装相应运行组件并注入同一个工具调度器。`requirements.txt` 声明此示例的 Python 依赖，供本地和容器安装。 |
| `backend/app/config.py` | 从环境加载并校验服务端配置，例如数据库连接、项目技能目录和模型调用超时。密钥由运行环境提供。 |
| `backend/app/routers/` | `users.py` 定义用户查询入参和 HTTP 响应字段，接收 `GET /api/users/1`，校验参数，取得已认证身份并调用用户服务，再映射 HTTP 响应。`agent_runs.py` 按同样边界处理启动、查询和取消，定义对应的 HTTP 请求与响应结构。 |
| `backend/app/services/<领域>/` | `users/profile.py` 检查用户资料访问权限，调用 `db/users/queries.py` 查询记录，并提供调用者有权查看的字段。`agent_runs/lifecycle.py` 校验任务和运行记录的访问权限，编排启动、查询与取消，并在持久化运行记录时调用 `db/agent_runs/records.py`。服务划定用例的事务边界，并负责提交或回滚。 |
| `backend/app/models/<领域>/` | 每个 ORM 实体类单独存放。`users/user.py` 中的 `User` 映射 `users` 表，`agent_runs/agent_run.py` 中的 `AgentRun` 映射 `agent_runs` 表。实体定义列、约束及相关映射。 |
| `backend/app/schemas/<领域>/` | 每个内部持久化 Schema 类单独存放，用于描述服务与数据访问模块之间传递的记录字段。`users/user_record.py` 定义 `UserRecord`，`agent_runs/agent_run_record.py` 定义 `AgentRunRecord`，后者包含运行 ID、发起者、状态及时间戳等字段。对外响应字段由接口契约和服务授权共同决定。 |
| `backend/app/db/` | `session.py` 管理共享连接及会话的获取和释放。`users/queries.py` 封装用户查询，`agent_runs/records.py` 封装运行记录的查询与写入。数据访问模块用 ORM 实体读写表，用内部 Schema 与服务交换记录，并参与服务划定的事务。 |
| `backend/migrations/` | `0001_create_users.sql` 创建 `users` 表，`0002_create_agent_runs.sql` 创建 `agent_runs` 表。使用实际项目迁移工具时，沿用其配置、目录和版本格式。 |
| `backend/app/utils/` | `datetime_helpers.py` 提供多个模块可共用的时间处理。用户资料可见性、记录状态转换等规则放在各自服务中。 |
| `backend/tests/unit/` | `test_user_service.py` 验证允许与拒绝访问。`test_agent_runner.py` 使用替身模型和工具验证步数上限、超时和取消。 |
| `backend/tests/integration/` | `test_users_api.py` 验证 HTTP 契约与权限。`test_agent_runs_api.py` 验证运行生命周期及记录归属。`test_mcp_tools.py` 验证工具发现、调用校验和资源授权。 |

### Vue 3 + Vite 前端

| 路径 | 职责与文件示例 |
| --- | --- |
| `frontend/index.html`、`frontend/src/main.js` 与 `frontend/src/App.vue` | 在此示例中，`index.html` 加载 `src/main.js`，`main.js` 创建并挂载 Vue 应用，`App.vue` 提供全局布局和页面出口。 |
| `frontend/src/router/` | `index.js` 将用户管理和 Agent 运行的 URL 映射到对应页面。页面权限提示可改善体验，访问权限由后端校验。 |
| `frontend/src/views/` | 按功能建立子目录。`users/UserListView.vue` 管理筛选、选中用户、加载和错误状态。`agent/AgentRunView.vue` 发起任务，通过 API 查询状态并显示结果。 |
| `frontend/src/components/` | `users/UserTable.vue` 接收用户列表并发出选中事件。`agent/AgentRunStatus.vue` 接收运行状态并发出取消事件。页面负责把事件转换为 API 调用。 |
| `frontend/src/api/` | `client.js` 统一请求配置、取消与错误映射。`users.js` 封装用户列表及详情接口。`agentRuns.js` 封装启动、查询和取消接口。 |
| `frontend/src/stores/` 与 `frontend/src/utils/` | `stores/session.js` 管理多个页面共用的登录用户信息，页面筛选等局部状态留在页面。`utils/formatDate.js` 格式化显示时间。 |
| `frontend/package.json` 与 `frontend/vite.config.js` | `package.json` 声明依赖和开发、构建、测试脚本。`vite.config.js` 维护开发代理及构建配置。 |
| `frontend/tests/unit/` 与 `frontend/tests/e2e/` | `unit/users-api.test.js` 验证请求参数和错误映射。`e2e/users.spec.js` 验证页面查询行为。`e2e/agent-runs.spec.js` 验证启动、状态反馈和取消。 |

### 请求链路与部署

用户在 `UserTable.vue` 选中一条记录后，`UserListView.vue` 调用 `api/users.js`，发出 `GET /api/users/1`。`routers/users.py` 校验请求并将已认证身份和用户 ID 传给 `services/users/profile.py`。服务检查资料访问权限，并通过 `db/users/queries.py` 读取 `users` 表。查询模块使用 `models/users/user.py` 中的 `User` 执行查询，以 `schemas/users/user_record.py` 中的 `UserRecord` 向服务返回查到的记录。服务提供授权后的资料，路由按 HTTP 契约返回 `username`、`role` 和 `last_login` 等字段。页面展示名称和角色，并用 `formatDate.js` 格式化登录时间。通过实际页面验证查询成功、用户不存在和无权访问时的显示。本例采用 REST，采用 GraphQL 的项目按实际契约映射这些职责。

采用 Compose 时，示例在根目录使用 `docker-compose.yml` 定义前端、后端、数据库等服务的本地启动配置。原文以 `docker-compose up` 为例。实际使用项目文档约定的命令，启动后确认前端可访问后端接口、后端可连接数据库。生产部署仍需按实际环境验证配置、健康检查和日志。

### MCP 与 Agent 工具调用链路

| 路径 | 职责与文件示例 |
| --- | --- |
| `backend/app/mcp_server/` | `server.py` 处理接入认证、协议请求和响应，把已认证身份传给工具调度器。单独启用 MCP 时，可以通过这一入口提供业务工具。传输和契约细节见 [MCP 服务](integrations.md#mcp-服务)。 |
| `backend/app/agent_harness/` | `runner.py` 组装上下文、管理模型和工具循环，并处理超时、取消和步数预算。`skill_loader.py` 根据任务选择技能并按需加载引用。`providers/model_client.py` 封装模型调用、调用超时和上游错误映射。 |
| `backend/app/tools/` | `registry.py` 登记稳定的工具名与参数契约。`dispatcher.py` 校验工具参数及调用权限，再调用对应适配器。`user_profile.py` 将 `get_user_profile(user_id)` 转成 `services/users/profile.py` 的用户服务调用，并按工具契约映射授权后的字段。 |

MCP 和 Agent 的 `get_user_profile(user_id)` 与 REST 的 `GET /api/users/1` 共用 `services/users/profile.py`。

1. **MCP 调用。** 外部客户端通过 `tools/list` 发现有权调用的工具。收到 `tools/call` 后，`mcp_server/server.py` 将工具名、参数和已认证的调用者身份交给 `tools/dispatcher.py`，并将结果或错误映射为 MCP 响应。
2. **Agent 调用。** `AgentRunView.vue` 通过 `api/agentRuns.js` 发起摘要任务。例如，`POST /api/agent-runs` 由 `routers/agent_runs.py` 接收，交给 `services/agent_runs/lifecycle.py` 校验任务权限并分配运行 ID。`runner.py` 持有后端传入的已认证身份。`skill_loader.py` 选中 `user-profile-summary` 并加载所需技能内容。模型提出工具调用后，`runner.py` 将调用交给同进程的 `tools/dispatcher.py`，再把工具结果返回给模型。页面可通过运行 ID 查询状态和结果，也可按接口约定请求取消。模型与工具循环在独立于数据库写事务的执行阶段运行，取消结果以运行状态为准。
3. **共用执行。** 调度器按注册契约校验参数和工具调用权限。`tools/user_profile.py` 将已认证身份和用户 ID 传给 `services/users/profile.py`。用户服务执行与 REST 相同的资源授权规则，并通过 `db/users/queries.py` 查询用户资料。

启动后用实际 MCP 客户端调用 `tools/list` 和 `tools/call`，并从 REST 和 Agent 入口查询同一条用户记录。验证同一身份的资源授权结果一致，同时覆盖无权限工具、无效参数、Agent 超时和取消。分别测量普通查询延迟和 Agent 运行完成耗时。提供流式反馈时，另外测量 Agent 首个事件耗时。

### 项目技能的维护

- 在仓库根目录 `skills/` 下按业务任务建子目录。`SKILL.md` 的 `name` 与目录名一致，`description` 写明适用场景，正文维护任务步骤、使用的工具名和输出要求。示例和详细资料放在该技能的 `references/` 下。
- 本例的 `user-profile-summary/SKILL.md` 指明何时调用 `get_user_profile`，以及如何根据工具返回的资料生成摘要。`user-profile-summary/references/output-example.md` 用虚构用户名、角色和最近登录时间展示输出格式。仓库根 `AGENTS.md` 则记录开发者与编码 Agent 参与维护时使用的工作约定。
- Harness 先索引 `name` 和 `description`，命中后读取 `SKILL.md` 正文，需要时再读取引用文件。工具层检查调用工具的权限，领域服务检查访问目标资源的权限。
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
