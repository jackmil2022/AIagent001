---
name: caveman-commit
description: >
  生成符合 Conventional Commits 规范、只保留提交意图的精简消息。适用于「写提交消息」、
  「commit message」、「write a commit」、/commit 或 /caveman-commit。
---

提交消息简短、准确，遵循 Conventional Commits。省去套话，优先解释改动原因。

## 规则

**标题行**
- `<type>(<scope>): <imperative summary>`，其中 `<scope>` 可选。
- 类型：`feat`、`fix`、`refactor`、`perf`、`docs`、`test`、`chore`、`build`、`ci`、`style`、`revert`。
- 使用祈使语气。英文用 "add"、"fix"、"remove"，避免 "added"、"adds"、"adding"。
- 尽量不超过 50 个字符，上限 72 个字符。
- 末尾不加句号。
- 冒号后的大小写遵循项目惯例。

**正文（按需）**
- 标题已解释清楚时，省略正文。
- 仅在需要解释不显而易见的原因、破坏性变更、迁移事项或关联议题时加正文。
- 每行不超过 72 个字符。
- 项目符号用 `-`，不用 `*`。
- 在末尾引用议题或拉取请求，如 `Closes #42`、`Refs #17`。

**禁止项**
- "This commit does X"、"I"、"we"、"now"、"currently"。具体改动可从 diff 看出。
- "As requested by..."。使用 `Co-authored-by` 尾注。
- "Generated with Claude Code" 等 AI 署名。仅在用户规则要求 `Assisted-by` 或其他 AI 署名时添加对应尾注。
- 表情符号，项目惯例要求时除外。
- 范围已指明文件时，重复写文件名。

## 示例

改动：为用户资料添加新端点，正文解释原因。
- ❌ "feat: add a new endpoint to get user profile information from the database"
- ✅
  ```
  feat(api): add GET /users/:id/profile

  Mobile client needs profile data without the full user payload
  to reduce LTE bandwidth on cold-launch screens.

  Closes #128
  ```

改动：破坏性 API 变更。
- ✅
  ```
  feat(api)!: rename /v1/orders to /v1/checkout

  BREAKING CHANGE: clients on /v1/orders must migrate to /v1/checkout
  before 2026-06-01. Old route returns 410 after that date.
  ```

## 必须解释的改动

破坏性变更、安全修复、数据迁移和回退既有提交一律附正文。保留后续排查所需的上下文，不能压缩成单行标题。

## 操作边界

仅生成提交消息。不得运行 `git commit`、暂存文件或修改上一条提交。输出可直接粘贴的代码块。收到 "stop caveman-commit" 或 "normal mode" 时，恢复详细提交风格。
