# 前后端项目目录规范与仓库模板

**初始化项目、新增目录和重构项目都必须遵循下方[完整目录树](#完整目录树)。** 目录方案、代码示例和实际文件使用相同路径。用户只提出功能需求时，也要先确定业务领域和文件职责。

## 如何应用目录规范

| 任务 | 执行方式 |
| --- | --- |
| 初始化项目、搭建脚手架 | 确定应用根目录和首个用例。按树创建能运行、能验证该用例的最小分支。前后端同仓共用一个项目根目录。 |
| 新增目录、页面、接口、工具或业务模块 | 先定位所属领域，只复用符合本树的路径。已有布局不符时，新增代码按目标路径归位，旧代码仅迁移本次任务涉及的部分。 |
| 新增数据表、扩展增删改查或重构业务逻辑 | 遵循[领域四层与类文件](python-web.md#领域四层与类文件)规则。每张业务表在 `models/`、`schemas/`、`repository/`、`services/` 各对应一个类，每个类独占一个文件。 |
| 拆分、移动、重命名文件或重构项目 | 先列出旧路径、目标路径和调用方，按树迁移本次范围内的代码。同步修改导入、路由注册、依赖注入、测试、构建引用与文档，避免同一职责长期存在两套实现。 |
| 验收 | 对照目录树检查文件归属、跨领域引用和旧路径残留。验证受影响的功能、公开契约和构建产物，保留项目要求的全量测试和强制检查。 |

- **范围**　纯前端、纯后端或分仓项目只取对应分支，应用仓库已是根目录时不要重复嵌套 `frontend/` 或 `backend/`。已有项目的新增和重构部分同样执行本规范，不顺带迁移无关代码。
- **路径约束**　用户明确指定的路径、仓库强制约定或框架要求保留的入口仅影响对应位置。记录实际路径与树中职责的映射，其余部分仍按树组织。历史目录本身不构成例外。
- **领域命名**　按实际业务替换 `users`、`orders` 等示例名。前后端分别使用 `backend/app/domain/<领域>/` 和 `frontend/src/domain/<领域>/`，同一业务使用相同的 `snake_case` 领域名。保留所用分支的层级，不创建空目录、占位文件或同义目录。
- **按需启用**　持久化、后台任务、Agent、MCP、工具、项目技能、共享契约、容器和 CI 均按实际需求启用。按项目语言、框架和工具链选择文件扩展名及配置格式。

## 完整目录树

`project/` 表示同一个仓库根目录。示例使用 Python、Vue 3、TypeScript 和 Vite。树中列全可选分支，便于查找文件归属。

```text
project/                                          # 项目根目录
├── backend/                                      # 后端项目
│   ├── app/                                      # 后端应用源码
│   │   ├── routers/                              # REST API 路由、参数校验和 HTTP 响应处理
│   │   │   ├── users.py                          # 用户管理接口
│   │   │   ├── orders.py                         # 订单管理接口
│   │   │   ├── agents.py                         # Agent 配置及管理接口
│   │   │   ├── agent_runs.py                     # 启动、查询、取消 Agent 任务及订阅流式事件
│   │   │   ├── mcp.py                            # MCP 服务配置及管理接口
│   │   │   └── skills.py                         # 项目技能查询及管理接口
│   │   ├── domain/                               # 按业务领域组织代码，每个领域独立维护
│   │   │   ├── users/                            # 用户领域
│   │   │   │   ├── models/                       # 返回前端的用户实体
│   │   │   │   │   └── user.py                   # User 定义前端可见的用户字段
│   │   │   │   ├── schemas/                      # 与用户表结构对应的持久化记录
│   │   │   │   │   └── user_record.py            # UserRecord 映射 users 表结构
│   │   │   │   ├── repository/                   # 用户表的增删改查 SQL
│   │   │   │   │   └── user_repository.py        # UserRepository 负责 users 表的增删改查
│   │   │   │   └── services/                     # 用户业务逻辑处理层，负责校验、授权和事务
│   │   │   │       └── user_service.py           # UserService 处理登录、注册和资料管理
│   │   │   ├── orders/                           # 订单领域，包含订单表和订单明细表
│   │   │   │   ├── models/                       # 返回前端的订单与明细实体
│   │   │   │   │   ├── order.py                  # Order 定义订单响应字段
│   │   │   │   │   └── order_item.py             # OrderItem 定义订单明细响应字段
│   │   │   │   ├── schemas/                      # 订单与明细的持久化记录
│   │   │   │   │   ├── order_record.py           # OrderRecord 映射 orders 表结构
│   │   │   │   │   └── order_item_record.py      # OrderItemRecord 映射 order_items 表结构
│   │   │   │   ├── repository/                   # 按表封装订单与明细的增删改查 SQL
│   │   │   │   │   ├── order_repository.py       # OrderRepository 负责 orders 表的增删改查
│   │   │   │   │   └── order_item_repository.py  # OrderItemRepository 负责 order_items 表的增删改查
│   │   │   │   └── services/                     # 订单与明细的业务逻辑处理
│   │   │   │       ├── order_service.py          # OrderService 处理订单创建、查询、取消和事务
│   │   │   │       └── order_item_service.py     # OrderItemService 校验明细数量、计算行金额
│   │   │   ├── agents/                           # Agent 管理领域
│   │   │   │   ├── models/                       # 返回前端的 Agent 配置实体
│   │   │   │   │   └── agent.py                  # Agent 定义可公开的配置字段
│   │   │   │   ├── schemas/                      # Agent 配置持久化记录
│   │   │   │   │   └── agent_record.py           # AgentRecord 映射 agents 表结构
│   │   │   │   ├── repository/                   # Agent 配置表的增删改查 SQL
│   │   │   │   │   └── agent_repository.py       # AgentRepository 负责 agents 表的增删改查
│   │   │   │   └── services/                     # Agent 配置业务逻辑处理
│   │   │   │       └── agent_service.py          # AgentService 处理 Agent 创建、配置和权限管理
│   │   │   └── agent_runs/                       # Agent 任务领域
│   │   │       ├── models/                       # 返回前端的任务运行实体
│   │   │       │   └── agent_run.py              # AgentRun 定义可见的任务状态和结果
│   │   │       ├── schemas/                      # 任务运行持久化记录
│   │   │       │   └── agent_run_record.py       # AgentRunRecord 映射 agent_runs 表结构
│   │   │       ├── repository/                   # 任务运行表的增删改查 SQL
│   │   │       │   └── agent_run_repository.py   # AgentRunRepository 负责 agent_runs 表的增删改查
│   │   │       └── services/                     # 任务运行的业务逻辑处理
│   │   │           └── agent_run_service.py      # AgentRunService 处理任务启动、查询、取消和状态转换
│   │   ├── agent_harness/                        # Agent 运行框架
│   │   │   ├── runner.py                         # 执行模型与工具循环，控制超时、取消和步数
│   │   │   ├── context.py                        # 对话上下文和运行环境
│   │   │   ├── memory.py                         # Agent 记忆管理
│   │   │   ├── skill_loader.py                   # 索引、匹配和按需加载根目录下的技能
│   │   │   ├── prompt.py                         # 组装系统提示词和上下文
│   │   │   └── providers/                        # 大模型服务适配
│   │   │       ├── openai_client.py              # 调用 OpenAI 模型
│   │   │       └── anthropic_client.py           # 调用 Claude 模型
│   │   ├── mcp/                                  # MCP 协议接入与对外服务
│   │   │   ├── server.py                         # 向外部客户端提供 MCP 服务
│   │   │   ├── client.py                         # 连接和调用外部 MCP 服务
│   │   │   ├── manager.py                        # 管理 MCP 连接及生命周期
│   │   │   └── transport.py                      # 适配 MCP 通信传输方式
│   │   ├── tools/                                # Agent 和 MCP 共用的工具层
│   │   │   ├── registry.py                       # 注册工具名和参数契约
│   │   │   ├── dispatcher.py                     # 校验参数、检查调用权限并分派工具
│   │   │   ├── users.py                          # 将用户工具调用适配到用户领域服务
│   │   │   └── orders.py                         # 将订单工具调用适配到订单领域服务
│   │   ├── middleware/                           # HTTP 公共中间件
│   │   │   ├── auth.py                           # 请求身份认证
│   │   │   ├── logging.py                        # 请求日志和链路追踪
│   │   │   └── exceptions.py                     # 统一映射 HTTP 异常
│   │   ├── integrations/                         # 接入第三方服务
│   │   │   ├── payment.py                        # 支付平台适配
│   │   │   └── notification.py                   # 消息通知服务适配
│   │   ├── tasks/                                # 后台任务入口
│   │   │   ├── export.py                         # 数据导出任务
│   │   │   └── cleanup.py                        # 过期数据清理任务
│   │   ├── utils/                                # 跨领域通用辅助函数
│   │   │   ├── datetime_helpers.py               # 日期、时间和时区处理
│   │   │   └── file_helpers.py                   # 通用文件处理
│   │   ├── config.py                             # 加载并校验环境变量和应用配置
│   │   └── session.py                            # 管理数据库连接池，按请求或任务创建并释放会话
│   ├── migrations/                               # 数据库结构版本迁移
│   ├── tests/                                    # 后端自动化测试
│   │   ├── domain/                               # 各业务领域的服务和仓储测试
│   │   ├── routers/                              # HTTP 接口测试
│   │   ├── agent_harness/                        # Agent 运行框架测试
│   │   ├── mcp/                                  # MCP 协议及连接测试
│   │   └── tools/                                # 工具调用及权限测试
│   ├── main.py                                   # 启动应用、组装依赖和注册入口
│   ├── pyproject.toml                            # Python 依赖及工程配置
│   └── Dockerfile                                # 后端容器构建配置
├── frontend/                                     # 前端项目
│   ├── src/                                      # 前端应用源码
│   │   ├── domain/                               # 按业务领域组织页面、交互和数据
│   │   │   ├── users/                            # 用户领域
│   │   │   │   ├── api.ts                        # 封装用户接口请求
│   │   │   │   ├── types.ts                      # 用户数据类型
│   │   │   │   ├── store.ts                      # 用户领域内跨页面共享的状态
│   │   │   │   ├── composables/                  # 用户业务交互逻辑
│   │   │   │   ├── components/                   # 用户专用组件
│   │   │   │   │   └── UserTable.vue             # 用户列表表格
│   │   │   │   └── views/                        # 用户业务页面
│   │   │   │       ├── UserList.vue              # 用户列表页面
│   │   │   │       └── UserDetail.vue            # 用户详情页面
│   │   │   ├── orders/                           # 订单领域
│   │   │   │   ├── api.ts                        # 封装订单接口请求
│   │   │   │   ├── types.ts                      # 订单数据类型
│   │   │   │   ├── components/                   # 订单专用组件
│   │   │   │   └── views/                        # 订单管理页面
│   │   │   ├── agents/                           # Agent 管理领域
│   │   │   │   ├── api.ts                        # Agent 管理接口请求
│   │   │   │   ├── types.ts                      # Agent 配置类型
│   │   │   │   ├── components/                   # Agent 配置组件
│   │   │   │   └── views/                        # Agent 创建和管理页面
│   │   │   ├── agent_runs/                       # Agent 执行领域
│   │   │   │   ├── api.ts                        # 启动、查询及取消任务
│   │   │   │   ├── types.ts                      # 任务状态和消息类型
│   │   │   │   ├── store.ts                      # 会话及任务共享状态
│   │   │   │   ├── composables/                  # 流式响应、重连和取消逻辑
│   │   │   │   ├── components/                   # 消息、工具调用和进度组件
│   │   │   │   └── views/                        # Agent 对话及执行页面
│   │   │   ├── mcp/                              # MCP 服务配置及管理界面
│   │   │   └── skills/                           # 项目技能列表及管理界面
│   │   ├── api/                                  # 跨领域共用的网络请求能力
│   │   │   ├── client.ts                         # 请求封装、超时、取消和错误处理
│   │   │   └── stream.ts                         # 公共流式通信处理
│   │   ├── components/                           # 跨领域复用的通用组件
│   │   ├── composables/                          # 跨领域复用的交互逻辑
│   │   ├── stores/                               # 全局登录状态和应用设置
│   │   ├── router/                               # 路由注册、导航和访问提示
│   │   ├── layouts/                              # 公共页面布局
│   │   ├── assets/                               # 图片、字体和图标资源
│   │   ├── styles/                               # 全局样式、主题和样式变量
│   │   ├── utils/                                # 通用辅助函数
│   │   ├── App.vue                               # 应用根组件
│   │   └── main.ts                               # 初始化应用和注册插件
│   ├── tests/                                    # 前端自动化测试
│   │   ├── unit/                                 # 业务逻辑和组件测试
│   │   └── e2e/                                  # 浏览器端到端测试
│   ├── index.html                                # HTML 入口
│   ├── package.json                              # 前端依赖和执行脚本
│   ├── tsconfig.json                             # TypeScript 配置
│   ├── vite.config.ts                            # 开发服务器及构建配置
│   └── Dockerfile                                # 前端容器构建配置
├── skills/                                       # 随应用发布的项目技能库
│   ├── user-profile-summary/                     # 用户资料摘要技能
│   │   ├── SKILL.md                              # 技能说明、执行步骤及输出要求
│   │   ├── references/                           # 技能参考资料
│   │   ├── scripts/                              # 技能专用辅助脚本
│   │   └── assets/                               # 技能模板和资源
│   └── order-analysis/                           # 订单分析技能
│       ├── SKILL.md                              # 订单分析流程
│       └── references/                           # 订单分析规则及指标定义
├── contracts/                                    # 前后端共享的机器可读契约
│   ├── errors.json                               # 业务错误码
│   ├── agent_events.json                         # Agent 流式事件定义
│   └── task_status.json                          # 任务状态和枚举定义
├── docs/                                         # 项目技术文档
│   ├── architecture.md                           # 项目架构、模块职责和依赖方向
│   ├── api/                                      # HTTP 接口及业务契约文档
│   ├── agent.md                                  # Agent 运行机制及开发规范
│   ├── mcp.md                                    # MCP 接入及工具开发规范
│   └── skills.md                                 # 技能编写和维护规范
├── scripts/                                      # 项目级工程自动化脚本
│   ├── setup.py                                  # 开发环境初始化
│   └── check.py                                  # 项目规范及一致性检查
├── .github/                                      # GitHub 工程管理配置
│   └── workflows/                                # 自动化测试、构建及发布流程
│       ├── backend.yml                           # 后端自动化检查
│       └── frontend.yml                          # 前端自动化检查
├── AGENTS.md                                     # AI 编程助手的项目开发约定
├── README.md                                     # 项目介绍、安装、启动和使用说明
├── CHANGELOG.md                                  # 项目版本变更记录
├── .env.example                                  # 环境变量示例，禁止填写真实密钥
├── .gitignore                                    # Git 忽略规则
└── docker-compose.yml                            # 前后端、数据库等服务编排
```

## 新增业务示例

以订单查询为例，下面的路径均从项目根目录开始。新增其他业务时替换领域名，沿用相同的职责划分。

| 需要实现的功能 | 文件位置 |
| --- | --- |
| 订单列表页面和请求 | `frontend/src/domain/orders/views/OrderList.vue` 调用 `frontend/src/domain/orders/api.ts`，复用 `frontend/src/api/client.ts`。 |
| 接口与权限 | `backend/app/routers/orders.py` 校验输入，调用 `backend/app/domain/orders/services/order_service.py` 中的 `OrderService`。该服务决定可见范围。 |
| 读取订单 | `backend/app/domain/orders/repository/order_repository.py` 中的 `OrderRepository` 读取 `OrderRecord`。服务仅将获准展示的字段组装到 `Order` 返回前端。 |
| 保存订单和明细 | `OrderService` 管理事务，`OrderItemService` 校验明细。两个服务分别通过 `OrderRepository`、`OrderItemRepository` 写入对应的表，共用同一事务。 |
| 扩展为工具 | 需要提供工具时，在 `backend/app/tools/orders.py` 适配同一个查询服务，并注册工具。无需复制查询与授权逻辑。 |

详见[后端与前端职责](python-web.md#项目目录与职责)、[Python 类文件规则](python-web.md#python-类文件规则)和[Agent、MCP 与项目技能](python-web-agent.md)。

## 仓库规范模板

将适用条目合并到项目根 `AGENTS.md`，填入项目真实路径和必要例外。较长的目录说明可放在 `docs/architecture.md` 并从根文件链接。

```markdown
## 目录规范

初始化项目、新增目录、扩展业务、拆分文件和重构项目均遵循本节。按需创建实际使用的分支，保持同一职责只有一个归属位置。重构需更新引用、测试和文档，验证受影响的接口及构建。

### Python 类

- 项目自有的每个 Python 后端类独占一个 `.py` 文件，文件名使用类名的 `snake_case`。
- 每个文件最多声明一个类，禁止嵌套类。`__init__.py` 可重导出类，不定义类。
- 适用于响应实体、表结构映射类、读写映射类、业务服务类、数据类、枚举和异常。Vue 和 TypeScript 类不适用。第三方及生成代码不手工改写。
- 修改旧的多类文件时，拆出其中全部项目自有类，同步更新导入和引用。例外须由用户或项目规范明确允许，并记录在本节。

### 后端与数据访问

- `backend/main.py` 组装应用，`backend/app/config.py` 加载配置，`backend/app/routers/` 定义 HTTP 路由和请求、响应契约。
- **每张业务表在四层各对应一个类，每个类独占一个文件。** 以 `users` 表为例，以下四个文件均位于 `backend/app/domain/users/` 下。
- `models/user.py` 只定义 `User`，负责返回前端的实体结构。只返回获准展示的字段。
- `schemas/user_record.py` 只定义 `UserRecord`，负责映射数据库表结构。使用 ORM 时在这里定义映射。
- `repository/user_repository.py` 只定义 `UserRepository`，集中封装该表全部增删改查 SQL 或 ORM 操作。禁止将查询和写入拆到不同类或文件。
- `services/user_service.py` 只定义 `UserService`。登录、注册和资料管理都是该类的方法。服务负责业务校验、资源授权和事务，通过仓储读写数据库，跨领域调用公开服务。
- `backend/app/session.py` 管理连接池和会话。涉及多张表时，服务层协调各表仓储并统一管理事务。迁移放在 `backend/migrations/`。
- 后端测试放在 `backend/tests/`，按领域或入口组织。

### 前端

- 业务页面、专用组件和交互逻辑分别放在 `frontend/src/domain/<领域>/` 下的 `views/`、`components/`、`composables/`。本领域请求、类型和共享状态分别放在 `api.ts`、`types.ts`、`store.ts`。
- `frontend/src/api/` 只封装通用网络能力。跨领域组件、交互逻辑和全局状态分别归 `frontend/src/components/`、`frontend/src/composables/`、`frontend/src/stores/`。局部状态留在使用处。
- 前端测试放在 `frontend/tests/`。前后端共享的机器可读契约放在根目录 `contracts/`，变更时同步验证两端。

### Agent、MCP 与项目技能

- `backend/app/domain/agents/` 管理 Agent 配置，`backend/app/domain/agent_runs/` 管理任务生命周期，`backend/app/agent_harness/` 负责模型和工具执行循环。
- `backend/app/mcp/` 负责 MCP 服务端和客户端协议。`backend/app/tools/` 负责工具注册、参数校验、调用权限和分派。本地工具与 REST 入口共用领域服务。
- 项目技能放在根目录 `skills/<技能名>/SKILL.md`，随应用版本发布。前端的 `frontend/src/domain/skills/` 只负责管理界面。
```
