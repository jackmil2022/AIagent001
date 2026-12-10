# 旧版 Taste 工作流

此目录存档旧版 Taste 的素材、参考和脚本，供明确要求维护这些资源时使用。当前 UI/UX 设计与设计评审统一采用 [[frontend-workflow/ui-ux-pro-max/workflow|UI/UX Pro Max]]。维护旧版工具时，可在项目目录运行 `node "<skill>/references/taste-legacy/scripts/draw.mjs" --list directions` 查看旧版方向，或运行 `node "<skill>/references/taste-legacy/scripts/lint.mjs" <项目文件或目录>` 执行旧版检查。`<skill>` 是 `frontend-workflow` 技能目录。

旧版脚本遇到运行时 API、浏览器协议或兼容性问题时，按 [[frontend-workflow/SKILL#文档查询|文档查询规则]] 核对实际 Node.js 和目标浏览器版本，再用原命令复查。
