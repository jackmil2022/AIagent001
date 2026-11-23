# Stable Audio Open workflow reference

This reference captures the dependency and API shape verified for ComfyUI's built-in Stable Audio nodes. It is intentionally narrow; query the live instance for current node schemas before using it.

## Required graph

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

The Stable Audio checkpoint may not expose a usable CLIP output. The standalone T5 loader is required for text conditioning. Confirm the live instance with:

```text
GET /object_info/CLIPLoader
```

The `clip_name` list must contain the installed T5 filename and `type` must include `stable_audio`.

## Dynamic API contract

Keep the graph fixed and replace these values per request:

| Field | Typical node input | Meaning |
|---|---|---|
| `prompt` | positive `CLIPTextEncode.text` | Sound description |
| `negative_prompt` | negative `CLIPTextEncode.text` | Unwanted content |
| `duration` | `ConditioningStableAudio.seconds_total` and `EmptyLatentAudio.seconds` | Audio length in seconds |
| `seed` | `KSampler.seed` | Reproducibility |
| `steps` | `KSampler.steps` | Quality/speed tradeoff |
| `filename` | `SaveAudio.filename_prefix` | Output prefix |

For a list of effects, send the same API graph once per item. Do not add a node per possible effect or per possible reference count.

## Recommended short-effect settings

```json
{
  "steps": 20,
  "cfg": 7.0,
  "sampler_name": "dpmpp_2m",
  "scheduler": "karras",
  "denoise": 1.0
}
```

Use 15-20 steps for fast batch generation, 25-30 for a quality batch, and higher values only after a measured quality check. Prefer `dpmpp_2m` for the default speed profile. The duration controls audio length; steps control denoising iterations. Benchmark `dpmpp_2m_sde` before enabling it: it can be dramatically slower on Stable Audio even when the graph is otherwise identical.

## Verification sequence

1. Submit one 3-6 second effect with `/prompt`.
2. Require `node_errors: {}` in the response.
3. Poll `/queue` while running.
4. Poll `/history/{prompt_id}` until `status.completed` is true.
5. Confirm `SaveAudio` output and the actual WAV path under the configured ComfyUI output directory.

Do not report success from a prompt ID alone.
