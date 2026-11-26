# 模型升级指南

只有无法获取在线迁移指南时，才将本文件作为随附的备用路由指南。

升级到最新、当前、默认或未指定的模型时：

1. 遵循 `references/model-migration.md` 中针对各平台的解析器说明。
2. 按原样获取返回的 `migrationGuideUrl`；只有需要提示指导或修改提示时，才获取 `promptingGuideUrl`。
3. 以在线指南为准。
4. 如果远程获取失败，应说明当前使用的是随附备用指南。

用户明确指定 GPT-6 模型时：

1. 保留用户明确指定的目标；不要运行最新模型解析器。
2. 获取 GPT-6 在线模型指南：

   https://developers.openai.com/api/docs/guides/latest-model/gpt-6-astra.md

3. 核实目标模型当前的官方页面和兼容性规则；同系列示例不能证明该系列的每个模型都受支持。如果无法核实可用性或兼容性，应保留用户指定的目标并报告阻碍，不要替换模型或实施未经验证的迁移。
4. 只有在仍需技能专属迁移判断时，才阅读 `references/upgrading-to-gpt-6-astra.md`。
5. 只有需要修改提示时，才阅读 `references/prompting-guide.md`。

对于其他明确指定的模型目标，应保留该目标并获取其当前官方指南。不要复用其他模型的默认值、API 结构或兼容性规则，包括仅适用于 Astra 的 Sol 或 Luna 限制。
