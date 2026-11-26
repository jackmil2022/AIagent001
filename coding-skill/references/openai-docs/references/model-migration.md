# 模型迁移与提示

模型升级、迁移规划、特定模型的提示，或最新/当前/默认提示指南，使用此流程。先搜索 OpenAI 当前官方文档中与请求主题和模型完全匹配的内容，再用可用的文档工具或官方域名检索功能打开或获取相关官方页面。完成官方搜索并实际获取页面之前，不要运行解析器、打开打包参考文档或依赖指南 URL。

## 加载更多上下文前先选定目标

- **明确指定模型：**保留用户指定的准确目标，包括用户明确要求的 GPT-5.5 或 GPT-5.6 迁移。不要运行最新模型解析器，也不要替换成更新的模型。搜索并获取该确切模型的当前指南。GPT-5.6 迁移不得加载 GPT-6 指南或参考。
- **未指定、最新、当前或默认目标：**由弃用触发迁移时，应使用 [API 弃用页面](https://developers.openai.com/api/docs/deprecations)中为即将停用的模型指定的替代模型，不要运行最新模型解析器。如果没有指定替代模型，或迁移并非由弃用触发，则先搜索并获取 `https://developers.openai.com/api/docs/guides/latest-model`。只有需要动态解析迁移目标时，才使用对应的 `latest-model.md` 元数据；然后运行下文的平台专用解析器，并保留其返回的模型及准确指南 URL。
- **最新/当前/默认提示：**遵循动态目标流程，再使用返回的提示指南。针对明确指定的模型编写提示时，不要运行解析器。
- **纯模型选择：**改用 `references/model-selection.md`。不要运行解析器。

For POSIX shells, invoke the resolver through `sh`, without assuming an executable bit:

```sh
sh <skill-dir>/scripts/resolve-latest-model-info
```

On Windows, use the CommonJS entry point with Node.js 18 or newer:

```text
node <skill-dir>\scripts\resolve-latest-model-info.cjs
```

如果 Windows Node 运行时不可用，且可以调用 `load_workspace_dependencies`，则使用其返回的运行时重试一次。不要在 Windows 上直接执行没有扩展名的 POSIX 包装脚本。

不要抑制或重定向解析器的 stdout。成功结果必须是 JSON，且 `model`、`migrationGuideUrl` 和 `promptingGuideUrl` 字段都非空。如果命令失败或缺少任何必需字段，就按平台专用命令重试一次，然后回退到当前官方文档，最后才使用明确声明过的打包参考。

## 只获取本次请求所需的指南

将返回的指南 URL 视为不透明值：按原样获取准确 URL，不要推导、替换或追加模型查询参数。使用可用的官方文档或第一方域名功能打开并阅读相关官方页面。如果响应只有标题或没有实质正文，则重试该准确指南 URL。

- 用户要求迁移或升级计划时，获取 `migrationGuideUrl`。
- 只有用户要求提示指南或迁移需要修改提示时，才获取 `promptingGuideUrl`。只提取从 `## Prompting best practices` 到下一个 H2 标题之间的内容。
- 用户明确指定模型并要求提示建议时，获取该模型的官方提示指南，只提取从 `## Prompting best practices` 到下一个 H2 标题之间的内容。不要加载迁移参考，也不要运行解析器。
- 对于实际的 GPT-6 迁移或实施计划，获取 `https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra.md#migration-quickstart`。用户明确要求 GPT-6 提示建议时，获取 `https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra.md#prompting-best-practices`。只有在获取的官方指南无法解答兼容性门槛、限定范围的代码变更、分层路由、验证或其他迁移专属判断时，才阅读 `references/upgrading-to-gpt-6-astra.md`。如果官方文档已能回答有关模型层级、系列别名、Pro 模式、推理力度或当前指南的问题，绝不要仅为文档问答加载该文件。
- 推荐或选择模型前，核实当前官方指南和账户可用性。保留所选模型，并遵循它自己的兼容性规则；不要照搬同系列其他模型的推理默认值、工具支持或地区可用性。更新的同系列模型不会改变最新模型解析器返回的模型。如果用户指定的模型尚无公开指南，应保留该目标，并说明尚未核实的兼容性事实，不要静默替换模型。
- 只有确实需要提示指南或修改提示，且无法获取当前官方指南时，才阅读 `references/prompting-guide.md`。
- 只有无法获取当前官方迁移指南时，才阅读 `references/upgrade-guide.md`。如使用打包的备用指南，应明确说明。

## 限定实现变更范围

只有用户明确要求时，才更改当前使用的模型默认值及直接相关的提示位置。仅当注册表、模型选择器、能力元数据、路由、定价或测试属于本次范围，且当前官方文档已核实相关值时，才更新这些内容。

保留各工作负载在成本、延迟、质量、推理、工具、端点和输出契约方面的职责。不要把分层路由折叠为单一旗舰模型，不要替换有意固定的备用模型，也不要重写历史示例、fixture、评测基线、服务提供商比较，或无关的 SDK 和身份验证配置。

如果安全迁移需要更改端点、请求架构、工具处理器，或执行其他超出请求范围的实现，应报告确切的兼容性阻碍及最小后续步骤，不要静默改变行为。
