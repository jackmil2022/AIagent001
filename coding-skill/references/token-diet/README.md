# token-diet

面向 Claude Code、Codex、Cursor、Windsurf 和 Cline 的常驻 token 优化技能。精简整个会话中的回复、文档、测试、代码、上下文和工具调用，保证正确性。原文记录的 Sonnet 5 实测中，三类会话平均账单约低 31%（各类降幅 17%–54%），输出 token 降低 30%–81%。

## 安装

```bash
# 单行安装，自动检测 Claude Code、Codex 等环境。
curl -fsSL https://raw.githubusercontent.com/Kulaxyz/token-diet/main/install.sh | bash

# 使用 `bash -s --` 传递选项，例如启用极简级别。
curl -fsSL https://raw.githubusercontent.com/Kulaxyz/token-diet/main/install.sh | bash -s -- --ultra
```

也可克隆仓库后运行 `./install.sh`。`--ultra` 启用极简聊天模式，`--uninstall` 卸载。用 `-a claude|codex|cursor|windsurf|cline|all|print` 选择目标，加 `--project` 则局部安装到当前仓库。安装后常驻生效，也可随时调用 `/token-diet [on|lite|ultra|off]`。

## 功能

- **回复**先给结果，省略开场与结束套话，报告变化和影响。
- **文档、记忆、交接、计划和注释**用尽量少的文字写全所需信息。注释说明代码本身解释不了的原因。
- **测试**覆盖关键和边界路径，合并相关场景。每个会话最多 10 个测试。资金、鉴权、数据丢失路径须覆盖。
- **代码**仅实现需求（YAGNI），遵循项目惯例，保持可读并清理死代码。
- **上下文**先搜索再读，只取所需行。批量读取，减少轮次，复用已有上下文。
- **工具**批量处理独立调用。信息足以行动即停止探索。迭代期间运行定向测试。
- **子 Agent**将范围清楚的大面积搜索委派给成本较低的模型，涉及正确性的验证由当前模型完成。指令精简而完整。
- **底线**精简输出。保留正确性所需推理、关键测试覆盖与代码、命令和错误消息的原文。

## 级别

`on`（默认，应用上述规则）、`lite`（仅沟通和产物）、`ultra`（极简回复和进度，代码、测试和文档保持精确）、`off`（暂停）。

## `ultra` 聊天回复示例

以下 token 数按英文原文用 `o200k_base` 测量。

**普通回复（102 token）**。Stripe webhook 签名验证失败，是因为你把框架解析后的 JSON 请求体传给了 `constructEvent`。Stripe 用请求的原始字节计算签名，解析后的数据与原始字节不再一致。应该读取原始请求体，例如在 Next.js 路由用 `req.text()`，再把字符串传给 `constructEvent`。

**`ultra` 回复（34 token，少 66%）**。`constructEvent` 验证原始字节。JSON 解析后验证失败。读原始请求体（`req.text()` 或 Buffer）再传入。修改 `webhook/route.ts`。

## Sonnet 5 实测数据

| 会话类型 | 输出 token | 账单 |
|---|--:|--:|
| 输出密集（建议、计划、解释） | −81% | −54% |
| 改代码并测试（`nestjs/nest`，1673 个文件） | −49% | −22% |
| 阅读理解密集 | −30% | −17% |
| **平均** | **−53%** | **−31%** |

三种场景用不加权平均值。54% 是账单降幅最大的一组。原文报告每次运行均保持正确性。方法和完整表格见 [`bench/RESULTS.md`](bench/RESULTS.md)。可用 `ANTHROPIC_API_KEY=… node bench/bench.mjs` 复现。

## 常驻机制

技能正文按需加载。安装程序用每次会话均触发的方式注入指令，例如 Claude Code 的 `SessionStart` 钩子，或 Codex 的 `AGENTS.md` 及 Cursor、Windsurf、Cline 的常载规则文件。[caveman](https://github.com/JuliusBrussee/caveman) 也采用这一机制。
