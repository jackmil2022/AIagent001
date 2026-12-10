# Stable Audio Open 工作流参考

本参考记录已针对 ComfyUI 内置 Stable Audio 节点核实的依赖关系和 API 结构。范围有意保持精简；使用前应查询运行实例，确认当前节点架构。

## 必需的工作流图

```text
CheckpointLoaderSimple (MODEL, VAE)
  +-- MODEL -> KSampler
  +-- VAE -> VAEDecodeAudio

CLIPLoader(type=stable_audio, clip_name=t5_base.safetensors)
  +-- CLIP -> positive CLIPTextEncode
  +-- CLIP -> negative CLIPTextEncode

positive/negative text encoders
  -> ConditioningStableAudio(seconds_start, seconds_total)
  -> KSampler
  -> VAEDecodeAudio
  -> SaveAudio
```

Stable Audio 检查点可能不会提供可用的 CLIP 输出。文本条件输入必须使用独立的 T5 加载器。通过以下请求确认运行实例：

```text
GET /object_info/CLIPLoader
```

`clip_name` 列表必须包含已安装的 T5 文件名，且 `type` 必须包含 `stable_audio`。

## 动态 API 约定

保持工作流图不变，按请求替换以下值：

| Field | Typical node input | Meaning |
|---|---|---|
| `prompt` | 正向 `CLIPTextEncode.text` | 声音描述 |
| `negative_prompt` | 负向 `CLIPTextEncode.text` | 不需要的内容 |
| `duration` | `ConditioningStableAudio.seconds_total` 和 `EmptyLatentAudio.seconds` | 音频时长（秒） |
| `seed` | `KSampler.seed` | 可复现性 |
| `steps` | `KSampler.steps` | 质量与速度的权衡 |
| `filename` | `SaveAudio.filename_prefix` | 输出文件名前缀 |

对于音效列表，每个条目都提交一次相同的 API 工作流图。不要为每种可能的音效或参考数量添加节点。

## 短音效推荐设置

```json
{
  "steps": 20,
  "cfg": 7.0,
  "sampler_name": "dpmpp_2m",
  "scheduler": "karras",
  "denoise": 1.0
}
```

快速批量生成使用 15-20 步，质量优先的批次使用 25-30 步；只有经过质量测试后才使用更高步数。默认速度配置优先选用 `dpmpp_2m`。duration 控制音频长度，steps 控制去噪迭代次数。启用 `dpmpp_2m_sde` 前先做基准测试：即使工作流图其余部分完全相同，它在 Stable Audio 上也可能慢很多。

## 验证步骤

1. 使用 `/prompt` 提交一个 3-6 秒的音效。
2. 确认响应中 `node_errors: {}`。
3. 运行期间轮询 `/queue`。
4. 持续轮询 `/history/{prompt_id}`，直到 `status.completed` 为 true。
5. 确认 `SaveAudio` 输出及配置的 ComfyUI 输出目录下实际生成的 WAV 路径。

不能仅凭 prompt ID 就报告成功。
