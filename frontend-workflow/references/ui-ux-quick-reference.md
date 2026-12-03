# 速查表：完整规则集（共 10 类）

进行 UI 评审、审计或需要查看完整分类清单时，阅读本文件。每条规则也逐字收录在 [UX 指南数据](../assets/ui-ux/ux-guidelines.csv)或[应用界面数据](../assets/ui-ux/app-interface.csv)中，可分别通过 `--domain ux` 和 `--domain web` 搜索。

从规则定位到具体交互后，按 [Context7 查询流程](../SKILL.md) 核对组件、框架或浏览器行为。涉及选型时按 [界面设计](interface-design.md) 查组件，再在实际视口与状态验证。

## 速查

### 1. 无障碍（关键）

- `color-contrast` - 普通文字对比度至少 4.5:1（大号文字 3:1）；Material Design。
- `focus-states` - 交互元素具有清晰可见的焦点环（2–4px；Apple HIG、MD）。
- `alt-text` - 为有意义的图像提供描述性替代文本。
- `aria-labels` - 仅图标按钮使用 aria-label；原生端使用 accessibilityLabel（Apple HIG）。
- `icon-context` - 语义取决于用途：可见文字旁的装饰图标从无障碍树中隐藏；有意义的图标需提供文本替代；图标控件需有可访问名称及适用状态。
- `keyboard-nav` - Tab 顺序与视觉顺序一致；完整支持键盘操作（Apple HIG）。
- `form-labels` - 使用带 for 属性的 label。
- `skip-links` - 为键盘用户提供跳转至主要内容的链接。
- `heading-hierarchy` - 标题按 h1→h6 顺序排列，不跳级。
- `color-not-only` - 不要只用颜色传递信息（添加图标/文字）。
- `dynamic-type` - 支持系统文字缩放；文字变大时避免截断（Apple Dynamic Type、MD）。
- `reduced-motion` - 尊重 prefers-reduced-motion；按需减少/禁用动画（Apple Reduced Motion API、MD）。
- `voiceover-sr` - 提供有意义的 accessibilityLabel/accessibilityHint；确保 VoiceOver/屏幕阅读器的阅读顺序合理（Apple HIG、MD）。
- `escape-routes` - 在模态框和多步骤流程中提供取消/返回方式（Apple HIG）。
- `keyboard-shortcuts` - 保留系统和无障碍快捷键；为拖放操作提供键盘替代方式（Apple HIG）。
- `focus-not-obscured` - 粘性 UI、遮罩层和横幅不得遮挡键盘焦点所在的控件（WCAG 2.2 AA）。
- `focus-not-obscured-enhanced` - 确保整个焦点组件都可见（WCAG 2.2 AAA）。
- `focus-appearance` - 核实焦点指示器面积及 3:1 状态对比度；仅有可见焦点还不够（WCAG 2.2 AAA）。
- `dragging-alternative` - 每个由作者控制的拖动操作都需提供单指和键盘替代方式（WCAG 2.2 AA）。
- `web-target-size` - 网页指针目标至少为 24×24 CSS px，或记录例外；不要替换为原生单位（WCAG 2.2 AA）。
- `consistent-help` - 同一组页面中，重复出现的帮助机制应保持相同相对顺序（WCAG 2.2 A）。
- `redundant-entry` - 除非必须重新输入，否则复用同一流程中已提供的信息（WCAG 2.2 A）。
- `accessible-authentication` - 允许使用密码管理器和粘贴；提供无需认知能力的身份验证方式（WCAG 2.2 最低要求、AA）。数据集中未包含增强级 AAA 标准。
- `auto-rotation-controls` - 轮播和动态内容需提供暂停/停止控件，并在获得焦点或启用减少动态效果时停止（WAI）。
- `contextual-live-badge-updates` - 计数/状态变化时，以完整上下文短语播报且不移动焦点；使用一个合适的 live/status 区域，并仅在需要时进行原子更新。

### 2. 触控与交互（关键）

