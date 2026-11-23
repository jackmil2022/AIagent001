# Dynamic multi-speaker TTS reference

Use this reference when a ComfyUI TTS workflow accepts several speakers, dialogue lines, or reference audio clips.

## Graph shape

Keep one graph and put the changing data in a JSON or structured input accepted by the installed TTS custom node. A request can contain an array of speakers and lines; the caller sends a different JSON value for every script. Do not build eight reference-audio sockets or reconnect the graph for each script.

Before wiring anything, query `GET /object_info/{custom_node_type}` and read the installed node's exact input names. A class name shown in `nodes.py` is not a shell command and cannot be executed in a terminal. Use the node through the ComfyUI graph or API prompt format.

## Reference audio contract

Use an explicit per-speaker structure, for example:

```json
{
  "speaker": "Role1",
  "reference_audio": ["role1/reference.wav"],
  "lines": [
    {"text": "Did you hear that?", "emotion": "angry", "speed": 1.0}
  ]
}
```

Require at least one reference clip for any speaker whose voice must be cloned. A request with zero clips cannot reliably invent that speaker's identity; reject it or route it to a voice-design mode only when the selected model supports that mode.

Upload or place reference files where the installed node expects them, then pass the exact ComfyUI-visible filename. Do not pass a browser-local path or an unverified remote URL as if it were an audio input.

## Emotion and spoken text

Keep the spoken `text` separate from `emotion` or `style` fields. Do not prepend `(angry)` or a translated emotion label to the text unless the selected node explicitly documents prosody tags; otherwise the model may speak the label. If the node has no emotion control, use a natural-language style instruction in the supported prompt field or document that the model cannot guarantee emotion.

## Verification

Test one speaker and one line first, then two speakers with alternating lines. Confirm the node's output audio and inspect the transcript/playback for labels that were accidentally spoken. For batch scripts, submit the same graph repeatedly and correlate each `prompt_id` with its output filename.
