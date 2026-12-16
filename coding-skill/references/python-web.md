# Python Web 项目结构与实施

| 当前任务 | 直接查看 |
| --- | --- |
| 新增类、修改多类模块或移动 Python 文件 | [Python 类文件规则](#python-类文件规则) |
| 新增数据表、定义响应实体、实现增删改查或重构业务逻辑 | [领域四层与类文件](#领域四层与类文件) · [数据库读写映射类](#数据库读写映射类) · [业务逻辑处理层](#业务逻辑处理层) |
| 设计项目、选择框架或跨层修改 | [请求链路与框架](#请求链路与框架) · [用户查询示例](#用户查询示例) |
| 初始化项目、新增目录、扩展业务、拆分文件或重构项目 | 先读[目录规范与完整目录树](python-web-layout.md)，再按[项目目录与职责](#项目目录与职责)确定文件归属。 |
| 将架构约定写入项目 | [仓库目录约定](#仓库目录约定) · [仓库规范模板](python-web-layout.md#仓库规范模板) |
| 接入 MCP、Agent 或项目技能 | [工具调用与项目技能](python-web-agent.md) |
| 开发或部署后端 | [后端核心能力](#后端核心能力) · [部署与运行规范](#部署与运行规范) |

## Python 类文件规则

**每个项目自有类独占一个 `.py` 文件。** 每个文件最多声明一个类，禁止嵌套类。`__init__.py` 可以重导出类，不定义类。

| 情况 | 处理方式 |
| --- | --- |
| 适用范围 | 项目自有的 Python 后端代码，包括响应实体、表结构映射类、读写映射类、业务服务类、数据类、枚举和异常。 |
| 新增或移动类 | 按业务领域和职责选择包。文件名使用类名的 `snake_case`，例如业务服务类 `AgentRunService` 放在 `backend/app/domain/agent_runs/services/agent_run_service.py`。 |
| 修改旧的多类模块 | 拆出该模块内的**全部项目自有类**，同步更新导入和引用。只处理本次涉及的模块。 |
| 不适用范围 | Vue 和 TypeScript 类不受此规则限制。第三方及生成代码不手工改写。 |
| 允许例外 | 只有用户或项目规范明确允许时才可例外，并记录在根 `AGENTS.md`。 |

## 领域四层与类文件

**一张业务表在 `models/`、`schemas/`、`repository/`、`services/` 各对应一个类。四个类分别放在四个文件中，每个文件只定义一个类。** 同一领域有多张表时，按表分别组织。新增方法前先查找本层已有的类，不按操作重复建类或拆文件。

以 `users` 表为例，以下路径相对于 `backend/app/domain/users/`。

| 层 | 文件 | 类名 | 职责 |
| --- | --- | --- | --- |
| 前端响应实体 | `models/user.py` | `User` | 定义返回前端的字段及类型，只包含接口允许展示的数据。 |
| 持久化表结构 | `schemas/user_record.py` | `UserRecord` | 对应 `users` 表的列、类型、主键和约束。使用 ORM 时由该类映射表结构。 |
| 数据库读写 | `repository/user_repository.py` | `UserRepository` | 集中实现 `users` 表的增删改查，封装参数化 SQL 或 ORM 操作。 |
| 业务逻辑处理 | `services/user_service.py` | `UserService` | 处理注册、登录、资料查询和修改，负责业务校验、资源授权及事务。 |

类名以单数业务名为基础，依次使用 `User`、`UserRecord`、`UserRepository`、`UserService` 这样的命名。文件名取类名的 `snake_case`。服务按权限提取返回字段，组装响应实体，禁止直接将数据库记录序列化给前端。

### 数据库读写映射类

**一张表只有一个 Repository 类。** 新增、删除、修改、查询都是这个类的方法。以 `UserRepository` 为例，`create()`、`delete()`、`update()`、`get_by_id()` 以及分页和批量读写全部放在同一个类中。只实现实际需要的方法，不生成占位操作。

同表 SQL 不得按读写方向或操作类型拆成多个类、文件或独立函数。重构时合并同表读写方法，同步更新调用方和测试。关联查询可联表或批量读取，避免逐行查询。

### 业务逻辑处理层

**`services/` 是业务逻辑处理层，每张业务表只对应一个 Service 类。** 路由、工具和后台任务调用业务服务，由服务通过 Repository 读写数据库。Service 不直接编写 SQL 或执行 ORM 读写。

- **扩展业务**　登录、注册、查询和修改资料分别由 `UserService` 的 `login()`、`register()`、`get_profile()`、`update_profile()` 处理。新增用户业务时在该类中增加方法，不按操作拆分类或文件。
- **多表业务**　`orders` 与 `order_items` 各有独立的四个类。创建订单时，`OrderService` 管理事务，调用 `OrderItemService` 校验明细并计算行金额。两个服务分别通过 `OrderRepository` 和 `OrderItemRepository` 写入对应的表，由 `OrderService` 统一提交或回滚。

## 请求链路与框架

| 职责 | 规范 |
| --- | --- |
| 请求契约 | 明确 HTTP 方法、路径、请求头、参数和正文。 |
| 接口层 | 路由负责协议、输入约束和入口权限。无效输入不得进入业务逻辑。 |
| 服务层 | 负责业务规则、资源授权、用例编排和事务边界，协调数据库、缓存与外部服务。 |
| 持久化层 | 仓储封装本领域的数据库读写，参与服务层划定的事务。缓存用于降低热点数据的访问成本。 |
| 响应契约 | 明确状态码、响应头和响应体。按客户端需要选择服务端返回 HTML 或客户端渲染 JSON。 |

已有项目沿用现有框架、依赖和团队惯例，具体用法以[项目版本对应的文档](integrations.md)为准。新项目按核心用例、数据模型、部署与维护成本选型。

- 需要轻量组合时可选 Flask。
- 以类型驱动的 API 和 OpenAPI 文档为主时可选 FastAPI。
- 需要内置 ORM、迁移和管理后台时可选 Django。

## 项目目录与职责

初始化、新增目录和重构都按[完整目录树](python-web-layout.md#完整目录树)组织。前后端按同一业务名划分 `domain/<领域>/`。以订单为例，查询和取消都归 `orders/`，新增一个用例无需新建领域。新领域从第一个实际用例开始，只建所需分支。

### 仓库根目录与文档

| 路径 | 内容 |
| --- | --- |
| `README.md`、`AGENTS.md` | 前者说明安装、启动和使用方式，后者记录开发约定、实际路径和例外。 |
| `docs/architecture.md`、`docs/api/` | 记录模块职责、依赖方向和接口语义。已有生成式文档时，链接接口并补充业务规则。 |
| `contracts/` | 存放两端都要读取或验证的错误码、任务状态和流式事件定义。变更时同步检查生产方和消费方。 |
| `skills/` | 存放随应用发布、由运行框架加载的[项目技能](python-web-agent.md#项目技能的维护)。 |
| `docker-compose.yml` | 使用 Compose 时定义多服务编排、构建上下文、网络与就绪条件。 |

### Python 后端

`backend/main.py` 读取配置、组装依赖并注册入口。`backend/pyproject.toml` 声明依赖与工程配置。以下路径相对于 `backend/app/`。

| 位置 | 职责 |
| --- | --- |
| `config.py`、`session.py` | 前者校验配置，密钥由环境提供。后者管理连接池和会话工厂，按请求或任务创建并释放会话。 |
| `routers/` | 定义 HTTP 路由，校验输入和入口权限，调用领域服务，按接口契约返回响应实体。 |
| `domain/<领域>/models/` | 定义返回前端的响应实体和可见字段。 |
| `domain/<领域>/schemas/` | 定义与数据库表结构对应的持久化记录和 ORM 映射。 |
| `domain/<领域>/repository/` | 集中封装每张表的增删改查 SQL 或 ORM 操作，参与服务指定的事务，不自行提交。 |
| `domain/<领域>/services/` | 业务逻辑处理层，负责业务规则、资源授权、用例编排和事务提交与回滚。 |
| `middleware/`、`integrations/`、`tasks/` | 分别处理 HTTP 公共逻辑、第三方服务适配和后台任务入口。任务复用领域服务。 |
| `utils/` | 仅放通用辅助函数。资料可见性、状态转换等业务规则留在领域服务中。 |

- **跨领域协作**　调用目标领域公开的服务，禁止直接操作其他领域的仓储或 ORM 实体，避免循环依赖。
- **使用数据库时**　按[领域四层与类文件](#领域四层与类文件)逐表检查类与文件的对应关系。迁移归 `backend/migrations/`，版本格式遵循项目迁移工具的约定。
- **启用 Agent 或 MCP 时**　`agent_harness/` 和 `mcp/` 通过 `tools/` 调用本地领域服务。外部工具由 MCP 客户端接入。详见[工具调用与项目技能](python-web-agent.md)。

### 前端领域与共享代码

以 Vue 3、TypeScript 和 Vite 为例，`frontend/index.html` 加载 `src/main.ts`，`App.vue` 提供应用根组件和页面出口。以下路径相对于 `frontend/src/`。

| 位置 | 职责 |
| --- | --- |
| `domain/<领域>/views/`、`domain/<领域>/components/` | 领域内的页面组织交互，专用组件接收数据并发出事件。例如 `domain/users/views/UserList.vue` 使用 `domain/users/components/UserTable.vue`。 |
| `domain/<领域>/api.ts`、`domain/<领域>/types.ts` | 封装本领域的请求和数据类型。通过公共客户端访问后端。 |
| `domain/<领域>/composables/`、`domain/<领域>/store.ts` | 复用本领域的交互逻辑，保存领域内跨页面共享的状态。筛选等局部状态留在使用处。 |
| `api/client.ts`、`api/stream.ts` | 统一处理请求配置、取消、错误映射和流式通信。 |
| `components/`、`composables/`、`stores/` | 只放跨领域复用的组件、交互逻辑和全局状态。 |
| `router/`、`layouts/` | 管理路由、导航和公共布局。最终访问权限由后端校验。 |
| `utils/`、`assets/`、`styles/` | 分别存放通用辅助逻辑、静态资源和全局样式。 |

`frontend/package.json` 声明依赖和执行脚本，`frontend/tsconfig.json` 配置类型检查，`frontend/vite.config.ts` 配置开发服务器与构建。

### 仓库目录约定

- 实际目录、职责和例外写入根 `AGENTS.md` 或其引用的 `docs/architecture.md`。可采用[仓库规范模板](python-web-layout.md#仓库规范模板)。
- 目录重构时，按[执行步骤](python-web-layout.md#如何应用目录规范)迁移受影响的实现与引用，保持调用方契约。后端验证领域和入口测试，前端验证相关单元测试、类型检查和构建，跨端变更还需验证接口与关键流程。
- 项目结构方案包含目录树、主要目录的代表性文件、调用关系、实际请求示例和本地启动方式。

## 用户查询示例

以 `GET /api/users/1` 为例。前端路径从 `frontend/src/` 开始，后端路径从 `backend/app/` 开始。使用 GraphQL 时按实际契约映射同样的职责。

| 步骤 | 谁在做什么 |
| --- | --- |
| 1. 发起请求 | 用户在 `UserTable.vue` 选中记录。`domain/users/views/UserList.vue` 调用 `domain/users/api.ts` 查询详情。 |
| 2. 路由与授权 | `routers/users.py` 把已认证身份和有效的用户 ID 传给 `domain/users/services/user_service.py` 中的 `UserService.get_profile()`，由服务检查访问权限。 |
| 3. 读取记录 | 服务调用 `domain/users/repository/user_repository.py` 中的 `UserRepository.get_by_id()`，查询 `users` 表并返回 `domain/users/schemas/user_record.py` 定义的 `UserRecord`。 |
| 4. 返回结果 | `UserService` 按权限选取 `username`、`role`、`last_login` 等字段，组装 `domain/users/models/user.py` 定义的 `User`，由路由返回前端。 |
| 5. 展示结果 | 页面显示名称和角色，用 `utils/formatDate.ts` 格式化登录时间。用户不存在或无权访问时，按接口契约显示相应提示。 |

## 后端核心能力

按用例选择相关项。接口契约、事务、缓存、限流和重试的通用规则见[后端、API 与运行时](backend.md)。

### 接口与权限

- **HTTP 契约**　沿用现有调用方契约，用 OpenAPI 或项目文档描述请求、响应和错误。按操作区分成功与失败状态，例如 `200`、`201`、`400`、`401`、`403`、`404`。
- **输入与异常**　在 HTTP 边界声明输入约束，可用 FastAPI 的 Pydantic 模型或 Flask 项目中的 Marshmallow。已知异常映射到稳定格式，日志关联请求和错误，响应避免暴露堆栈和敏感值。
- **认证与授权**　按契约选择会话、JWT 或外部身份提供方。按需用 OAuth 2.0 管理委托授权、RBAC 表达角色规则。注册时使用适合密码存储的哈希方案。
- **数据保护**　数据库查询使用参数绑定，输出按上下文转义。Cookie 会话按需启用 CSRF 防护，敏感数据通过 HTTPS 传输。

### 数据与任务

- **数据库**　按查询、约束和事务设计一对一、一对多或多对多关系。按框架选 SQLAlchemy、SQLModel 或 Django ORM。轻量本地环境可用 SQLite，MySQL 或 PostgreSQL 按部署、查询与并发特征选择。
- **缓存**　热点查询可使用 Redis。缓存键须隔离不同权限范围的数据，写入后按约定失效。
- **后台任务**　简单且允许丢失的工作可在进程内执行。导出、导入或邮件等需要持久化或独立重试时，可选 Celery 等独立队列。任务须有明确的完成和失败状态。
- **异步 I/O**　依赖支持异步调用时才采用异步 I/O，阻塞操作不得占用事件循环。
- **文件上传**　明确大小和类型限制、存储位置、访问权限及失败清理规则。

## 部署与运行规范

| 场景 | 要求 |
| --- | --- |
| 配置与日志 | 各环境使用独立配置。本地可用 `.env`，应用可在 `config.py` 组织配置。通过受控渠道注入密钥，日志可关联请求且不含凭据。 |
| 容器与多服务 | 按 WSGI 或 ASGI 选择兼容的应用服务器。用 `Dockerfile` 定义镜像，使用 Compose 时声明服务依赖和网络。容器日志须可收集。 |
| 运行监控 | 暴露服务健康状态和关键指标，沿用项目中的 Prometheus、Grafana 或集中日志方案。 |
| Kubernetes | 用 `Deployment` 管理副本和滚动更新，用 `Service` 提供服务发现。就绪探针控制流量接入，存活探针用于重启决策。横向自动扩缩容须有明确的目标指标。 |
| 性能与稳定性 | 按业务负载设置限流、超时、熔断或有限次重试。仅在业务边界、扩容或交付节奏有明确需求时拆分服务。 |