- `touch-target-size` - 最小 44×44pt（Apple）/48×48dp（Material）；必要时将命中区域扩展至可见边界之外。
- `touch-spacing` - 触控目标之间至少间隔 8px/8dp（Apple HIG、MD）。
- `hover-vs-tap` - 主要交互使用点击/轻触；不要只依赖悬停。
- `loading-buttons` - 异步操作期间禁用按钮，并显示转圈或进度。
- `error-feedback` - 在问题附近显示清晰错误消息。
- `cursor-pointer` - 网页中可点击元素添加 cursor-pointer。
- `gesture-conflicts` - 避免在主要内容上使用横向滑动；优先纵向滚动。
- `tap-delay` - 使用 touch-action: manipulation 减少 300ms 延迟（Web）。
- `standard-gestures` - 一致使用平台标准手势，不要重新定义（如返回滑动、捏合缩放）（Apple HIG）。
- `system-gestures` - 不要拦截系统手势（控制中心、返回滑动等）（Apple HIG）。
- `press-feedback` - 按下时提供视觉反馈（波纹/高亮；MD 状态层）。
- `haptic-feedback` - 确认和重要操作使用触觉反馈；避免过度使用（Apple HIG）。
- `gesture-alternative` - 不要只提供手势交互；关键操作始终提供可见控件。
- `safe-area-awareness` - 主要触控目标应避开刘海、Dynamic Island、手势栏和屏幕边缘。
- `no-precision-required` - 避免要求用户精确点击小图标或细边缘。
- `swipe-clarity` - 滑动操作需有清晰提示（箭头、标签、教程）。
- `drag-threshold` - 开始拖动前设置移动阈值，避免误触拖动。

### 3. 性能（高优先级）

- `image-optimization` - 使用 WebP/AVIF、响应式图像（srcset/sizes），并延迟加载非关键素材。
- `image-dimension` - 声明 width/height 或使用 aspect-ratio，避免布局偏移（Core Web Vitals：CLS）。
- `font-loading` - 使用 font-display: swap/optional，避免文字不可见（FOIT）；预留空间以减少布局偏移（MD）。
- `font-preload` - 只预加载关键字体；避免为每个变体都预加载。
- `critical-css` - 优先加载首屏所需 CSS（内联关键 CSS 或尽早加载样式表）。
- `lazy-loading` - 通过动态导入/路由级拆分延迟加载非主视觉组件。
- `bundle-splitting` - 按路由/功能拆分代码（React Suspense / Next.js dynamic），减少初始加载和 TTI。
- `third-party-scripts` - 第三方脚本使用 async/defer 加载；审查并移除不必要的脚本（MD）。
- `reduce-reflows` - 避免频繁读取/写入布局；批量执行 DOM 读取，再统一写入。
- `content-jumping` - 为异步内容预留空间，避免布局跳动（Core Web Vitals：CLS）。
- `lazy-load-below-fold` - 首屏以下图像和大型媒体使用 loading="lazy"。
- `virtualize-lists` - 对 50 项以上的列表使用虚拟化，提升内存效率和滚动性能。
- `main-thread-budget` - 每帧工作控制在约 16ms 以内以达到 60fps；将重任务移出主线程（HIG、MD）。
- `progressive-loading` - 耗时超过 1s 的操作使用骨架屏/微光占位，避免长时间阻塞式转圈（Apple HIG）。
- `input-latency` - 点击/滚动的输入延迟控制在约 100ms 以内（Material 响应标准）。
- `tap-feedback-speed` - 点击后 100ms 内提供视觉反馈（Apple HIG）。
- `debounce-throttle` - 对高频事件（滚动、缩放、输入）使用 debounce/throttle。
- `offline-support` - 提供离线状态提示和基础回退（PWA/移动端）。
- `network-fallback` - 为慢网络提供降级模式（低分辨率图像、减少动画）。

### 4. 风格选择（高优先级）

- `style-match` - 风格应匹配产品类型（使用 `--design-system` 获取建议）。
- `consistency` - 所有页面使用统一风格。
- `no-emoji-icons` - 使用 SVG 图标（Heroicons、Lucide），不用 Emoji。
- `color-palette-from-product` - 根据产品/行业选择配色（搜索 `--domain color`）。
- `effects-match-style` - 阴影、模糊和圆角应符合选定风格（玻璃/扁平/黏土等）。
- `platform-adaptive` - 遵循平台习惯（iOS HIG 与 Material），包括导航、控件、排版和动效。
- `state-clarity` - 悬停/按下/禁用状态应清晰区分且保持风格一致（Material 状态层）。
- `elevation-consistent` - 卡片、底部面板和模态框使用统一的高度/阴影层级；避免随意设置阴影。
- `dark-mode-pairing` - 同时设计浅色/深色版本，确保品牌、对比度和风格一致。
- `icon-style-consistent` - 全产品使用一套图标集/视觉语言（描边宽度、圆角半径）。
- `system-controls` - 优先使用原生/系统控件；仅在品牌需要时才完全自定义（Apple HIG）。
- `blur-purpose` - 模糊用于提示背景可关闭（模态框、面板），不要纯作装饰（Apple HIG）。
- `primary-action` - 每屏只设一个主要 CTA；次要操作在视觉上弱化（Apple HIG）。

