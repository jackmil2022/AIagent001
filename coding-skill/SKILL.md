---
name: coding-skill
description: >-
  设计、修改、排查或评审代码时，处理项目工程约束、后端接口契约、Python Web 项目结构或外部服务集成。
  不用于普通问答、纯文案或 Skill 本身的维护。
---

# Coding Skill

## 项目工具入口

遵循项目的工具和权限约束。涉及 IDE 工具选择、项目运行、数据库操作或交付流程时，按需查阅[项目工具使用](references/tool-use.md)，同一任务复用。

## 工作流入口

| 任务 | 参考 |
| --- | --- |
| REST 契约、服务端架构、数据库、缓存、队列、Bun 与 Node | [后端、API 与运行时](references/backend.md) |
| Python Web 前后端目录、模块与类文件组织、初始化、文件归属、部署验收 | [Python Web 项目结构与实施](references/python-web.md) |
| MCP 服务、Codex CLI 状态栏、OpenAI、Claude、X | [集成与产品文档](references/integrations.md) |

## 执行顺序

涉及 Python Web 项目的目录设计、初始化，或新增、拆分、移动 Python 类和模块时，新建前后端分离仓库且未指定其他布局时，采用 [Python Web 默认目录](references/python-web.md#前后端分离项目的默认目录)。维护已有项目时，沿用已落地的路径，目录迁移单独安排。交付前按同一规则核对本次相关路径。


涉及性能要求或可能影响延迟、吞吐或稳定性时，按项目或用户目标设定阈值。没有明确目标时，用代表性负载测量基线并报告结果，不自行承诺通用 SLA。涉及并发、重试或后台任务时，检查超时、资源释放、死锁及失败后的状态。业务规则冲突先确认。
