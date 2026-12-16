---
name: coding-skill
description: >-
  新建项目、写代码、改代码、排错或重构时，用它找文件、选目录、查开发规范。
  适用于前端页面和路由、Python Web、REST API、数据库、异常处理、Agent、MCP、项目技能和外部服务集成。
  不用于纯文案或维护本 Skill 自身。
---

# 代码开发流程

1. **选目录。** 新建项目、新增目录、扩展功能或重构时，先看[完整目录树](references/python-web-layout.md#完整目录树)。新增、拆分、移动文件或改名时也一样。
2. **改代码。** 从下表找到对应说明，只读需要的部分。优先用已有代码，只建需要的目录。移动文件或改名时，一起更新引用。


## 去哪里找代码

把 `<领域>` 换成业务名，比如订单用 `orders`。

- 前端：在 `frontend/src/domain/<领域>/` 下，页面放在 `views/`，路由写在 `routes.ts`。所有路由由 `frontend/src/router/index.ts` 统一注册。
- 后端：接口在 `backend/app/routers/`，业务代码在 `backend/app/domain/<领域>/`。
  - `models/` 定义返回给前端的数据，`schemas/` 定义数据库表结构。
  - `repository/` 读写数据，`services/` 处理业务逻辑。
- 共享错误码：`contracts/errors.json`。项目技能：`skills/`。

## 按任务找说明

| 要做什么 | 先看哪里 |
| --- | --- |
| 搜索或读写文件 | [项目工具使用](references/tool-use.md) |
| 建项目、加目录、移动文件 | [完整目录树](references/python-web-layout.md#完整目录树) · [仓库规范模板](references/python-web-layout.md#仓库规范模板) |
| 加页面、改跳转、对接接口 | [前端页面路由](references/python-web.md#前端页面路由) · [前后端交互流程](references/python-web.md#前后端交互流程) |
| 新增接口、改错误码、处理请求失败 | [后端全局异常处理](references/python-web-errors.md#后端全局异常处理) · [前端全局异常处理](references/python-web-errors.md#前端全局异常处理) |
| 设计 REST 接口、用数据库、缓存或队列 | [后端核心能力](references/python-web.md#后端核心能力) |
| 建表、写 SQL、改业务逻辑 | [领域四层与类文件](references/python-web.md#领域四层与类文件) · [数据库读写映射类](references/python-web.md#数据库读写映射类) · [业务逻辑处理层](references/python-web.md#业务逻辑处理层) |
| 新增、拆分或移动 Python 类 | [Python 类文件规则](references/python-web.md#python-类文件规则) |
| 了解请求过程和前后端分工 | [请求链路与框架](references/python-web.md#请求链路与框架) · [项目目录与职责](references/python-web.md#项目目录与职责) |
| 部署项目、处理性能和并发问题 | [部署与运行规范](references/python-web.md#部署与运行规范) |
| 接入 MCP、运行 Agent、维护项目技能 | [MCP 与 Agent 调用链路](references/python-web-agent.md) |
| 接入外部服务、查版本文档 | [集成与产品文档](references/integrations.md) · [文档来源](references/integrations.md#文档来源) |