### 5. 布局与响应式（高优先级）

- `viewport-meta` - 设置 width=device-width initial-scale=1（绝不禁用缩放）。
- `mobile-first` - 先设计移动端，再扩展到平板和桌面端。
- `breakpoint-consistency` - 使用系统化断点（如 375 / 768 / 1024 / 1440）。
- `readable-font-size` - 移动端正文至少 16px（避免 iOS 自动放大）。
- `line-length-control` - 移动端每行 35–60 字符；桌面端 60–75 字符。
- `horizontal-scroll` - 移动端不应出现横向滚动；确保内容适配视口宽度。
- `spacing-scale` - 使用 4pt/8dp 递增间距系统（Material Design）。
- `touch-density` - 组件间距应适合触控：不要太挤，也不能导致误触。
- `container-width` - 桌面端容器最大宽度保持一致（max-w-6xl / 7xl）。
- `z-index-management` - 定义分层 z-index 尺度（如 0 / 10 / 20 / 40 / 100 / 1000）。
- `fixed-element-offset` - 固定导航栏/底栏应为下方内容预留安全间距。
- `scroll-behavior` - 避免嵌套滚动区域干扰主要滚动体验。
- `viewport-units` - 移动端优先使用 min-h-dvh，而非 100vh。
- `orientation-support` - 横屏模式下布局仍应可读、可操作。
- `content-priority` - 移动端优先展示核心内容；次要内容可折叠或隐藏。
- `visual-hierarchy` - 通过字号、间距和对比度建立层级，不要只依赖颜色。
- `compact-label-overflow` - 根据语义选择徽章、状态标签、筛选标签或可移除值；确保关键信息仍可见，无法避免截断时应向指针和键盘用户说明。
- `chip-collection-reflow` - 优先换行标签集合，不要先缩小标签；将 `+n` 溢出摘要做成可操作的展开控件，而不是直接隐藏值。

### 6. 排版与色彩（中优先级）

- `line-height` - 正文行高使用 1.5-1.75。
- `line-length` - 每行限制在 65-75 个字符。
- `font-pairing` - 标题和正文字体气质应相互匹配。
- `font-scale` - 使用一致的字号阶梯（如 12、14、16、18、24、32）。
- `contrast-readability` - 浅色背景使用较深文字（如白底搭配 slate-900）。
- `text-styles-system` - 使用平台排版系统：iOS 11 种 Dynamic Type 样式 / Material 5 类文字角色（display、headline、title、body、label）（HIG、MD）。
- `weight-hierarchy` - 用字重强化层级：标题 Bold（600–700）、正文 Regular（400）、标签 Medium（500）（MD）。
- `color-semantic` - 定义语义化颜色令牌（primary、secondary、error、surface、on-surface），不要在组件中直接写十六进制值（Material 色彩系统）。
- `color-dark-mode` - 深色模式使用低饱和/更浅色调变体，不要反转颜色；单独检查对比度（HIG、MD）。
- `color-accessible-pairs` - 前景/背景组合对比度须达到 4.5:1（AA）或 7:1（AAA）；使用工具验证（WCAG、MD）。
- `color-not-decorative-only` - 功能色（错误红、成功绿）还需搭配图标/文字；不要仅靠颜色表达含义（HIG、MD）。
- `truncation-strategy` - 优先换行而非截断；必须截断时使用省略号，并通过工具提示/展开提供完整文本（Apple HIG）。
- `letter-spacing` - 遵循平台默认字距；避免正文使用过紧字距（HIG、MD）。
- `number-tabular` - 数据列、价格和计时器使用等宽数字，避免布局偏移。
- `whitespace-balance` - 有意安排留白以分组相关项目并分隔分区；避免视觉杂乱（Apple HIG）。
- `heading-line-balance` - 短标题可使用均衡换行作为渐进式、由用户代理控制的启发式；保持自然换行可读，不要用通用不换行空格强行连接末尾词语。
- `long-token-wrapping` - 允许 URL、ID 和用户内容通过 `overflow-wrap: anywhere` 以及可收缩的 flex/grid 文本子项重新换行；普通正文不要使用 `word-break: break-all`。

