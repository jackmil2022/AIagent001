# 集成与产品文档

## 技术文档查询

当任务依赖库、框架、SDK、运行时、API、模型或产品的时效性信息时，优先通过 Context7 MCP 查询。

1. 确认要查的产品、具体问题及项目使用的语言和版本。项目指定版本时沿用该版本。用户问最新且没有固定版本时，查询当前文档并核对发布时间、版本或变更记录。
2. 调用 `mcp__context7.resolve_library_id`，传 `libraryName` 和聚焦的 `query`。选择框架、SDK 或产品对应的官方文档源，核对返回的准确 `libraryId`。用户给出有效的 Context7 库 ID 时直接使用。
3. 调用 `mcp__context7.query_docs`，传 `libraryId`、具体 `query`，已知时加 `language` 和 `version`。按结果标注的实际版本判断是否匹配。查询中只传必要的公开技术信息，避免发送凭据、个人数据或私有代码。
4. 用官方来源链接支撑结论。Context7 缺少对应产品、版本、正文或最新信息，或多个结果互相冲突时，直接核对相应第一方发布说明、文档或源码。对 OpenAI 产品，涉及实时状态、版本或可用性时用官方页面核实。含糊的版本和账户专属能力标明证据缺口。

## MCP 服务

工具负责可调用操作，资源负责读取数据，提示提供可复用模板。业务逻辑与传输分离。本地优先 stdio，远程优先 Streamable HTTP，旧 HTTP/SSE 只用于兼容。按操作定义输入 schema、返回结构、错误、授权、幂等性和费用。核对项目 SDK 的注册函数与传输签名，再测试实际客户端、输入校验和失败路径。

## Codex CLI 状态栏

优先复用已连接且持有数据的 stdio 服务或已安装插件。新提供者使用系统技能随附的 Python 模板实现 `render`，并对照其中的 TypeScript 类型。系统技能不可用时，按下文的协议说明实现。核对所用 Codex 版本的协议、启用条件及限制。详见 [create-statusline](../../.system/create-statusline/SKILL.md)。

- `tools/list` 通过 `_meta["openai/ui"].entrypoints` 声明每个工具唯一的 `statusline` 入口和 `resourceUri`。维持服务器名和工具名稳定。`resources/read` 从 `params._meta["com.openai/codex-statusline-state"]` 读取当前线程快照，返回所请求 URI 上唯一的 `application/json` 文本资源。可选账号或用量字段可能缺失，`null` 清空状态栏。
- 在实际连接的 app-server 主机通过插件或 stdio 注册，使用该主机能访问的路径和解释器。用代表快照验证 `tools/list` 与 `resources/read`，再用新会话选择 `/statusline`，确认切换线程后显示更新。根据所用版本检查 TUI 功能开关、超时、错误后的恢复和重启要求。

## 服务与产品

按问题加载 [OpenAI API、Codex 与 ChatGPT Work](openai-docs.md)、[Claude API](claude-api.md)或 [X API](x-api.md)。实施和配置只在任务授权范围内执行。
