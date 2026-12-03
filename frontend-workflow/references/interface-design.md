# 界面设计与设计系统

## 确定交付物与约束

- 明确受众、主要操作或演示目标、内容优先级、品牌、目标设备和验收条件。需要新视觉方向时，用一句话说明主题、构图和体现产品特点的设计选择。
- 浏览器 HTML 幻灯片可以从内容新建、从 PPT/PPTX 转换或优化现有 HTML。用户提供素材或可读取已有文件时即可开始。转换时保留页序、演讲者备注和获准使用的素材。演示的内容和交互遵循用户对播放媒介的要求。
- 应用内嵌演示时，应用外壳沿用项目的导航、组件和构建约束，演示区域以幻灯片的视觉、单屏布局、翻页和逐页验收规则为准。独立演示采用对应的 HTML 交付方式。

## 组件选型

1. 设计或修改网页、应用页面及其组件时，先检查现有组件和封装，明确操作、状态与渲染环境。按 [Context7 查询流程](../SKILL.md) 查相关 Ant Design 组件。React 的 `antd` 优先选官方库 `/ant-design/ant-design`。项目使用其他 Ant Design 实现时查对应框架版本。已有可复用组件时，聚焦核对所需行为和 API。
2. 按交互需求查可用组件，按名称核对属性、事件、加载与错误状态、键盘与焦点行为、布局断点和主题令牌。优先复用满足交互、无障碍与视觉要求的项目组件。否则选项目版本兼容的 Ant Design 组件或组合，核对类型、主题和渲染环境。其他组件体系用 Ant Design 作交互参考，按项目体系落地。依赖新增或升级按任务范围决定。仍有缺口时才补最小自定义实现。

## 选择视觉与组织版式

- 根据内容语言、可读性、品牌和展示条件选择字体，实际检查字体回退与加载表现。用构图、色块、图像、渐变、纹理或阴影表达信息层级和状态，并检查对比度和渲染成本。
- 网页与应用沿用现有配色、排版、布局、间距和组件令牌。需要建立或更新设计系统，或补充配色、字体和布局建议时，按下文检索 UI/UX Pro Max。用项目已有令牌或语义化 CSS 变量表达设计系统。按目标屏宽调整页面布局，检查窄屏溢出。
- 布局、字体和动效取决于浏览器特性时，通过 Context7 查实际使用的 CSS 或 Web API。HTML 幻灯片按需核对 `dvh` 与 `vh` 回退、`clamp()` 和字体加载，并依据目标设备与播放环境选择实现。
- HTML 幻灯片沿用用户选定的演示风格。风格未定且确需比较时，用同一页内容制作最多三个单页预览。可参考 Bold Signal（炭黑与橙，高对比）、Swiss Modern（白黑与红，严谨网格）、Vintage Editorial（暖白与衬线字，编辑排版）、Paper & Ink（纸色与深红，文本叙事）、Electric Studio（黑白与钴蓝）、Notebook Tabs（纸页与标签）、Pastel Geometry（柔和几何）、Split Pastel（双色分栏）、Creative Voltage（电蓝与霓虹黄）、Neon Cyber（深蓝与青品红）、Dark Botanical（近黑与暖色）或 Terminal Green（深底等宽字）。离线演示使用本地字体或系统回退。
- HTML 幻灯片在目标视口内逐页完整显示。使用 `height: 100vh`、`height: 100dvh` 和 `clamp()` 调整尺度。先拆分过密的内容，再用可读字号排版。转换时保持源稿内容的顺序和备注归属。标题页用一条标题和一句副标题，内容页通常为四到六条要点或两段短文，代码页约八到十行。需要负值时用 `calc(-1 * clamp(...))`。

## 设计交互与实现

- 使用带有可访问名称的语义控件。检查焦点、键盘顺序、触控面积与操作反馈，并为自定义手势提供可操作的替代方式。动效尊重 `prefers-reduced-motion`，动效关闭或失败时仍可访问核心内容和操作。
- 网页与应用为主要流程设计适用的加载、空、成功、错误和禁用状态，沿用项目的导航与组件行为。
- HTML 幻灯片使用语义化幻灯片区块和可访问的翻页控件。提供页码或进度，支持目标设备的键盘和触控导航，按展示需求启用滚轮翻页。减少动效模式下仍须正常切页。
- 独立 HTML 幻灯片的翻页控件优先用原生 HTML。通过 Context7 按需查 `KeyboardEvent`、Pointer Events、滚轮事件与 `prefers-reduced-motion`。内嵌幻灯片的宿主组件按组件选型流程核对。
- 独立演示默认交付一个可直接打开的 HTML 文件，内联 CSS 和 JavaScript。图片等实际资产可放在 `assets/`。应用内嵌演示沿用宿主项目的构建和组件机制。

## 验收与交付

- 评审按风险排列问题，记录页面或页码、状态、视口、复现方式和影响。分别验证目标视口、相关交互状态与键盘操作。
- 对组件行为、无障碍语义或浏览器兼容性的判断，通过 Context7 核对实际 API，再结合代码和实际操作确认。HTML 幻灯片按交付方式验证本地打开或应用内播放，并检查字体回退、目标设备翻页与减少动效模式。
- 网页与应用交付请求范围内的界面、UX 流程、设计令牌或实施方案。页面文案、素材和成品截图见 [页面内容与视觉评审](taste.md)。关键用户流程按 [浏览器验证与端到端测试](browser-testing.md) 验收。
- HTML 幻灯片在约定的大屏、常见笔记本和目标手机尺寸逐页检查。自动测量溢出和内容区域，再目视确认遮挡、字体、素材与翻页。独立演示交付可播放的 HTML 和实际使用的素材。内嵌演示交付应用中的演示入口和配套素材。转换时说明动画或排版差异。

## 按需检索 UI/UX Pro Max

`<skill>` 代表本技能目录。需要为网页或应用生成设计系统时，使用 `scripts/ui-ux/search.py --design-system` 及其配套数据。单项规则和技术栈查询使用同一个脚本。`design_system.py` 提供实现，`search.py` 是检索入口。使用项目可用的 Python 3 启动方式。

```bash
python "<skill>/scripts/ui-ux/search.py" "B2B inventory dashboard" --design-system -p "Inventory"
python "<skill>/scripts/ui-ux/search.py" "keyboard focus modal" --domain ux -n 3
python "<skill>/scripts/ui-ux/search.py" "responsive form validation" --stack react -n 3
```

- 整体视觉方向用 `--design-system`，单项问题选 `--domain`，实现细节按已确认技术栈选 `--stack`。每次聚焦一个问题。先看结果是否适合产品与平台，再应用。结果无关或为空时缩小查询重试一次，仍找不到就按已有设计和通用规则给建议，说明依据。
- 无障碍先用 UI/UX Pro Max 查用户可观察的行为，例如 `error summary validation` 或 `focus not obscured`，再通过 Context7 核对组件、框架和平台的实现契约。RTL 项目检索 `style` 或 `product` 时使用 `--rtl` 并核实 `rtl_level`，严格 RTL 可用 `--rtl=full`。按实际界面试验导航、图标、动效和图表。
- `--variance`、`--motion`、`--density` 可用于调整新设计系统。使用 `--persist` 时用 `--output-dir` 指向项目根目录。先读已有 `design-system/<project-slug>/MASTER.md` 和页面覆盖文件。需要覆盖已有文件时按用户授权使用 `--force`。
- 规则详情见 [UX 速查](ui-ux-quick-reference.md) 和 [移动应用 UI 检查](ui-ux-pro-rules.md)。
