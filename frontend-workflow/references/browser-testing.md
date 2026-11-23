# 浏览器验证与端到端测试

优先复用项目已有浏览器测试与 fixture。视觉检查关注排版、可见性和状态，功能检查验证用户操作及其结果。修复现有缺陷时先取得可复现证据，再运行最有针对性的检查。优先覆盖主要操作、失败恢复及任务相关的授权、资金或数据完整性路径。

## Playwright

- 用角色、标签等用户可感知语义定位，必要时用稳定的测试 ID。从已有测试数据或隔离 fixture 启动测试，关键交易用测试环境和测试账号。每个测试自行建立所需状态，使其可独立运行和重试。
- 用自动等待和可重试断言，例如 `await expect(locator).toBeVisible()`。需要等待网络时可先注册特定响应监听，再触发动作，同时验证最终界面状态。固定延时和全局 `networkidle` 容易掩盖业务就绪条件，持续请求页面尤其如此。
- 复用跨测试的页面操作。页面对象只封装重复且稳定的交互，让断言可表达用户结果。跑单个失败测试，按需用 `--repeat-each` 检查偶发问题，记录根因。重试统计与首轮结果分别看。已有隔离策略时关联问题记录并明确恢复条件。
- 逐步运行受影响的浏览器或视口。按项目配置收集截图、trace 和失败视频。CI 排查可用 `trace: 'on-first-retry'`。需要程序化 trace 时查项目安装版本的 `BrowserContext` tracing API。用现有 runner 的 worker、重试及环境条件，按实际运行速度和隔离性调整。

```typescript
const save = page.getByRole('button', { name: '保存' });
await save.click();
await expect(page.getByRole('status')).toContainText('已保存');
```

这段代码需要项目支持相应角色及文本。验证规范见 [Playwright 最佳实践](https://playwright.dev/docs/best-practices)。

交付时报告所跑命令、浏览器与视口、成功或失败的场景，以及现有 trace 或截图位置。真实业务流程用隔离环境验证，涉及外部写操作按任务授权执行。
