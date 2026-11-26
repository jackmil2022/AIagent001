# caveman-commit

精简的 Conventional Commits 提交消息。重点交代改动原因。

## 功能

生成符合 Conventional Commits 规范的提交消息。标题尽量不超过 50 个字符，上限 72 个字符，使用祈使语气。原因不明显或有破坏性变更时添加正文。省略 AI 署名和 "this commit does X" 等套话。表情符号遵循项目惯例。破坏性变更、安全修复、数据迁移和回退一律附正文，为后续排查保留上下文。

仅输出提交消息。暂存、提交和修改既有提交仍由用户执行。

## 调用方式

```
/caveman-commit
```

也可使用 "write a commit"、"commit message"、"generate commit" 等说法触发。

## 输出示例

改动：新增用户资料端点。

```
feat(api): add GET /users/:id/profile

Mobile client needs profile data without the full user payload
to reduce LTE bandwidth on cold-launch screens.

Closes #128
```

改动：重命名 API，影响现有调用方。

```
feat(api)!: rename /v1/orders to /v1/checkout

BREAKING CHANGE: clients on /v1/orders must migrate to /v1/checkout
before 2026-06-01. Old route returns 410 after that date.
```

## 另见

- 完整模型指令见 [完整规则](caveman-commit.md)。
- 项目概览见 [Caveman README](https://github.com/JuliusBrussee/caveman)。
