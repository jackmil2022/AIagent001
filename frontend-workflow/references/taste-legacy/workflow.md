# 旧版 Taste 工作流

前端任务使用 [界面设计](../interface-design.md) 和 [页面内容与视觉评审](../taste.md)。项目品牌、现有设计系统及 UI/UX Pro Max 建议提供配色、字体和布局依据。视觉表现按品牌、内容、可读性和性能选择。此目录保留旧版 Taste 的素材、参考和脚本，不参与默认工作流。明确需要使用旧版工具时，可在项目目录运行 `node "<skill>/references/taste-legacy/scripts/draw.mjs" --list directions` 查看旧版方向，或运行 `node "<skill>/references/taste-legacy/scripts/lint.mjs" <项目文件或目录>` 执行旧版检查。`<skill>` 是 `frontend-workflow` 技能目录。

旧版脚本遇到运行时 API、浏览器协议或兼容性问题时，按 [Context7 查询流程](../implementation.md#context7-mcp-文档查询) 核对实际 Node.js 和目标浏览器版本，再用原命令复查。
