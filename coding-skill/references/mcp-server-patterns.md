---
name: mcp-server-patterns
description: 使用 Node/TypeScript SDK 构建 MCP 服务器，涵盖工具、资源、提示、Zod 校验、stdio 与 Streamable HTTP。使用 Context7 或 MCP 官方文档核实最新 API。
origin: ECC
---

# MCP 服务器模式

模型上下文协议（MCP）允许 AI 助手调用服务器中的工具、读取资源和使用提示。构建或维护 MCP 服务器时使用本技能。SDK API 会不断变化；请通过 Context7（query-docs 搜索“MCP”）或 MCP 官方文档核实当前的方法名称和签名。

## 适用场景

以下任务使用：实现新的 MCP 服务器、添加工具或资源、选择 stdio 或 HTTP、升级 SDK，或排查 MCP 注册与传输问题。

## 工作原理

### 核心概念

- **工具：**模型可调用的操作（如搜索、运行命令）。根据 SDK 版本，使用 `registerTool()` 或 `tool()` 注册。
- **资源：**模型可获取的只读数据（如文件内容、API 响应）。使用 `registerResource()` 或 `resource()` 注册。处理器通常会收到 `uri` 参数。
- **提示：**客户端可展示的可复用参数化提示模板（如 Claude Desktop 中的提示）。使用 `registerPrompt()` 或等效 API 注册。
- **传输：**本地客户端（如 Claude Desktop）使用 stdio；远程客户端（Cursor、云端）优先使用 Streamable HTTP。旧版 HTTP/SSE 仅用于向后兼容。

Node/TypeScript SDK 可能提供 `tool()` / `resource()` 或 `registerTool()` / `registerResource()`；官方 SDK 曾多次变更。务必对照当前 [MCP 文档](https://modelcontextprotocol.io)或 Context7 核实。

### 使用 stdio 连接

本地客户端应创建 stdio 传输，并将其传给服务器的 connect 方法。具体 API 随 SDK 版本变化（例如使用构造函数还是工厂方法）。请查阅 MCP 官方文档，或在 Context7 中搜索“MCP stdio server”，了解当前模式。

服务器逻辑（工具和资源）应与传输方式分离，以便在入口处接入 stdio 或 HTTP。

### 远程连接（Streamable HTTP）

对于 Cursor、云端或其他远程客户端，使用 **Streamable HTTP**（根据当前规范，每个 MCP 使用单一 HTTP 端点）。仅在需要向后兼容时支持旧版 HTTP/SSE。

## 示例

### 安装与服务器配置

```bash
npm install @modelcontextprotocol/sdk zod
```

```typescript
import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { z } from "zod";

const server = new McpServer({ name: "my-server", version: "1.0.0" });
```

使用当前 SDK 版本提供的 API 注册工具和资源：部分版本使用 `server.tool(name, description, schema, handler)`（位置参数），其他版本使用 `server.tool({ name, description, inputSchema }, handler)` 或 `registerTool()`。资源也有类似差异；API 支持时，应在处理器中包含 `uri`。请查阅 MCP 官方文档或 Context7 核实当前 `@modelcontextprotocol/sdk` 签名，避免复制粘贴错误。

使用 **Zod**（或 SDK 推荐的架构格式）校验输入。

## 最佳实践

- **先定义架构：**为每个工具定义输入架构，并记录参数及返回结构。
- **错误：**返回结构化错误或模型可理解的消息；避免输出原始堆栈跟踪。
- **幂等性：**条件允许时优先使用幂等工具，确保重试安全。
- **速率与成本：**调用外部 API 的工具应考虑速率限制和成本，并在工具描述中注明。
- **版本控制：**在 package.json 中锁定 SDK 版本；升级时查看发行说明。

## 官方 SDK 与文档

- **JavaScript/TypeScript：**`@modelcontextprotocol/sdk`（npm）。使用 Context7 并指定库名“MCP”，查询当前注册与传输模式。
- **Go：**GitHub 上的官方 Go SDK（`modelcontextprotocol/go-sdk`）。
- **C#：**适用于 .NET 的官方 C# SDK。
