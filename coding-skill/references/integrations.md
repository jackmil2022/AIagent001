# 集成与产品文档

选择一个目标产品和集成场景。使用项目前先确认实际版本和能力。模型、SDK 签名、功能支持、权限、接口状态、配额和价格以相应官方现行文档为准。源码包有完整示例和历史资料。

## MCP 服务

工具用于可调用操作，资源用于读取数据，提示为可复用模板。把业务逻辑与传输分离。本地客户端优先 stdio，远程优先 Streamable HTTP，旧 HTTP/SSE 留给兼容场景。为工具定义输入 schema（如 Zod）和返回结构，错误适合客户端和模型理解。按操作区分副作用、幂等性、资源授权、速率和费用。锁定 SDK 版本，核对 `registerTool()`、`registerResource()`、`registerPrompt()` 或同版本旧接口的实际签名。官方 MCP 规范和 SDK 是实现依据，Context7 可辅助定位。[MCP 注册与传输原文](integrations/mcp-server-patterns/source.md)

## Codex CLI 状态栏

先明确要显示的信息。数据已由全局 stdio MCP 或已安装插件提供时优先复用。新提供者复制 [Python 模板](integrations/create-statusline/assets/statusline.py)并编辑 `render`，对照 [TypeScript 类型参考](integrations/create-statusline/references/statusline.d.ts)。客户端和执行器在不同主机时，使用 app-server 能访问的路径和解释器。

源协议要求每个工具只声明一个有效 `statusline` 入口，保持服务器和工具名稳定。通过 `tools/list` 声明 `_meta["openai/ui"].entrypoints`，`resources/read` 读取 `params._meta["com.openai/codex-statusline-state"]` 的当前会话快照，返回该 URI 上的唯一 `application/json` 文本资源。可选账户和用量字段可能缺失。类型、限制、主题色、轮询与超时规则见原文，按目标 CLI 版本核对。

实现任务包含启用时，在连接的 app-server 主机注册 stdio 或通过已安装插件启用，按需调整 TUI 特性配置。先用代表快照验证 `tools/list` 和 `resources/read`，再新建会话，用 `/statusline` 选择提供者并验证切换会话时的显示。按需用 F2 诊断，修改提供者后重启 stdio 进程。[状态栏协议、限制和启用步骤](integrations/create-statusline/source.md)

## OpenAI、Codex 与 ChatGPT Work

先识别用户问的产品界面。涉及当前会话能力时先查本次可用工具与设置。Codex/Work 行为、配置、历史、缓存、权限、指令优先级和故障排查按官方文档回答。广泛的 Codex 配置先走 [Codex self-knowledge](integrations/openai-docs/references/codex-self-knowledge.md)。新变化核对对应界面、版本和 changelog，必要时追到官方代码改动或测试。说明仍不确定的细节并给来源。

首次 OpenAI API 接入用官方 quickstart 及任务指南，可建议 OpenAI Developers 插件。已有 API 集成走相关官方开发文档。用户显式调用 `$openai-docs` 进行模型迁移时启用原有迁移流程，显式以 `$coding-skill` 请求这项迁移时走同一路径。核对现有请求与提示，保留支持的行为和用户选定目标，验证变更参数及代表场景。单纯选模型使用 [模型选择参考](integrations/openai-docs/references/model-selection.md)。模型迁移需要更具体的兼容性判断时用 [迁移参考](integrations/openai-docs/references/model-migration.md)，其中的脚本和 `references/` 相对于 `integrations/openai-docs/`。查不到现行指导才用随附回退资料，并注明可能过期。实际动作请求走对应工具，已有材料足以回答的任务直接使用材料。[OpenAI Docs 入口原文](integrations/openai-docs/source.md)

## Anthropic Claude API

Claude API 集成、SDK 代码和 Agent SDK 工作流用 [Claude API 完整指南](integrations/claude-api/source.md)。按复杂推理、常规开发与高吞吐或成本目标选模型档位，实际 ID 和接口用官方文档核对。涵盖 Python 和 TypeScript Messages API、系统提示、流式输出、工具参数与结果、视觉、扩展思考、提示缓存、批处理和 Agent SDK。交付前验证真实 SDK 能力、工具权限、停止与失败处理、缓存命中、批处理结果及成本预算。该文档的 Anthropic 模型建议适用于被集成的 API。

## X API

程序化发帖、串帖、媒体、时间线、提及、搜索、用户查询、机器人与互动分析用 [X API 认证、操作、错误及限额示例](integrations/x-api/source.md)。按操作和端点选择应用只读上下文或具备所需 scopes 的用户上下文，核对当前 OAuth 2.0 和 OAuth 1.0a 支持。发帖和上传须在任务授权范围内。密钥用环境或安全密钥存储，`.env` 纳入忽略规则。暴露后轮换。处理 `403`、`429`、限流响应头和重置窗口。多条发布记录每条结果，避免重试重复发帖。展示或使用字符限制和配额前按账号及端点核对官方文档。可用时衔接 `content-engine` 和 `crosspost`，并按 `public_metrics` 跟踪互动。
