# Python Web 目录规范与仓库模板

**先按职责确定目录，再按业务命名文件。目录方案、代码示例和实际写入的文件必须使用同一套路径。可以省略未使用的分支，已使用的分支必须保留规定的目录名和层级。**

## 路径选择顺序

1. 用户明确指定路径时，按指定路径放置，例外仅限指定范围。
2. 已有项目优先遵守仓库目录规范。规范未写明时，沿用同类文件的既有位置。不得另建一套平行目录或顺带迁移旧代码。
3. 未约定的部分必须遵循下方[完整目录树](#完整目录树)。仓库只约定了应用根目录时，从实际应用根目录沿用树中的相对路径。禁止自行改名、合并层级或增加中间目录。

## 完整目录树

`repo/` 表示仓库根目录。下图以 `db_manager_web` 的用户管理和资料摘要为例，采用 Python REST 后端和 Vue 3 + Vite 前端。

- **固定目录**　前后端分离同仓项目的后端源码放在 `backend/app/`，前端源码放在 `frontend/src/`。纯后端、纯前端或分仓项目只取对应部分。
- **业务命名**　按实际领域、用例、类名和技能名替换示例中的业务名称。例如，订单查询路由放在 `backend/app/routers/orders.py`，业务逻辑放在 `backend/app/services/orders/query.py`。即使只有一个用例，也要保留服务层的 `orders/` 目录。
- **数据访问**　使用数据库时，`models/`、`schemas/` 和 `db/` 在 `backend/app/` 下并列，使用相同的领域目录名。HTTP 请求与响应结构归 `routers/`，内部持久化结构归 `schemas/`。后端类遵循[一类一文件规则](python-web.md#python-类文件规则)。
- **可选分支**　只创建当前用例需要的路径，不预建空目录或占位文件。未使用数据库时省略持久化分支。前端路由、共享状态、部署、[MCP 与 Agent](python-web-agent.md) 按需启用。
- **工具约定**　依赖清单、入口文件、配置扩展名和迁移格式遵循项目工具及仓库约定。各层职责见[目录职责说明](python-web.md#前后端分离项目的默认目录)。

```text
repo/
├── README.md                            # 安装和启动命令
├── AGENTS.md                            # 仓库工作约定和目录规范入口
├── docs/
│   ├── architecture.md                  # 目录职责、依赖方向和例外
│   └── api/
│       ├── users.md                     # 用户接口的字段、响应与错误
│       └── agent-runs.md                # Agent 接口和状态约定，启用 Agent 时
├── backend/
│   ├── app/
│   │   ├── config.py                    # 加载服务端配置，拒绝无效配置
│   │   ├── routers/                     # REST 接口
│   │   │   ├── users.py                 # 用户查询路由、请求参数和响应结构
│   │   │   └── agent_runs.py            # Agent 启动、查询、取消路由及 HTTP 契约，启用 Agent 时
│   │   ├── services/                    # 按领域组织业务规则、资源授权、用例编排和事务
│   │   │   ├── users/
│   │   │   │   └── profile.py           # 按访问权限提供用户资料
│   │   │   └── agent_runs/
│   │   │       └── lifecycle.py         # 任务授权、启动、查询与请求取消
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
│   │       ├── dispatcher.py            # 参数约束、调用授权与工具分派
│   │       └── user_profile.py          # 将 get_user_profile 调用适配到用户领域服务
│   ├── migrations/                      # 版本化数据库变更，使用数据库时
│   │   ├── 0001_create_users.sql        # 建立用户表
│   │   └── 0002_create_agent_runs.sql   # 建立 Agent 运行记录表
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
│   ├── index.html                       # Vite 的 HTML 入口
│   ├── package.json                     # 前端依赖、启动和构建脚本
│   └── vite.config.js                   # Vite 开发与构建配置
├── skills/                              # 项目技能，随应用版本发布，启用 Agent 时
│   └── user-profile-summary/
│       ├── SKILL.md                     # 适用任务、步骤、工具名和输出要求
│       └── references/
│           └── output-example.md        # 摘要输出示例
└── docker-compose.yml                   # 本地多服务编排，采用 Compose 时
```

## 仓库规范模板

将目录规范写入仓库时，只保留适用条目，写明已有路径约定和明确允许的例外，再合并到根 `AGENTS.md`。详细说明可放在根文件引用的 `docs/architecture.md`。见[仓库目录约定](python-web.md#仓库目录约定)。

```markdown
## 目录规范

新增、拆分或移动源码时，必须按以下职责和路径放置文件。同一职责只使用一个约定位置。只创建当前用例需要的分支，保留完整层级，禁止另建同义目录。新增目录或调整职责时同步更新本节或其引用的文档。

### Python 类

- 项目自有的每个 Python 后端类独占一个 `.py` 文件，文件名使用类名的 `snake_case`。
- 每个文件最多声明一个类，禁止嵌套类。`__init__.py` 可重导出类，不定义类。
- 适用于 ORM 实体、Pydantic 或 Schema 模型、数据类、枚举、异常和服务类。Vue 和 TypeScript 类不适用。第三方及生成代码不手工改写。
- 修改旧的多类文件时，拆出其中全部项目自有类，同步更新导入和引用。例外须由用户或项目规范明确允许，并记录在本节。

### 后端与数据访问

- `backend/main.py` 组装应用，`backend/app/config.py` 加载配置，`backend/app/utils/` 只放通用辅助函数。
- `backend/app/routers/` 定义 REST 路由、HTTP 请求与响应结构。业务规则交给领域服务。
- `backend/app/services/<领域>/` 集中处理业务规则、资源授权、用例编排和事务边界，供 REST、MCP 和 Agent 工具复用。
- 使用数据库时，在 `backend/app/` 下并列放置 `models/<领域>/`、`schemas/<领域>/` 和 `db/<领域>/`。同一领域在三处使用相同的目录名。
- 每张应用管理的表对应一个 ORM 实体类和一个内部持久化 Schema 类，分别独占文件，例如 `models/users/user.py` 和 `schemas/users/user_record.py`。`schemas/` 仅存放内部持久化结构。
- 服务通过 `db/<领域>/` 访问数据库。`db/session.py` 管理共享连接和会话。数据库迁移放在 `backend/migrations/`。

### 前端

以下路径相对于 `frontend/src/`。

- 页面放在 `views/<功能>/`，可复用组件放在 `components/<功能>/`。
- API 客户端和请求封装放在 `api/`，纯辅助函数放在 `utils/`。
- 启用客户端路由时使用 `router/`，跨页面共享状态放在 `stores/`，局部状态留在页面或组件中。

### MCP 与 Agent

- MCP 协议入口放在 `backend/app/mcp_server/`。启用 Agent 时，运行层放在 `backend/app/agent_harness/`，项目技能放在仓库根目录的 `skills/`。
- 两个入口都把工具调用交给 `backend/app/tools/`。工具层负责契约、参数约束和调用权限，并将请求适配到领域服务。
```
