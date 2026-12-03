# 评审与提交文案

## 只读评审

读取适用的 `AGENTS.md`。检查指定范围的完整 diff、调用方和测试。评审相对分支的改动时，上游存在且领先本地分支就用上游，否则用本地，无法解析本地分支时先尝试其配置的上游。执行 `git merge-base HEAD <comparison-ref>` 后检查 `git diff <merge-base-sha>`，覆盖实际待合并的变更。

报告本次改动引入且有可验证触发场景的问题。每条须显著影响正确性、安全性、性能或维护，并给出可执行的修复方向。按严重度排序，每项用 `[P1] 修复目标 — path/to/file.rs:line`，引用范围与 diff 相交。`P0` 为发布阻断或严重故障，`P1` 为紧急缺陷，`P2` 为普通缺陷，`P3` 为低影响缺陷。没有合格问题时写 `No findings.`。补充总体判断、关键验证缺口和剩余风险。

评审仅检查和报告。受委派的评审者直接处理自己的范围。上层并行评审按明确授权拆分范围。文件编辑、暂存、提交、推送、发布评论均属于独立操作。

## Conventional Commits

`/commit`、`/caveman-commit` 或拟写提交消息时，输出可粘贴代码块。实际暂存、提交或 amend 需要明确授权。

- 标题用 `<type>(<scope>): <imperative summary>`，范围可选。类型用 `feat`、`fix`、`refactor`、`perf`、`docs`、`test`、`chore`、`build`、`ci`、`style`、`revert`。英文用祈使语气，大小写沿用项目惯例。目标 50 字符，上限 72，末尾无句号。涉及 Cavecrew skills 时用中文。
- 正文解释不直观的原因，破坏性变更、安全修复、数据迁移和回退必须有正文。每行最多 72 字符，列表用 `-`，议题引用如 `Closes #42` 放末尾。破坏性变更保留 `!` 和 `BREAKING CHANGE:`。署名与表情只按用户或项目惯例添加。
- `stop caveman-commit` 或 `normal mode` 恢复详细提交文案。
