# 升级到 GPT-6 模型系列

核实目标模型可用后，用户要求将现有 OpenAI API 集成、代码仓库、提示栈、Agent、模型路由器或模型选择器迁移到 GPT-6 Astra、GPT-6.1 Sol、GPT-6 Sol 或 GPT-6 Luna 时，使用本指南。

保留用户明确指定的目标。目标未指定时，使用当前模型选择或迁移指南，不要假定所有工作负载都应迁移到 Astra。

修改代码前，先通过当前可调用的官方文档搜索/获取工具获取 GPT-6 最新模型指南；若无此能力，则立即使用官方域名网页搜索并获取：

https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra.md

需要修改提示时，还应只阅读以下页面中的 `## Prompting best practices` 小节：

https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra.md#prompting-best-practices

当前模型 ID、参数、限制、价格和功能可用性以在线文档为准。下方技能专属工作流用于检查仓库、保留范围并进行验证。后续备用资料包含除提示建议以外的全部指南内容，包括访问说明、示例、注意事项和 `## Migration quickstart`；完整提示小节则位于 `references/prompting-guide.md`。刷新资料时，除非某内容仅与网页展示有关、对技能无用，否则应保留全部指南内容；任何删减都要记录。移除网站元数据和组件标记，但保留其中可读内容。将站点相对链接解析为相对于 `https://developers.openai.com` 的链接。若链接只指向同一参考文件中存在的小节，保留本地片段链接；跨文档链接或目标不存在时，使用规范绝对 URL 并明确写出获取/来源说明。

核实准确的模型、端点、服务层级和地区；若无法核实是否支持，应报告未解决的要求，不要推断兼容性。

## 核心原则

不要盲目替换模型字符串。

先保留每个调用点原有的行为、延迟等级、成本等级、推理级别、端点契约、工具语义、缓存行为和输出契约，再实施最小且安全的迁移。只有在新 GPT-6 能力能解决已测量的问题，或用户明确要求时，才采用这些能力。

若目标模型支持，应显式设置推理力度以保留源模型的实际行为；核实省略字段的默认值，不要猜测。

## 迁移分类

编辑前，先对每个调用点分类：

1. `simple Astra migration`
   - 仅使用一个旗舰模型。
   - 可以沿用相同端点和请求结构。
   - 推理力度已显式设置，或已知旧版实际值。
   - 缓存、视觉、文件、工具或解析器行为均无需修改实现。
2. `tier-aware family migration`
   - 仓库包含多种模型职责、模型选项、备用模型、路由器、价格数据或能力元数据。
   - 为每种职责映射到已核实且合适的目标，不要全部替换为 Astra。
3. `compatibility migration`
   - 安全迁移需要修改参数、端点、缓存、状态、工具循环或多模态处理细节。
   - 只有这些实现变更属于用户请求范围时才执行；否则报告准确阻碍和最小后续步骤。
4. `prompt migration`
   - API 结构可以沿用，但代表性追踪显示提示专属回归。
   - 只针对已发生的问题精确修改提示；不要整体重写仍可正常工作的提示栈。
   - 用户要求更新提示指南时，只编辑直接相关的提示位置。除非提示修改确实要求，否则不要改运行时请求代码、模型架构或测试。
5. `optional feature adoption`
   - 用户有意新增 Pro 模式、持久化推理、显式缓存、Programmatic Tool Calling 或多 Agent 行为。
   - 将这些改动与基线迁移分开，以便测量实际影响。
6. `leave unchanged`
   - 历史示例、旧模型文档、快照、fixture、评测基线、比较代码、有意固定的备用模型、不受支持的服务提供商或有歧义的调用点。

意图不明确时，宁可保留调用点现状并列出待确认项，也不要静默改变其职责。

## 编辑前盘点

搜索范围不要只限于模型 ID 字符串。还应盘点：

- model strings, aliases, environment variables, CLI flags, config defaults, and deployment settings;
- SDK calls to Responses, Chat Completions, Batch, or provider adapters;
- reasoning settings, token budgets, sampling settings, and latency timeouts;
- function tools, hosted tools, structured outputs, response parsers, and replay logic;
- system, developer, user, and tool-description prompts tied to each usage;
- routers, fallbacks, model allowlists, enums, regexes, validation schemas, and capability maps;
- model picker UI, display labels, descriptions, context limits, pricing metadata, and provider catalogs;
- prompt-cache keys, retention options, stable-prefix construction, and cache metrics;
- image, PDF, file, OCR, and computer-use inputs;
- tests, fixtures, snapshots, evals, analytics labels, billing tables, and docs.