### 7. 动画（中优先级）

- `duration-timing` - 根据距离、复杂度、平台和用户场景选择共享动效令牌；测试反馈是否仍然灵敏，不要将某个时长范围视为通用标准。
- `transform-performance` - 只动画 transform/opacity；避免动画化 width/height/top/left。
- `loading-states` - 根据预期等待时长和平台/组件指南匹配反馈；极快操作不要闪现指示器，也不要让用户无故长时间等待。
- `excessive-motion` - 每个视图最多动画 1-2 个关键元素。
- `easing` - 入场时减速，离场时加速；只有真实匀速的进度或旋转才使用线性动画。
- `motion-meaning` - 每个动画都应表达因果关系，而非仅作装饰（Apple HIG）。
- `state-transition` - 状态变化（悬停/激活/展开/收起/模态）应平滑过渡，避免突然切换。
- `continuity` - 页面/屏幕过渡应保持空间连续性（共享元素、定向滑动）（Apple HIG）。
- `parallax-subtle` - 谨慎使用视差；必须遵循减少动态效果设置，且不能造成眩晕（Apple HIG）。
- `spring-physics` - 为获得自然感，优先使用弹簧/物理曲线，而非线性或 cubic-bezier（Apple HIG 流体动画）。
- `exit-faster-than-enter` - 离场动画应短于入场动画（约为入场时长的 60–70%），以提升响应感（MD motion）。
- `stagger-sequence` - 列表/网格项每项错开 30–50ms 入场；避免同时出现或显现过慢（MD）。
- `shared-element-transition` - 使用共享元素/主视觉过渡，保持屏幕间视觉连续性（MD、HIG）。
- `interruptible` - 动画必须可中断；用户点击/手势应立即取消正在进行的动画（Apple HIG）。
- `no-blocking-animation` - 动画期间绝不阻塞用户输入；UI 必须保持可交互（Apple HIG）。
- `fade-crossfade` - 同一容器内替换内容时使用交叉淡化（MD）。
- `scale-feedback` - 可点击卡片/按钮按下时轻微缩放（0.95–1.05），松开后恢复（HIG、MD）。
- `gesture-feedback` - 拖动、滑动和捏合应提供实时视觉反馈，跟随手指移动（MD Motion）。
- `hierarchy-motion` - 通过位移/缩放方向表达层级：从下方进入表示深入，向上离场表示返回（MD）。
- `motion-consistency` - 全局统一时长/缓动令牌，让所有动画节奏和观感一致。
- `opacity-threshold` - 淡化元素不应长期停留在低于 0.2 的不透明度；应完全淡出或保持可见。
- `modal-motion` - 模态框/面板应从触发源开始动画（缩放+淡入或滑入），以提供空间上下文（HIG、MD）。
- `navigation-direction` - Forward navigation animates left/up; backward animates right/down — keep direction logically consistent (HIG)
- `layout-shift-avoid` - 动画不得导致布局重排或 CLS；位置变化使用 transform。
- `cancellable-state-transitions` - 状态快速变化时，应安全取消/替换之前的微交互，明确设置新最终状态，且正确性不得依赖动画结束事件。

### 8. 表单与反馈（中优先级）

