---
name: comfyui-workflow-deployer
description: 构建和部署 ComfyUI 工作流，预检依赖、支持动态 API 输入，并优先通过 API 验证。适用于在本地或云端实例创建或改造 ComfyUI 工作流，尤其是音频和 TTS 流水线。
metadata:
  short-description: 创建可靠的 ComfyUI 工作流和 API 请求体
---

# ComfyUI 工作流部署

用户要求创建、部署、修复 ComfyUI 工作流，或将其通过 API 暴露时，使用本技能执行任务。沿用用户所选模型和平台，以最小改动交付可测试的工作流。模型推荐不属于此流程。

## 操作规则

- 保留现有工作流。除非用户明确要求替换，否则另建工作流图和文件。
- 以实际 ComfyUI 实例为准。先查询 `/system_stats` 和 `/object_info/{node_type}`，确认节点名、输入名、输出索引和模型文件名。
- 先设计 API 工作流图。UI 工作流图用于交互操作，连线和值必须与 API 图一致。
- 用户可控值放在稳定且有文档说明的节点输入上。API 调用方只需替换 `inputs` 中的值，每次请求无需重连节点。
- 可变长度列表通过同一张图重复请求来处理。除非用户明确需要仅供 UI 使用的表单，否则不要建立固定 3 槽、8 槽或 0–8 槽的输入组。
- 只有 `/history/{prompt_id}` 报告完成，且预期的输出节点含有输出文件时，才可确认提交成功。
- 浏览器或远程调试器不可靠时，用 ComfyUI HTTP API 检查及执行。浏览器标签失效无需重建工作流图。

## 工作流程

### 1. 检查实例

记录 ComfyUI 基础 URL、远程终端路径、目标工作流目录，以及是否必须保留既有工作流。检查以下端点。

```text
GET /system_stats
GET /object_info/{node_type}
GET /queue
```

用 `object_info` 核实必需输入和输出索引。新增依赖前检查现有工作流和自定义节点安装情况。内置节点能满足需求时优先使用。

### 2. 预检模型与依赖

针对每个加载器，弄清下游节点实际消费哪个输出。能提供 `MODEL` 和 `VAE` 的检查点未必带文本编码器。切勿将值为 `None` 的 CLIP 输出接入 `CLIPTextEncode`。

缺少必需模型时，下载前阅读 `xiangongyun` 技能和它的 Hugging Face 下载参考。检查目标文件系统的剩余空间，仅下载所请求的文件或仓库，核对下载后文件大小和可用的校验和。平台有对应惯例时，将大型模型文件放在用户云端挂载的模型目录中。

### 3. 构建 API 工作流图

使用 ComfyUI API prompt 格式。JSON 对象用节点 ID 作键，节点含 `class_type` 和 `inputs`。每条连线是 `["14", 0]` 这种数组，所有引用节点必须存在。

为动态输入记录简明的数据约定，例如以下请求体。

```json
{
  "prompt": "...",
  "duration": 6,
  "seed": 1234,
  "filename": "audio/sfx/sea_waves"
}
```

每个字段映射到一个图中的输入，节点 ID 保持稳定。若 Primitive 节点有利于 UI 操作，可在 UI 工作流中保留。API 导出必须有调用方可替换的具体值或有效连线。

提交前运行 `scripts/validate_workflow.py` 中的验证器。Stable Audio 使用 `references/stable-audio.md` 所述的 `--profile stable-audio` 检查。

### 4. 验证成功后完善 UI

通过 `/prompt` 提交一次小型且具代表性的请求，要求 `node_errors` 为空对象。运行期间轮询 `/queue`，再轮询 `/history/{prompt_id}` 直到完成。检查 `SaveAudio` 或其他输出节点及实际输出文件名。队列条目仅能证明执行已开始。

批量执行前先生成一个简短的测试输出。失败时修复首个出错节点，再测最小工作流图。基础图验证前暂不加入可选节点。

### 5. 创建并保存 UI 工作流

API 图运行成功后，将匹配的 UI 工作流导入或粘贴到独立的 ComfyUI 标签，刷新模型列表并保存至目标目录。显式标注供 API 调用方使用的字段，保持图清晰易读。UI 中的检查点、文本编码器、时长和输出前缀不得在没有提示的情况下与 API 图不同。

## Stable Audio 专项

使用 Stable Audio Open 时阅读 `references/stable-audio.md`。预转换的 Stable Audio 检查点可能只提供 `MODEL` 和 `VAE`。用 `CLIPLoader` 以 `type: "stable_audio"` 加载 `google-t5/t5-base` 或已安装的等价模型，并将输出连接到两个文本编码节点。检查点加载器上未使用的 CLIP 插口不能作为判断依据。

在 24 GB 的 4090 上，快速生成音效默认用 `steps: 20` 和 `dpmpp_2m`。先跑简短基准测试，再在高质量批次使用 25–30 步。避免将 `dpmpp_2m_sde` 设为 Stable Audio 的默认值。在已验证实例上，它使 6 秒音频、40 步的生成耗时达到约 254 秒。保留 `cfg: 7`、`karras` 和 `denoise: 1.0`，除非实测支持调整。

## 故障处理

- `node_errors` 非空。检查对应节点及 `object_info`，修正工作流图或依赖后重试。
- `CLIPTextEncode` 收到 `None`。检查检查点输出，加上正确的独立文本编码器加载节点。
- 下拉框缺少模型名。确认文件在准确的模型目录后，刷新模型列表或重启 ComfyUI。不要为了猜测加载器约定而改文件名。
- 历史记录为 `{}`，而 `/queue` 显示请求仍在运行。继续轮询，目前尚未确定结果。
- 浏览器自动化报告过期状态或调试器错误。通过 HTTP API 和远程终端继续，单独说明 UI 限制。

## 报告结果

给出准确的模型文件及位置、工作流文件、动态字段和节点 ID、测试 `prompt_id`、最终状态和输出路径。区分命令已准备、下载已开始、下载已完成与生成已验证。明确列出剩余事项。

参考资料

- [references/stable-audio.md](references/stable-audio.md) 说明 Stable Audio 工作流图和依赖检查。
- [references/tts-dynamic.md](references/tts-dynamic.md) 说明多说话人 TTS 和参考音频输入。
- [scripts/validate_workflow.py](scripts/validate_workflow.py) 用于确定性验证 API 工作流图。