修改默认模型时，应搜索所有生效的默认配置位置：运行时配置、环境/配置文件、安装文档、测试、CLI 默认值和部署示例，并一并更新。

对每个调用点，记录：

- 源模型及其当前用途；
- 端点及 SDK/客户端接口；
- 提示位置；
- 实际推理力度，包括默认值；
- 延迟、成本、上下文和质量职责；
- 工具、结构化输出、缓存、状态回放及多模态输入；
- 下游解析器或面向用户的契约；
- 迁移分类和验证计划。

## 结构化输出、解析器与工具契约

明确保留输出契约：

- 保留 JSON 架构、必填字段、枚举、拒绝处理及解析器预期；
- 保留工具名称、参数架构、调用 ID 和重试行为；
- 下游使用方有需要时，保留引用、证据字段或原生产物；
- 验证最终答案仍满足契约，而非只确认工具调用成功。

除非用户明确要求产品行为变更，否则不要通过放宽架构、删除必需行为、移除路由、删减工具或修改业务逻辑来修复迁移失败。

## 提示迁移判断

模型和 API 基线正常后，应先运行代表性追踪，再修改提示。只有为修复测得的问题、满足文档化迁移要求或响应用户明确请求时，才更改提示。需要修改提示时，阅读 `references/prompting-guide.md` 中准确的规范提示小节。

## 升级流程

1. 获取当前 GPT-6 在线文档。只有需要修改提示时，才获取 Prompting Best Practices 小节。
2. 盘点每个调用点及相关提示、配置、注册表、解析器和测试界面。
3. 按职责和迁移类别对每个调用点分类。
4. 根据现有工作负载职责，选择已核实且可用的目标模型。不能仅因该模型出现在本备用指南中就推断它可用。
5. 目标模型支持时，显式保留旧模型的实际推理力度；不支持时遵循规范迁移指南。
6. 检查兼容性：
   - 端点与 SDK 支持情况；
   - Chat Completions 与函数工具；
   - 缓存拓扑和缓存字段；
   - 上下文长度与长上下文成本；
   - 图像、PDF 和文件细节；
   - 结构化输出和解析器；
   - Responses 状态回放及工具续接；
   - 混合模型路由及不受支持的新字段。
7. 以最小改动安全更新模型、配置、注册表和提示。
8. 除非必要且可测量，否则不要添加可选 Pro、持久化推理、PTC、显式缓存、异步工具或多 Agent 行为。
9. 运行现有测试和代表性评测。
10. 分别报告已变更、未变更、受阻和待确认的调用点。

## 验证矩阵

优先采用受控对比：

1. old model + old prompt + old settings;
2. GPT-6 target + same prompt + preserved effective reasoning;
3. GPT-6 target + the smallest prompt or API fix required by a measured failure;
4. optional feature treatment, isolated from the baseline.

测量与工作流相关的指标：

- 任务成功率及用户可见质量；
- 结构化输出有效性和解析器成功率；
- 工具选择、工具参数、重试、循环次数和完成率；
- TTFT、端到端延迟、超时率和并发行为；
- 输入、输出、推理、缓存命中和缓存写入 Token 数；
- 每项成功任务的总成本；
- 长上下文、压缩和状态回放行为；
- 图像/PDF Token 用量及视觉/OCR 准确度；
- 完整性、行为保留、引用和验证证据。

对于模型路由器和选择器，应针对每种预期职责，至少测试一个代表性工作负载，并核对其质量、延迟和成本要求。

## 最终报告要求

报告应包含：

- `Current usage inventory`：每个模型调用点、端点、职责、提示位置和旧模型实际推理力度。
- `Target mapping`：准确记录用户指定/解析出的目标模型、保持不变或待确认项及其原因，并注明可用性或兼容性阻碍。
- `Changes made`：模型字符串、推理设置、提示、注册表、元数据、测试和 API 结构的变更。
- `Compatibility checks`：Chat Completions/工具、缓存、状态回放、多模态细节、上下文/成本、架构及混合模型路由。
- `Prompt changes`：每项精准修改及其针对的失败模式。
- `Validation`：命令、评测、追踪、前后测量及剩余缺口。
- `Unchanged sites`：历史用途、固定模型、有歧义或职责明确要求保持不变的调用点。
- `Blockers and open questions`：准确问题、为何不能猜测，以及最小后续步骤。

绝不能仅因模型字符串已更改就宣称迁移完成。只有在受影响的行为和契约已通过验证，或剩余缺口已明确说明时，迁移才算完成。

根据任务所需推理能力、速度和成本选择 GPT-6 模型。

