---
name: coding-skill
description: >-
  为代码设计、修改和排错提供工程规范，涵盖项目工具、后端接口契约、Python Web 项目结构与外部服务集成。
  不用于普通问答、纯文案或 Skill 本身的维护。
---

# 代码开发规范

遵守项目的业务规则、工具约定和权限边界。业务规则冲突时，先明确适用规则。只读取当前任务需要的规范，同一任务复用已有资料。

## 按任务查阅规范

| 任务 | 相关规范 |
| --- | --- |
| 选择 IDE 或终端，读取或修改项目文件 | [项目工具使用](references/tool-use.md) |
| 设计 REST 接口，处理数据库、缓存、队列或选择运行时 | [后端与 API](references/backend.md) · [Bun 与 Node](references/backend.md#bun-与-node) |
| 新增、拆分、移动 Python 类，或修改已有的多类模块 | [Python 类文件规则](references/python-web.md#python-类文件规则) |
| 初始化 Python Web 项目、新增业务领域、安排文件或配置部署环境 | [项目结构与实施](references/python-web.md) · [完整目录树与仓库模板](references/python-web-layout.md) |
| 让 REST、MCP 和 Agent 共用业务服务，维护项目技能 | [MCP 与 Agent 调用链路](references/python-web-agent.md) |
| 集成 MCP 服务、配置 Codex CLI 状态栏或使用 OpenAI、Claude、X 等产品 | [集成与产品文档](references/integrations.md) |

## Python Web 文件归属

- **已有项目**沿用仓库约定和同类文件的实际路径。目录迁移单独安排。
- **新建前后端分离同仓项目**优先采用用户或仓库指定的布局。没有约定时，按[默认目录](references/python-web.md#前后端分离项目的默认目录)使用 `backend/` 和 `frontend/`。
- **后端新增业务**按[领域划分](references/python-web.md#新增业务领域)，默认在 `backend/app/domain/<领域>/` 下组织业务服务和数据访问。业务规则放在 `services/`，数据库读写放在同一领域的 `repository/`。

## 性能与稳定性

- 延迟、吞吐、资源占用和稳定性以用户或项目指定的目标为准。未指定时，不自行承诺通用 SLA。
- 并发、重试和后台任务须有明确的超时、取消、资源释放和失败恢复机制，避免死锁。