- `input-labels` - 每个输入框均有可见标签（不能只使用占位符）。
- `error-placement` - 在相关字段下方显示具体错误，并通过 aria-describedby 关联。
- `submit-feedback` - 提交后显示加载状态，再显示成功/错误状态。
- `required-indicators` - 标记必填字段（如使用星号）。
- `empty-states` - 无内容时提供有帮助的说明和操作。
- `toast-dismiss` - 提示 Toast 在 3-5 秒后自动消失。
- `confirmation-dialogs` - 执行破坏性操作前进行确认。
- `input-helper-text` - 复杂输入框下方提供持续显示的辅助说明，不要只依赖占位符（Material Design）。
- `disabled-states` - 禁用元素降低不透明度（0.38–0.5）、改变光标并设置语义属性（MD）。
- `progressive-disclosure` - 逐步展示复杂选项；不要一开始就让用户应接不暇（Apple HIG）。
- `inline-validation` - 在失焦时校验（而非每次按键）；用户完成输入后再显示错误（MD）。
- `input-type-keyboard` - 使用语义化输入类型（email、tel、number），以触发正确的移动端键盘（HIG、MD）。
- `password-toggle` - 为密码字段提供显示/隐藏切换（MD）。
- `autofill-support` - 使用 autocomplete / textContentType 属性支持系统自动填充（HIG、MD）。
- `undo-support` - 允许撤销破坏性或批量操作（如通过 Toast 提示“撤销删除”）（Apple HIG）。
- `success-feedback` - 使用简短视觉反馈（勾选标记、Toast、颜色闪现）确认操作已完成（MD）。
- `error-recovery` - 错误消息必须包含明确的恢复方式（重试、编辑、帮助链接）（HIG、MD）。
- `multi-step-progress` - 多步骤流程显示步骤指示器或进度条，并允许返回（MD）。
- `form-autosave` - 长表单应自动保存草稿，避免意外关闭导致数据丢失（Apple HIG）。
- `sheet-dismiss-confirm` - 关闭含未保存更改的面板/模态框前要求确认（Apple HIG）。
- `error-clarity` - 错误消息须说明原因及修复方法（不能只写“输入无效”）（HIG、MD）。
- `field-grouping` - 按逻辑对相关字段分组（fieldset/legend 或视觉分组）（MD）。
- `read-only-distinction` - 只读状态在视觉和语义上都应与禁用状态不同（MD）。
- `focus-management` - 多个错误导致提交失败后，焦点应移至错误摘要；没有摘要时移至第一个无效字段。
- `error-summary` - 提交失败后在顶部放置可聚焦的错误摘要，每项链接到对应无效字段，并保留字段内联错误。
- `touch-friendly-input` - 移动端输入框高度至少为 ≥44px，以满足触控目标要求（Apple HIG）。
- `destructive-emphasis` - 破坏性操作使用语义化危险色（红色），并在视觉上与主要操作分开（HIG、MD）。
- `toast-accessibility` - Toast 不得抢占焦点；使用 aria-live="polite" 通知屏幕阅读器（WCAG）。
- `aria-live-errors` - 表单错误使用 aria-live 区域或 role="alert" 通知屏幕阅读器（WCAG）。
- `contrast-feedback` - 错误/成功状态颜色对比度须达到 4.5:1（WCAG、MD）。
- `timeout-feedback` - 请求超时时显示清晰提示和重试选项（MD）。

### 9. 导航模式（高优先级）

- `bottom-nav-limit` - 底部导航最多 5 项；同时使用图标和文字标签（Material Design）。
- `drawer-usage` - 抽屉/侧栏用于次级导航，不用于主要操作（Material Design）。
- `back-behavior` - 返回行为应可预测且一致；保留滚动位置/状态（Apple HIG、MD）。
- `deep-linking` - 所有关键页面均应可通过深链/URL 访问，以便分享和通知跳转（Apple HIG、MD）。
- `tab-bar-ios` - iOS 顶层导航使用底部 Tab Bar（Apple HIG）。
- `top-app-bar-android` - Android 主要结构使用带导航图标的 Top App Bar（Material Design）。
- `nav-label-icon` - 导航项须同时有图标和文字标签；仅图标导航不易被发现（MD）。
- `nav-state-active` - 在导航中通过颜色、字重或指示符突出当前位置（HIG、MD）。
- `nav-hierarchy` - 明确区分主导航（标签/底栏）和次级导航（抽屉/设置）（MD）。
- `modal-escape` - 模态框和面板必须提供清晰的关闭/退出入口；移动端支持向下滑动关闭（Apple HIG）。
- `search-accessible` - 搜索入口应易于找到（顶部栏或标签）；提供最近/建议查询（MD）。
- `breadcrumb-web` - 网页层级达到 3 层以上时使用面包屑，帮助用户定位（MD）。
- `state-preservation` - 返回时恢复先前滚动位置、筛选状态和输入内容（HIG、MD）。
- `gesture-nav-support` - 支持系统手势导航（iOS 返回滑动、Android 预测性返回），且不能冲突（HIG、MD）。
- `tab-badge` - 谨慎使用导航徽标指示未读/待处理；用户访问后清除（HIG、MD）。
- `overflow-menu` - 操作过多时使用更多/溢出菜单，不要挤在一起（MD）。
- `bottom-nav-top-level` - 底部导航仅用于顶层页面；不要在其中嵌套子导航（MD）。
- `adaptive-navigation` - 大屏（≥1024px）优先侧栏；小屏使用底部/顶部导航（Material Adaptive）。
- `back-stack-integrity` - 绝不能静默重置导航堆栈或意外跳回首页（HIG、MD）。
- `navigation-consistency` - 所有页面保持导航位置一致；不要因页面类型不同而改变。
- `avoid-mixed-patterns` - 不要在同一层级混用标签栏、侧栏和底部导航。
- `modal-vs-navigation` - 不要用模态框承载主要导航流程，否则会打断用户路径（HIG）。
- `focus-on-route-change` - 页面切换后，将焦点移至主要内容区域，方便屏幕阅读器用户（WCAG）。
- `persistent-nav` - 深层页面仍应可访问核心导航；不要在子流程中完全隐藏（HIG、MD）。
- `destructive-nav-separation` - 危险操作（删除账户、退出登录）在视觉和位置上都应与普通导航项分开（HIG、MD）。
- `empty-nav-state` - 导航目标不可用时，应说明原因，不要静默隐藏（MD）。