- [GPT-6 Astra](https://developers.openai.com/api/docs/models/gpt-6-astra)

  **最高智能水平**

  适用于对推理、编程和专业工作要求最高的任务。

- [GPT-6.1 Sol](https://developers.openai.com/api/docs/models/gpt-6.1-sol)

  **速度、成本与智能均衡**

  以更低成本为复杂任务提供接近 Astra 的性能。

- [GPT-6 Luna](https://developers.openai.com/api/docs/models/gpt-6-luna)

  **速度最快且最具成本效益**

  在目标明确、调用量大的任务中表现出色。

开始使用时，在 [Responses API](https://developers.openai.com/api/docs/guides/migrate-to-responses) 请求中设置 `model`。如果当前已使用 [`gpt-6-sol`](https://developers.openai.com/api/docs/models/gpt-6-sol)，切换至 GPT-6.1 Sol 前应先阅读[迁移指南](#migration-quickstart)。

### GPT-6 Astra

GPT-6 Astra 是迄今智能水平最高的模型，在计算机操作、浏览、软件工程、科学和专业工作方面达到先进性能。它可以跨代码、浏览器和专业软件执行多步骤工作流。在[多项评估](https://openai.com/index/gpt-6-astra/)中，Astra 使用显著更少的输出 Token 取得了更好结果。尽管单 Token 价格更高，预计每项任务的 API 成本仍低于早期模型。

GPT-6 Astra 也是迄今对齐度最高的模型。它擅长谨慎处理任务、遵守任务边界并透明沟通。指令存在解释空间时，它会根据已有上下文补足常规缺失信息；如果答案可能影响结果，则会提出有针对性的问题。它能够纳入新增要求、按要求调整方向，并回答旁支问题而不偏离整体任务。

所有 GPT-6 Astra 用户还可使用 [Fast mode](https://developers.openai.com/api/docs/guides/fast-mode) 和全新的 [Ultrafast mode](https://developers.openai.com/api/docs/guides/ultrafast-mode)，获得更快的 API 速度。

### GPT-6.1 Sol

对于复杂编程、计算机操作和专业工作，如果希望以更低成本获得接近 Astra 的性能，可使用 GPT-6.1 Sol。应在自己的任务上与 Astra 对比，评估质量与成本的取舍。

Set `reasoning.effort` to `low`, `medium` (default), `high`, `xhigh`, or `max`.
Use the Responses API for tool calling. Chat Completions supports requests
without tools. The `none` and `minimal` reasoning efforts are not supported.

模型规格、价格和可用性请见[模型页面](https://developers.openai.com/api/docs/models/gpt-6.1-sol)；模型选择建议请见[模型选择指南](https://developers.openai.com/api/docs/guides/model-selection#when-to-consider-gpt-61-sol)。

## 新功能

 - **异步工具调用：**当应用正在运行工具时，GPT-6 可以继续推理、调用其他工具，或回答请求中的独立部分。对函数或自定义工具设置 `async: true`，并在结果准备好后使用原始 `call_id` 返回。工具仍由应用执行，待处理任务也仍由应用管理。基本用法和开发者自定义等待工具模式见[异步工具调用](https://developers.openai.com/api/docs/guides/async-tool-calling)。
- **回合中途调整：**GPT-6 工作期间可发送额外用户指令，例如纠正内容或更改需求。通过 WebSocket 连接时，Responses API 会保留已完成的工作，并在后续续接中纳入更新。事件流程和工具结果处理见[回合中途调整](https://developers.openai.com/api/docs/guides/steering)。
- **在保留缓存的同时于对话中途更改推理力度：**添加 `configuration_update` 输入项，可针对困难工作提高推理力度，或针对常规后续任务降低推理力度，而无需重写原始提示前缀。更新后的推理力度持续有效，直到后续 `configuration_update` 输入项再次覆盖。示例和兼容性见[对话中途更改推理力度](https://developers.openai.com/api/docs/guides/reasoning#change-reasoning-mid-conversation)。
- **失调监控：**作为 GPT-6 Astra[强化保障措施](https://openai.com/index/path-to-astra/)的一部分，我们的系统会异步监控失调情况，并在必要时触发警报。更多信息见[失调监控](https://developers.openai.com/api/docs/guides/safety-checks/misalignment-monitoring)。

GPT-6 还支持 GPT-5.6 已有的 API 能力，包括[计算机操作](https://developers.openai.com/api/docs/guides/tools-computer-use)、[结构化输出](https://developers.openai.com/api/docs/guides/structured-outputs)、[流式传输](https://developers.openai.com/api/docs/guides/streaming-responses)、[程序化工具调用](https://developers.openai.com/api/docs/guides/tools-programmatic-tool-calling)、[多 Agent 编排](https://developers.openai.com/api/docs/guides/responses-multi-agent)、[提示缓存](https://developers.openai.com/api/docs/guides/prompt-caching)、[持久化推理](https://developers.openai.com/api/docs/guides/reasoning#preserve-reasoning-across-calls)、[上下文压缩](https://developers.openai.com/api/docs/guides/compaction)和 [Pro 模式](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode)。

## 限制

- GPT-6 Astra 和 GPT-6.1 Sol 不支持 `none` 推理力度；GPT-6 Sol 和 GPT-6 Luna 支持。
- GPT-6 Astra、GPT-6 Sol 和 GPT-6 Luna 在欧盟数据驻留模式下不可使用 Fast mode。[Ultrafast mode](https://developers.openai.com/api/docs/guides/ultrafast-mode) 仅支持美国数据驻留和全局处理；不支持欧盟或其他非美国地区处理端点。数据驻留适用范围见[数据驻留资格](https://developers.openai.com/api/docs/guides/your-data#which-models-and-features-are-eligible-for-data-residency)。

## 迁移快速入门

### 使用 Codex 迁移

Codex 可使用 [OpenAI Docs 技能](https://github.com/openai/codex/tree/main/codex-rs/skills/src/assets/samples/openai-docs)应用本指南建议的变更。

```text
$openai-docs migrate this project to the GPT-6 model family
```

要在其他编码 Agent 中使用该技能，请从 [Codex 仓库](https://github.com/openai/codex/tree/main/codex-rs/skills/src/assets/samples/openai-docs)下载。

### 更新 API 和模型参数

将 `model` 设为 `gpt-6-astra`、`gpt-6.1-sol` 或 `gpt-6-luna`，然后核实以下事项：

- **推理力度：**目标模型支持时，保留当前有效的[推理力度](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort)。GPT-6 Astra 和 GPT-6.1 Sol 不支持 `none`，应改用 `low`。GPT-6 Sol 和 GPT-6 Luna 支持 `none`。现有请求若使用 `minimal`，先改用 `low`，并在代表性任务中比较结果。Responses 使用 `reasoning.effort`；Chat Completions 使用 `reasoning_effort`。
- **工具调用：**使用 [Responses API](https://developers.openai.com/api/docs/guides/migrate-to-responses#migrating-from-chat-completions)。GPT-6 Astra 和 GPT-6.1 Sol 支持 Chat Completions，但工具调用需要使用 Responses。GPT-6 Sol 和 GPT-6 Luna 仅在 `reasoning_effort: "none"` 时支持 Chat Completions 函数调用。若需要结合推理使用工具，请使用 Responses。
- **不支持的参数：**推理力度不是 `none` 时，移除 `temperature`、`top_p` 和 `top_logprobs`。使用 Chat Completions 时还要移除 `logprobs`。使用 Responses 时，从 `include` 中移除 `message.output_text.logprobs`。
- **数据驻留：**GPT-6 Astra、GPT-6 Sol 和 GPT-6 Luna 在欧盟数据驻留模式下不可使用 Fast mode。[Ultrafast mode](https://developers.openai.com/api/docs/guides/ultrafast-mode) 仅支持美国数据驻留和全局处理，不支持欧盟或其他非美国地区处理端点。GPT-6 Astra 的 Fast mode 不包含延迟 SLA。兼容性见 [Fast mode 兼容性](https://developers.openai.com/api/docs/guides/fast-mode#is-fast-mode-compatible-with-data-residency-zero-data-retention-and-a-baa)。
- **中途更改推理力度：**如果应用会在不同响应间切换推理力度，应在标准单 Agent 请求中使用 `configuration_update` 输入项。为保留提示缓存前缀，不要修改请求级 `reasoning.effort`。采用此功能前，查看[兼容性限制](https://developers.openai.com/api/docs/guides/reasoning#change-reasoning-mid-conversation)。
- **提示缓存：**从 GPT-5.5 或更早版本迁移时，将 `prompt_cache_retention` 替换为 `prompt_cache_options.ttl`，并设为 `"30m"`。查看[提示缓存变更](https://developers.openai.com/api/docs/guides/prompt-caching#summary-of-model-differences)，包括缓存边界和缓存写入计费。
- **避免不必要的审批停顿：**如果模型不断在执行前请求审批，可使用[主动性与任务跟进指南](https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra.md#initiative-and-follow-through)，提示其更自主地执行。其他指令遵循、写作风格、子 Agent 委派和测试建议见 [Prompting best practices](https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra.md#prompting-best-practices)。
