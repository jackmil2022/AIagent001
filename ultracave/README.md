# ultracave

Caveman 风格，剥去语法。使用短语。够用时只用一个词。每个事实只说一次。

与 caveman 一样：代码、命令、路径、错误、数字和否定表述一律不改。其余内容可精简。

**启用：**在 Claude Code 中使用 `/ultracave`。`/caveman ultra` 仍可作为别名。

**适用：**快速阅读，只想看关键信息时。

**不适用：**新手引导、安全评审，以及供其他人阅读的内容。遇到警告和不可逆操作时，Ultracave 会自动改用普通表达。

曾以 3.1.0 技能文本进行一次测量（`evals/snapshots/results.json`：claude-opus-5-5、十条提示、单次运行、仅测输出长度、tiktoken o200k 近似值）：相较普通的 `Answer concisely.` 对照组，输出 token 数中位数减少 35%。这只衡量长度，不代表正确性。参见 [docs/HONEST-NUMBERS.md](../../docs/HONEST-NUMBERS.md)。
