# Python Web 目录树与仓库模板

以 `db_manager_web` 的用户管理和资料摘要为例。需要查文件职责时，先看[默认目录](python-web.md#前后端分离项目的默认目录)。把规范写进仓库时，可直接跳到 [AGENTS.md 模板](#仓库规范模板)。

## 如何使用示例

- **按用例建目录**　只创建首个实际用例需要的路径。纯前端、纯后端或分仓项目取适用部分。
- **按项目选工具**　这里采用 Python REST 后端和 Vue 3 + Vite 前端。依赖清单、入口、配置扩展名、迁移格式和测试位置以项目工具和约定为准。
- **按需启用能力**　有数据库时才需要持久化目录。路由、共享状态和部署配置按需添加。接入 MCP 或 Agent 时，见[工具调用与项目技能](python-web-agent.md)。

## 完整目录树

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
│   ├── migrations/                      # 版本化数据库变更，使用数据库时
│   │   ├── 0001_create_users.sql        # 建立用户表
│   │   └── 0002_create_agent_runs.sql   # 建立 Agent 运行记录表
│   ├── tests/
│   │   ├── unit/
│   │   │   ├── test_user_service.py     # 用户访问授权
│   │   │   └── test_agent_runner.py     # 超时、取消、步数耗尽
│   │   └── integration/
│   │       ├── test_users_api.py        # 用户接口、响应与权限
│   │       ├── test_agent_runs_api.py   # 启动、查询、取消及记录权限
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
│           └── output-example.md        # 摘要输出示例
└── docker-compose.yml                   # 本地多服务编排，采用 Compose 时
```

## 仓库规范模板

把下面的路径、职责和例外改成仓库的实际约定，再合并到根 `AGENTS.md`。详细说明也可放在 `docs/architecture.md`，由根文件链接。按[仓库采纳与验收](python-web.md#仓库采纳与验收)核对变更。

```markdown
## 目录规范

新增或移动源码前，先确认文件职责和目标路径。同类代码沿用约定目录，新增目录或调整职责时同步更新本节或其引用的文档。

### Python 类

- 后端源码和 Python 测试中的每个项目自有类独占一个 `.py` 文件，文件名使用类名的 `snake_case`。
- 每个文件最多声明一个类，禁止嵌套类。`__init__.py` 可重导出类，不定义类。
- 适用于 ORM 实体、Pydantic 或 Schema 模型、数据类、枚举、异常、服务类和测试类。Vue 和 TypeScript 类不适用。第三方及生成代码不手工改写。
- 修改旧的多类文件时，拆出其中全部项目自有类，并更新导入和测试。例外须由用户或项目规范明确允许，并记录在本节。

### 后端与数据访问

- `backend/app/routers/` 定义 REST 路由、请求与响应结构。
- `backend/app/services/<领域>/` 集中处理业务规则、资源授权、用例编排和事务边界，供 REST、MCP 和 Agent 工具复用。
- `backend/app/` 下的 `models/`、`schemas/` 和 `db/` 并列，按相同业务领域划分。
- 每张应用管理的表对应一个 ORM 实体类和一个内部持久化 Schema 类。分别放入独立文件，例如 `models/users/user.py` 和 `schemas/users/user_record.py`。
- 服务通过 `db/<领域>/` 访问数据库。`db/session.py` 管理共享连接和会话。

### 前端

在 `frontend/src/` 下，页面放入 `views/`，可复用组件放入 `components/`，API 客户端放入 `api/`，跨页面状态放入 `stores/`。

### MCP 与 Agent

- MCP 协议入口放在 `backend/app/mcp_server/`。启用 Agent 时，运行层放在 `backend/app/agent_harness/`，项目技能放在仓库根目录的 `skills/`。
- 两个入口都把工具调用交给 `backend/app/tools/`。工具层负责契约、参数校验和调用权限，并将请求适配到领域服务。
```
