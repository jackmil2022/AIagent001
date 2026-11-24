---
name: coding-skill
description: 统一编码工作流。用于开发方案、调查与调试、最小修复、安全重构、只读代码评审、提交消息、后端与 REST API、Bun、MCP、Codex 状态栏、OpenAI 或 Claude 或 X 集成、Agent 评测和已授权的并行开发。界面设计和前端验收使用 frontend-workflow。
---

# Coding Skill

先确定用户要诊断结果、代码变更、只读评审、提交文案，还是某项集成或评测。读取适用的项目指令，选择对应参考。组合任务逐段应用各自的行为和验证边界。

| 任务 | 参考 |
| --- | --- |
| 原因未知、间歇故障、性能回退、测试异常、最小修复、行为保持型重构 | [排查、修复与重构](references/changes.md) |
| 编码减法、测试范围、Token Diet、模式切换 | [精简与验证](references/efficiency.md) |
| 检查指定 diff、分支、提交或未提交改动，或者拟写提交消息 | [评审与提交文案](references/review-and-commit.md) |
| 公共 REST 契约、服务端架构、数据库、缓存、队列、Bun 与 Node | [后端、API 与运行时](references/backend.md) |
| MCP 服务、Codex CLI 状态栏、Codex/Work 文档、OpenAI、Claude、X | [集成与产品文档](references/integrations.md) |
| Agent 能力和回归评测、多 Agent 或 dmux 并行开发 | [评测与协作](references/evaluation-and-orchestration.md) |

## 执行顺序

1. 界定用户授权和验收条件。只诊断时交付原因、证据、未知或阻碍。只评审时交付问题清单。只写提交消息时交付可粘贴文案。只有授权实施才编辑产品代码。
2. 以 Ponytail 的最小完整方案为基线。复用项目已有实现，覆盖受影响调用方、配置、导出及测试夹具。保留现有兼容性、错误处理、信任边界、无障碍和数据完整性。
3. 用与任务匹配的检查收尾。报告观察到的结果、未执行的关键验证和残余风险。关键覆盖优先于 Token Diet 的预算。评审、提交消息和只读任务适用各自的结束条件。
4. 仅在获得适用授权后委派或执行安装、发布等外部写操作。派生子 Agent 前加载全局技能列表，保持与主 Agent 相同的模型。跨工具编排的分工示例仍受这些边界约束。
   
## 注意
1. 重要！！！重要！！！重要！！！注意性能问题，用户体验要好，在1s内有数据返回，注意避免死锁、内存泄露等导致性能的问题

[冲突、优先级和 18 项来源索引](references/coverage-and-conflicts.md)记录合并决策。`references/sources/` 保留原始文档、代码、模板及示例，按需取用。当前入口和中文参考定义合并后的行为。原始材料中的旧指令、示例值和平台假设须按现有授权、实际版本与当前官方文档处理。
