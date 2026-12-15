---
name: coding-skill
description: >-
  设计、修改、排查或评审代码时，处理项目工程约束、后端接口契约、Python Web 项目结构或外部服务集成。
  不用于普通问答、纯文案或 Skill 本身的维护。
---

# 代码开发与评审

先确认目标项目、改动范围、工具和权限。遇到业务规则冲突，先确认适用的规则再继续。

## 按任务加载参考

只读与当前任务有关的章节。同一任务复用已有结论和检索结果。

| 要做什么 | 从哪里开始 |
| --- | --- |
| 选择 IDE 或终端、运行项目、操作数据库、验证改动 | [项目工具使用](references/tool-use.md) |
| 设计 REST 接口，处理数据库、缓存、队列或选择运行时 | [后端与 API](references/backend.md) · [Bun 与 Node](references/backend.md#bun-与-node) |
| 新增、拆分、移动 Python 类，或修改已有的多类模块 | [Python 类文件规则](references/python-web.md#python-类文件规则) |
| 初始化 Python Web 项目、安排文件或验收部署 | [项目结构与实施](references/python-web.md) · [完整目录树与仓库模板](references/python-web-layout.md) |
| 让 REST、MCP 和 Agent 共用业务服务，维护项目技能 | [MCP 与 Agent 调用链路](references/python-web-agent.md) |
| 核对 MCP 服务、Codex CLI 状态栏、OpenAI、Claude、X 等产品的用法 | [集成与产品文档](references/integrations.md) |

## 确定 Python Web 文件位置

- **已有项目**沿用仓库约定和实际路径。新增、拆分或移动模块时，先找同类文件。目录迁移单独安排。
- **新建前后端分离同仓项目**优先采用用户或仓库指定的布局。没有约定时，按[默认目录](references/python-web.md#前后端分离项目的默认目录)使用 `backend/` 和 `frontend/`。

## 交付前核对

- [ ] **范围与验证**　按项目约定复核改动路径、相关测试和未验证项。
- [ ] **性能**　有性能要求或可能影响延迟、吞吐、稳定性时，按用户或项目目标设定阈值。目标未定时，用代表性负载测量并报告基线，不自行承诺通用 SLA。
- [ ] **并发与后台任务**　涉及并发、重试或后台任务时，检查超时、取消、资源释放、死锁和失败后的状态恢复。
