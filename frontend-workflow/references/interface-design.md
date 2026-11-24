# 界面设计与设计系统

用于网页、应用界面、组件和可用性评审。页面文案、素材选择和成品截图的检查方式见 [页面内容与视觉评审](taste.md)。

## 定方向

- 明确使用者、主要操作、平台和信息优先级。沿用现有品牌令牌和组件。新视觉方向用一句话写清主题、构图和能体现产品特点的设计选择。
- 沿用项目已有的色彩、字体、布局、间距和组件令牌。需要建立或更新设计系统时，以 UI/UX Pro Max 的结果为建议来源，形成一套匹配品牌、内容和平台的色彩、排版、布局、间距及组件状态。用语义化 CSS 变量或项目已有令牌表达。
- 字体服务内容语言、可读性和品牌。确有风格需要时选表达力强的标题字体。评估真实字体回退和加载表现。按内容选择构图、色块、真实图像及渐变、纹理或阴影。确认这些手法能表达品牌、区分信息层级或反馈状态，并检查对比度、文本可读性与目标设备上的渲染成本。
- 设计主要流程及情况相关的加载、空、成功、错误、禁用状态。保留清楚的导航、焦点与反馈。优先原生语义控件，检查键盘顺序、可访问名称、对比度、触控面积和窄屏溢出。对自定义手势提供可操作的替代方案。动效尊重 `prefers-reduced-motion`，移动或淡入失败时内容仍可访问。

## 按需检索 UI/UX Pro Max

`<skill>` 代表本技能目录。统一使用 `assets/ui-ux/scripts/search.py --design-system` 及其配套数据生成设计系统；单项规则和技术栈查询使用同一个脚本。`design_system.py` 是配套实现模块，不作为独立检索入口。使用项目可用的 Python 3 启动方式。

```bash
python "<skill>/assets/ui-ux/scripts/search.py" "B2B inventory dashboard" --design-system -p "Inventory"
python "<skill>/assets/ui-ux/scripts/search.py" "keyboard focus modal" --domain ux -n 3
python "<skill>/assets/ui-ux/scripts/search.py" "responsive form validation" --stack react -n 3
```

- 整体视觉方向用 `--design-system`，单项问题选 `--domain`，实现细节按已确认技术栈选 `--stack`。每次聚焦一个问题。先看结果是否适合产品与平台，再应用。结果无关或为空时缩小查询重试一次，仍找不到就按已有设计和通用规则给建议，说明依据。
- 无障碍先查用户能观察到的行为，例如 `error summary validation` 或 `focus not obscured`，再查组件与框架。RTL 项目检索 `style` 或 `product` 时使用 `--rtl` 并核实 `rtl_level`，严格 RTL 可用 `--rtl=full`。按实际界面试验导航、图标、动效和图表。
- `--variance`、`--motion`、`--density` 可用于调整新设计系统。使用 `--persist` 时用 `--output-dir` 指向项目根目录。先读已有 `design-system/<project-slug>/MASTER.md` 和页面覆盖文件。需要覆盖已有文件时按用户授权使用 `--force`。
- 规则详情见 [UX 速查](../assets/ui-ux/references/quick-reference.md) 和 [移动应用 UI 检查](../assets/ui-ux/references/pro-rules.md)。

评审时指出涉及的页面、状态、视口、复现方式和影响。交付物按请求选择界面实现、UX 流程、设计令牌或文件级实施方案。
