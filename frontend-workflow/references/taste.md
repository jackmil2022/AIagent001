# 页面内容与截图验收

用于网页和应用的文案、素材与截图验收。设计决策和设计评审统一采用 [[frontend-workflow/ui-ux-pro-max/workflow|UI/UX Pro Max]]。HTML 幻灯片的转换和逐页验收见 [[frontend-workflow/references/interface-design|界面实现与交付]]。

## 页面内容

- 按已确认的页面结构和用户流程编写文案，用产品、服务或项目资料核对关键信息。
- 使用真实或经授权的素材，按许可记录来源与署名。展示应用片段时采用真实数据或清楚标注示例数据，保证状态、标签和数值相互一致。
- 素材呈现依赖图片组件时，按 [[frontend-workflow/SKILL#组件库与 MCP|组件库与 MCP]] 核对契约。涉及响应式资源、裁切、字体加载或框架配置时，按 [[frontend-workflow/SKILL#文档查询|文档查询规则]] 核对。

## 成品评审

- 在目标桌面和移动视口查看实际截图，核对布局与交付要求，记录内容缺失、文本溢出或图像裁切异常。
- 检查键盘操作、交互状态与减少动效设置。根据问题对用户的影响排序，修正后在相同视口和状态复查。存在生产构建时优先检查最终交付版本。
- 截图发现疑似组件契约、状态或兼容性问题时，按 [[frontend-workflow/SKILL#组件库与 MCP|组件库与 MCP]] 核对组件文档，按 [[frontend-workflow/SKILL#文档查询|文档查询规则]] 核对框架或平台行为，再查看实现或在浏览器复现。仅有截图时标明实际观察到的现象和待验证行为。
- 用项目已有的浏览器、截图与测试工具记录证据。涉及实际操作时按 [[frontend-workflow/references/browser-testing|浏览器验证与端到端测试]] 验证。

仅在明确要求维护旧版素材或脚本时，查阅 [[frontend-workflow/references/taste-legacy/workflow|旧版 Taste 维护说明]]。