### 10. 图表与数据（低优先级）

- `chart-type` - 图表类型应匹配数据类型（趋势→折线，对比→柱状，占比→饼图/环形图）。
- `color-guidance` - 使用无障碍友好配色；避免只用红/绿区分，照顾色盲用户（WCAG、MD）。
- `data-table` - 提供表格替代形式；单靠图表不利于屏幕阅读器（WCAG）。
- `pattern-texture` - 用图案、纹理或形状辅助颜色，确保不依赖颜色也能区分数据（WCAG、MD）。
- `legend-visible` - 始终显示图例，并放在图表附近，不要隔着滚动区域放在下方（MD）。
- `tooltip-on-interact` - 网页悬停、移动端轻触时显示工具提示/数据标签及准确数值（HIG、MD）。
- `axis-labels` - 坐标轴标注单位和清晰刻度；移动端避免标签截断或旋转。
- `responsive-chart` - 小屏时图表应重排或简化（如改用横向柱状图、减少刻度）。
- `empty-data-state` - 无数据时显示有意义的空状态（“暂无数据”+ 指引），而非空白图表（MD）。
- `loading-chart` - 图表数据加载时显示骨架屏或微光占位；不要只显示空坐标框。
- `animation-optional` - 图表入场动画必须遵循 prefers-reduced-motion；数据应立即可读（HIG）。
- `large-dataset` - 数据点达到 1000+ 时进行聚合或抽样；提供下钻查看详情，不要一次渲染全部数据（MD）。
- `number-formatting` - 坐标轴和标签中的数字、日期、货币采用地区化格式（HIG、MD）。
- `touch-target-chart` - 交互式图表元素（点、分段）点击区域至少 ≥44pt，或在触摸时扩大（Apple HIG）。
- `no-pie-overuse` - 类别超过 5 个时避免使用饼图/环形图，改用柱状图以提升清晰度。
- `contrast-data` - 数据线/柱与背景对比度 ≥3:1；数据文字标签 ≥4.5:1（WCAG）。
- `legend-interactive` - 图例应可点击，以切换系列显示（MD）。
- `direct-labeling` - 数据集较小时直接标注数值，减少视线移动。
- `tooltip-keyboard` - 工具提示内容必须可通过键盘访问，不能只依赖悬停（WCAG）。
- `sortable-table` - 数据表须支持排序，并用 aria-sort 表明当前排序状态（WCAG）。
- `axis-readability` - 坐标轴刻度不得过于拥挤；保持可读间距，小屏自动跳过部分刻度。
- `data-density` - 控制单图信息密度以避免认知过载；必要时拆成多张图表。
- `trend-emphasis` - 强调数据趋势而非装饰；避免厚重渐变/阴影遮挡数据。
- `gridline-subtle` - 网格线使用低对比度（如 gray-200），避免与数据争抢视觉注意力。
- `focusable-elements` - 交互式图表元素（点、柱、扇区）必须支持键盘导航（WCAG）。
- `screen-reader-summary` - 提供文字摘要或 aria-label，说明图表的关键结论（WCAG）。
- `error-state-chart` - 数据加载失败时显示错误消息和重试操作，不要显示损坏/空白图表。
- `export-option` - 数据密集型产品应提供图表数据 CSV/图像导出。
- `drill-down-consistency` - 下钻交互必须保留清晰的返回路径和层级面包屑。
- `time-scale-clarity` - 时间序列图表须明确标注时间粒度（日/周/月），并允许切换。
