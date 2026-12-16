---
name: coding-skill
description: >-
  代码设计、开发、修改与排错。初始化项目、搭建脚手架、设计目录架构、新增目录或业务模块、拆分或移动文件、重构项目和迁移代码时使用。
  适用于前端、后端及前后端同仓项目的文件归属、domain 业务划分、Python Web、REST API、Agent、MCP、项目 Skills 和外部服务集成。
  新建页面、配置前端页面路由、修改导航守卫、处理路由参数和页面跳转、联调前后端接口时使用。
  设计或排查前后端全局异常处理、统一错误响应、业务错误码、请求失败、登录失效、超时重试和异常日志时使用。
  新增数据表、定义前端响应实体和表结构、实现增删改查（CRUD）、编写或重构 Repository 读写映射类及 Service 业务逻辑时使用。
  不用于纯文案或维护本 Skill 自身。
---

# 代码开发规范

遵守项目的业务规则、工具约定和权限边界。业务规则冲突时，先明确适用规则。只读取当前任务需要的规范，同一任务复用已有资料。

## 先确定代码放在哪里

**初始化项目、新增目录、扩展业务或重构项目时，必须先读[目录规范与完整目录树](references/python-web-layout.md)，再确定路径。** 即使用户只提出功能需求，只要需要新增、拆分、移动或重命名文件，也要遵循这套架构。

- 后端业务放在 `backend/app/domain/<领域>/`，前端业务放在 `frontend/src/domain/<领域>/`。项目技能归根目录 `skills/`。
- **前端页面路由由全局统一注册，各领域独立维护。** 新增页面、修改跳转或重构路由时，先读[前端页面路由](references/python-web.md#前端页面路由)。每个有独立页面的领域在 `frontend/src/domain/<领域>/routes.ts` 定义页面映射，由 `frontend/src/router/index.ts` 汇总。后端 HTTP 接口归 `backend/app/routers/`。
- **一张业务表在四层各对应一个类，每个类独占一个文件。** `models/` 定义返回前端的实体，`schemas/` 映射数据库表结构，`repository/` 的一个读写映射类集中实现该表的全部增删改查，`services/` 的一个业务服务类集中处理相关业务逻辑。扩展功能时先复用对应类。
- **新增接口、处理请求失败或重构异常处理时，先读[前后端全局异常处理](references/python-web-errors.md)。** 共享错误码归 `contracts/errors.json`。业务服务判断失败原因，各入口按协议转换，前端对同一失败只提示一次。
- 目录方案、示例和实际文件使用同一路径。只创建本次需要的分支。重构时核对原路径与目标路径，更新引用并验证受影响的功能。

## 按任务查阅规范

| 任务 | 相关规范 |
| --- | --- |
| 选择 IDE 或终端，读取或修改项目文件 | [项目工具使用](references/tool-use.md) |
| 新增页面路由、处理登录跳转和动态参数、联调前后端接口 | [前端页面路由](references/python-web.md#前端页面路由) · [前后端交互流程](references/python-web.md#前后端交互流程) · [路由验收](references/python-web.md#路由验收) |
| 定义错误码、统一异常响应、排查请求失败或重复提示 | [后端全局异常处理](references/python-web-errors.md#后端全局异常处理) · [前端全局异常处理](references/python-web-errors.md#前端全局异常处理) · [异常处理验收](references/python-web-errors.md#异常处理验收) |
| 设计 REST 接口，处理数据库、缓存、队列或选择运行时 | [后端核心能力](references/python-web.md#后端核心能力) · [查询 Bun、Node 等运行时的版本文档](references/integrations.md#文档来源) |
| 新增数据表、定义响应实体、编写 SQL 或业务逻辑、重构领域代码 | [领域四层与类文件](references/python-web.md#领域四层与类文件) · [数据库读写映射类](references/python-web.md#数据库读写映射类) · [业务逻辑处理层](references/python-web.md#业务逻辑处理层) |
| 新增、拆分、移动 Python 类，或修改已有的多类模块 | [Python 类文件规则](references/python-web.md#python-类文件规则) |
| 初始化项目、新增目录、划分业务领域、重构或迁移项目 | [完整目录树](references/python-web-layout.md#完整目录树) · [仓库规范模板](references/python-web-layout.md#仓库规范模板) |
| 设计 Python Web 请求链路、安排前后端职责或配置部署环境 | [项目结构与实施](references/python-web.md) |
| 让 REST、MCP 和 Agent 共用业务服务，维护项目技能 | [MCP 与 Agent 调用链路](references/python-web-agent.md) |
| 集成 MCP 服务、配置 Codex CLI 状态栏或使用 OpenAI、Claude、X 等产品 | [集成与产品文档](references/integrations.md) |

## 性能与稳定性

- 延迟、吞吐、资源占用和稳定性以用户或项目指定的目标为准。未指定时，不自行承诺通用 SLA。
- 并发、重试和后台任务须有明确的超时、取消、资源释放和失败恢复机制，避免死锁。
