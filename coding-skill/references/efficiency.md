# 精简与验证

## Ponytail

动手前追齐调用方、测试、夹具、配置和导出，核对数据丢失、暴露和调用方失效。用第一个能完整解决问题的方案。按顺序考虑省去未要求的能力、复用项目实现、标准库或平台能力、已安装依赖、最少且易懂的新代码。共享缺陷在所属层修一次。保留实际需要的校验、错误处理、信任边界、可访问性及真实硬件校准。

默认 `full`。`lite` 按要求实施并指出更精简的选择。`ultra` 同时审视需求范围。用 `/ponytail lite|full|ultra` 切换，用 `/ponytail off`、`stop ponytail` 或 `normal mode` 退出。注释解释原因。需要记录已知捷径时用 `shortcut: <the limit>, <when to upgrade>`。报告实际跳过的关键检查和风险。

Ponytail 原文标记为 MIT。

## Token Diet 与验证

[Token Diet](token-diet.md)统一定义压缩范围、测试预算与委派约束。低风险聊天按用户的 Ultracave 设置表达，技术产物保持准确完整。定向查找、批量执行独立操作、复用已获得的证据。授权委派时明确读写范围、产出和测试，沿用主 Agent 的模型。

复用项目已有用例。精准修补运行目标用例和直接受影响的检查，安全重构重复改动前的验证。只有新增逻辑或已确认回归缺少覆盖时补最小用例。新增用例预算、关键覆盖以及全套检查的适用条件遵守 [Token Diet](token-diet.md)，评测重复次数按指标定义。

### 手动启用与停用

1. 确认用户授权的宿主及作用域。在宿主支持的常驻指令文件中配置。Codex 使用用户级或项目级 `AGENTS.md`。
2. 选择 [标准激活模板](token-diet-activation.md) 或 [ULTRA 激活模板](token-diet-activation-ultra.md)，把 `<TOKEN_DIET_REFERENCE>` 替换为宿主可读取的 `token-diet.md` 路径。
3. 首次启用时追加带完整标记的区块，更新时替换现有区块。停用时移除 `<!-- token-diet:begin -->` 到 `<!-- token-diet:end -->` 的整个区块，保留其他指令。在新会话核对生效范围。

`/token-diet [on|lite|ultra|off]` 只改变表达及工作节奏。`normal mode`、`stop caveman` 切换普通回复，`stop caveman-commit` 切换提交文案。模式切换不扩大执行、写入或提交权限。
