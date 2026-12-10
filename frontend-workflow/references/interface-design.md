# 界面实现与交付

## 确定交付物与约束

- 明确交付形式、目标设备和验收条件。视觉与交互设计统一遵循 [[frontend-workflow/ui-ux-pro-max/workflow|UI/UX Pro Max]]。
- 浏览器 HTML 幻灯片可以从内容新建、从 PPT/PPTX 转换或优化现有 HTML。用户提供素材或可读取已有文件时即可开始。转换时保留页序、演讲者备注和获准使用的素材。演示的内容和交互遵循用户对播放媒介的要求。
- 应用内嵌演示时，应用外壳沿用项目的导航、组件和构建约束，演示区按已确定的设计实现。

## 组件选型

1. 检查已有组件、封装、框架与依赖版本，按 [[frontend-workflow/SKILL#组件库与 MCP|组件库与 MCP]] 确定所选库。明确每个功能区块需要覆盖的主要交互和状态。
2. 按交互语义检查项目已有组件、封装和区块。能覆盖相关状态、键盘与焦点、主题和渲染约束时直接复用。缺少合适组件时，用所选库的专用 MCP 查候选，找到可用候选即停止比较。
   - **Ant Design。** 按需用 `mcp__antd.antd_list` 查组件，用 `mcp__antd.antd_info`、`mcp__antd.antd_demo` 或 `mcp__antd.antd_changelog` 核对契约、示例和版本。
   - **shadcn/ui。** 先检查本地组件与 `components.json`。用 `mcp__shadcn.search_items_in_registries` 查组件和区块，查官方组件时显式传 `registries: ["@shadcn"]`，查项目自定义组件时传对应 registry。默认查询若返回 `No registries are configured.`，用显式 registry 对同一候选补查一次。命中后用 `mcp__shadcn.view_items_in_registries` 或 `mcp__shadcn.get_item_examples_from_registries` 验证实际用法。跨轮复用仍适用的候选和示例。
   - 组件库接口或版本约束按 [[frontend-workflow/SKILL#文档查询|文档查询规则]] 核对所需部分。
3. 只有确认没有合适的现成组件、封装或区块时，才用所选库的细粒度组件组合。组件与组合都不满足要求，或所选库与交付环境不兼容时，先查项目已接入的能力，必要时采用原生控件或最小自定义实现。说明所缺能力或不兼容点，以及替代方式。在实施任务中，于改动前说明替代方案。不要因为名称或视觉相似就跳过交互语义判断。
4. 实现前确认组件属性、事件和类型。新增 shadcn/ui 组件且项目支持时，可用 `mcp__shadcn.get_add_command_for_items` 获取命令，按项目包管理器和任务范围执行。新增后使用可用的 `mcp__shadcn.get_audit_checklist`，并运行项目检查。

## 页面和幻灯片实现

- 使用项目已有令牌或语义化 CSS 变量实现已确定的设计。核对目标屏宽、字体加载和窄屏溢出。
- 布局、字体和动效取决于浏览器特性时，按 [[frontend-workflow/SKILL#文档查询|文档查询规则]] 核对实际使用的 CSS 或 Web API。HTML 幻灯片按需核对 `dvh` 与 `vh` 回退、`clamp()` 和字体加载，并依据目标设备与播放环境选择实现。
- 离线 HTML 幻灯片使用本地字体或系统回退。
- HTML 幻灯片在目标视口内逐页完整显示。按播放环境使用 `height: 100vh`、`height: 100dvh` 和 `clamp()` 实现目标尺寸。需要负值时用 `calc(-1 * clamp(...))`。

## 交互实现

- 实现已确定的状态与反馈，核对组件的可访问名称、焦点、键盘操作和减少动效行为。
- HTML 幻灯片实现已确定的翻页与进度反馈，按目标设备验证键盘、触控和减少动效模式下的播放。
- 独立和内嵌 HTML 幻灯片的控件均按组件选型流程核对。按交付方式确认组件是否满足直接打开、离线播放或宿主兼容要求。采用原生 HTML 时，按 [[frontend-workflow/SKILL#文档查询|文档查询规则]] 核对涉及的 `KeyboardEvent`、Pointer Events、滚轮事件与 `prefers-reduced-motion`。
- 独立演示默认交付一个可直接打开的 HTML 文件，内联 CSS 和 JavaScript。图片等实际资产可放在 `assets/`。应用内嵌演示沿用宿主项目的构建和组件机制。

## 验收与交付

- 评审按风险排列问题，记录页面或页码、状态、视口、复现方式和影响。分别验证目标视口、相关交互状态与键盘操作。
- 按 [[frontend-workflow/SKILL#组件库与 MCP|组件库与 MCP]] 核对组件行为和无障碍契约。按 [[frontend-workflow/SKILL#文档查询|文档查询规则]] 核对相关浏览器兼容性，结合代码和实际操作确认。HTML 幻灯片按交付方式验证本地打开或应用内播放，并检查字体回退、目标设备翻页与减少动效模式。
- 网页与应用交付请求范围内的界面、UX 流程、设计令牌或实施方案。页面文案、素材和成品截图见 [[frontend-workflow/references/taste|页面内容与截图验收]]。关键用户流程按 [[frontend-workflow/references/browser-testing|浏览器验证与端到端测试]] 验收。
- HTML 幻灯片在约定的大屏、常见笔记本和目标手机尺寸逐页检查。自动测量溢出和内容区域，再目视确认遮挡、字体、素材与翻页。独立演示交付可播放的 HTML 和实际使用的素材。内嵌演示交付应用中的演示入口和配套素材。转换时说明动画或排版差异。
