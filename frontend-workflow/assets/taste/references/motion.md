# 动效

添加任何动画前先阅读本文。静态页面必须已经完成并通过 `inspect.mjs`；动效是最后一道工序，不能用来挽救薄弱的布局。

## 目录

1. 动效预算
2. 优秀页面如何使用动效
3. 添加动画前的四个问题
4. 令牌
5. 滚动动效排行
6. 配方（复制后调整）
7. 标志性动效
8. 减少动态效果与性能
9. 生成式动效的特征
10. 动效规则

## 1. 动效预算

完全静止的页面看起来像模型图；检查器会统计页面加载和滚动时发生移动的元素，少于八个会判为失败。动效层由五部分组成：

- **两到三个滚动场景：**获奖网站令人印象深刻的大型滚动体验（镜头穿过一组图片、图片从窗口扩展到全屏、文字横跨固定舞台、卡片依次铺开并堆叠）。如果 `library/scenes.json` 中有符合需求的场景，设计方向表会从中抽取；`references/scenes.md` 说明如何填充内容并适配页面。场景是页面大胆表达的地方；其他动效保持克制，以衬托场景效果。

- **一个标志性瞬间：**访客一小时后仍会描述的视觉效果，例如标题从遮罩中升起、图片像快门一样打开、字标随滚动缩放。`draw.mjs` 生成的设计方向表会指定一个。把它做好；这是唯一允许强烈表现的动效。
- **按分区编排入场：**每个分区的内容按阅读顺序出现（标题、文字、图片、细节），间隔 60–90ms，结合透明度上升 16–32px，每项只播放一次。根据内容变化动效方式，不要到处套用同一个预设：列表逐行出现，图片通过遮罩打开或轻微缩放后停稳，数字只递增一次，陈述逐行升起。
- **交互反馈：**按钮在按下时响应，链接响应指针，卡片和图片响应悬停，菜单从点击位置展开。
- **一张动态图片：**使用带海报帧的静音循环视频、大幅照片缓慢漂移/缩放，或与滚动关联的主视觉图片动效。

仍然禁止：每个区块都使用相同时序的淡入上移，这是生成式页面最常见的动效特征；在脚本运行前隐藏内容且没有回退；弹跳和弹性缓动；任何会动画化布局属性的动效。动效千篇一律说明没有经过设计；精心编排并留有一个重点，才体现出设计选择。

## 2. 优秀页面如何使用动效

对 2026 年 7 月至 10 月最新的 99 个 Awwwards 每日精选网站进行了测量，在 1440 和 390 宽度下记录每个页面加载和滚动时的转场、补间动画及滚动触发器。如果作品展示网站的做法与本项目规则冲突，应遵循本项目规则。

- **技术栈。**三分之二使用平滑滚动库，五分之三使用 Three.js；56 个网站提到 GSAP。下面的轻量动效（显现、文字上升、墨色填充）不需要这些库：CSS 滚动时间轴和视图转场即可实现，但分别只有 3 个和 6 个网站使用。大型滚动场景可像获奖网站一样，通过 `assets/scenes/` 中的共享舞台使用 GSAP ScrollTrigger 构建（`references/scenes.md`）。
- **缓动曲线。**实际运行的曲线以强力 ease-out 为主：expo out（`.16,1,.3,1` 和 `.19,1,.22,1`）用于 14 个网站，cubic out 用于 13 个，quint out 用于 7 个；按转场数量统计，quint out 和 expo out 最常见。in-out 曲线用于擦除和移动效果（cubic、quart in-out 各约 15 个网站）。ease-in 只短暂用于离场，随后才缓慢入场。颜色变化使用普通 `ease`（46 个网站）。19 个样式表中出现过过冲曲线，但只有 2 个实际运行。
- **时长。**悬停颜色 200-300 ms；小型界面移动 300-450 ms；显现和文字上升 600-1,000 ms；图片打开和擦除 1,100-1,600 ms。单个网站所有实际动效的中位数为 420 ms。
- **错开时间。**字符间隔 20-40 ms，行间隔 75-120 ms，列表项间隔 50-100 ms。
- **滚动关联动效应跟随滚动条。**启用 scrub 的网站中，18 个有 14 个让动效直接跟随滚动条，不做平滑；另有 4 个以 0.1-3 秒平滑。元素顶部到达视口下方 80-95% 位置时，显现动效触发一次。
- **动效元素数量。**每页通过脚本移动元素的中位数为 130 个，但通常来自少数几种处理：单个分行标题就可能包含 20-60 个元素。检查器的最低门槛是 8（低于 16 会警告），这是最低门槛，不是目标数量。
- **等待是最常见的代价。**99 个网站中有 60 个以加载屏幕开场，其中 26 个显示计数器。浏览器报告页面加载完成 2.5 秒后，仍有一半可用页面不可读；4.5 秒后仍有三分之一不可读。预加载器并非为加载慢的页面设计（这些页面文档加载反而更快），读者对等待时长的设计评分也相同，只有可用性分数下降。本项目做法：不使用预加载器，首帧即可阅读，加载动效在 1.2 秒内结束。
- **固定场景会拉长页面。**三分之二的滚动页面包含粘性或固定内容。这些页面长度是其他页面的两倍（中位数 16.6 屏，对比 7.5 屏），但每屏文字更少（27 个词，对比 46 个）。本项目做法：最多两个固定舞台，每个步骤约占一屏，每个舞台最多三屏。
- **大多数页面缺少减少动态效果支持。**99 个网站中只有 35 个设置了 `prefers-reduced-motion` 规则，其中 16 个有三条或更多；26 个滚动 scrub 场景中只有 5 个设置了该规则。本文所有配方都会将最终完成状态作为减少动态效果时的呈现状态。

## 3. 添加动画前的四个问题

1. **用户会看到几次？**每次访问一次（主视觉加载、分区显现）：可以稍慢。每次访问多次（悬停、菜单、手风琴）：应快速且轻微。每次访问数百次（键盘操作、输入）：不要加动画。
2. **动画有何用途？**合理用途包括：展示元素来源、确认操作、避免状态变化突兀、说明产品工作方式，或作为标志性瞬间。“看起来不错”只适用于标志性瞬间。
3. **使用哪种缓动？**进入或离场：ease-out，让视线注意到时动作立即开始。屏幕上两处之间的移动：ease-in-out。悬停时的颜色和透明度：`ease`。匀速移动（跑马灯、进度）：`linear`。`ease-in` 会让界面显得迟缓，因为开始几帧几乎不动；不要使用。CSS 关键字曲线效果有限，应使用下方令牌。
4. **持续多久？**按下反馈 100–160ms；悬停 150–200ms；菜单和弹出层 150–250ms；对话框和抽屉 250–450ms；分区和主视觉显现 500–900ms。离场应比入场快（约为其 70%）。

## 4. 令牌

```css
:root {
  --ease-out: cubic-bezier(0.22, 1, 0.36, 1);        /* entrances, moving hovers, UI under 600ms */
  --ease-expo: cubic-bezier(0.16, 1, 0.3, 1);        /* new: reveals of 800ms and longer, line rises, openings */
  --ease-in-out: cubic-bezier(0.76, 0, 0.24, 1);     /* wipes, panels, things that travel while visible */
  --ease-soft: cubic-bezier(0.33, 1, 0.68, 1);       /* slow scale and drift on photographs */
  --ease-exit: cubic-bezier(0.55, 0.055, 0.675, 0.19); /* new: something leaving for good, short */
  --t-press: 140ms;
  --t-hover: 180ms;
  --t-ui: 240ms;
  --t-reveal: 800ms;
  --t-open: 1200ms;                                  /* new: picture openings and clip wipes */
  --stagger-line: 90ms;                              /* new */
  --stagger-item: 70ms;                              /* new */
}
```

研究数据对各令牌的支持：

- `--ease-out`（quint out）及其近似曲线出现在 28 个样式表中，是实际运行的转场中最常选用的曲线。保留。
- `--ease-expo` 为新增令牌。Expo out（`.16,1,.3,1` 和 `.19,1,.22,1`）出现在 28 个样式表中，并在 14 个网站上实际运行，比其他曲线系列都多；长时显现常用此曲线，例如文字上升、图片打开、卡片入场（0.9-1.6 秒）。`--t-reveal` 及更长时长都使用此曲线；它会替换遮罩标题和滚动显现配方中的 `--ease-out`。
- `--ease-in-out`（quart in-out）与对应曲线系列匹配（14 个样式表中出现，7 个实际运行）。保留用于擦除、快门、菜单和页面转场。
- `--ease-soft`（cubic out）与 cubic-out 系列匹配（21 个样式表中出现，13 个实际运行），但研究中它用于 0.3-0.8 秒的界面移动，而这些场景已有 `--ease-out`。将其用途收窄为照片的缓慢缩放和漂移。
- `--ease-exit` 为新增令牌。Ease-in 只适用于一种情况：元素即将永久离场（退出说明文字、替换幻灯片、关闭面板）；时长要短，约为对应入场时长的 60-70%。绝不能用于访客正在等待看到的内容。
- 不采用：`.4,0,.2,1`（38 个样式表使用）是框架默认值；过冲曲线（19 个）仍禁止用于界面元素。
- `--t-hover` 保持 180ms。研究中的颜色悬停动效为 200-300ms；略快会显得更精准。悬停时会移动元素（标签滚动、箭头）的动效可使用 `--t-ui`，最长 400ms。

## 5. 滚动动效排行

| 动效 | 99 个网站中的数量 | 用途 | 本项目方案 |
| --- | --- | --- | --- |
| 平滑滚动库 | 67 | 增加重量感；让 scrub 场景更容易构建 | 可选，通过 `Stage.smooth()` 启用：Lenis，lerp 0.1-0.14；触屏和减少动态效果时关闭 |
| 固定（sticky 或 pinned）舞台 | 44 | 一张图或一个对象承载多个主张；用于章节 | 使用滚动场景（`references/scenes.md`），每页两到三个，每个持续一到四屏；其他粘性舞台最多三屏 |
| 拆分文字 | 40 | 文字按阅读顺序逐行/逐词出现；悬停时滚动 | 标题和陈述拆成行；墨色填充仅拆词；字符拆分仅用于一到三个词的标题 |
| 按章节更换颜色 | 34 | 不用填充色带区分章节 | 可以；在分区边界硬切换底色，页眉文字色在 300ms 内跟随变化 |
| 滚动控制场景（镜头、对象、图像序列） | 26 | 通过运动解释产品 | 可以；从场景库选取，在共享舞台上构建，并为减少动态效果准备完成态构图 |
| 视差深度 | 24 | 拼贴中的纵深；大画框内漂移的图片 | 移动距离低于元素尺寸的 8%；图片在画框内保持 106-110% 尺寸 |
| 跑马灯 | 21 | 让静态横条更有活力 | 使用现有的“全宽跑马灯”：每页最多一个，并可暂停 |
| 遮罩文字行/词上升 | 18 | 标题像排版好的文字一样入场 | 可以：加载时使用“遮罩文字行显现”，首屏以下使用“滚动时文字行上升” |
| 滚轮控制场景且页面不滚动 | 16 | 浏览单个对象 | 不使用（见 2.6） |
| 模糊渐显 | 15 | 柔和入场 | 模糊最多 8px，持续 600ms，结束后完全清晰；绝不用于正文 |
| 图片从内嵌画框扩展到全幅 | 14 | 从文字屏切换到大图 | 可以：使用“窗口打开”，滚动距离约一屏 |
| 文字由灰填充为墨色 | 14 | 控制单条陈述的节奏 | 可以，每页仅一次，从 45% 墨色开始：“墨色填充” |
| 纸页滑过固定图层 | 11 | 在章节间营造翻页节奏 | 可以：新增动效“纸页滑过固定图片” |
| 字符扰乱/解码 | 11 | 营造“代码”风格 | 不使用（见 2.6） |
| 页眉文字色按章节变化 | 10 | 保持固定页眉可读 | 可以，跟随章节颜色切换 |
| 横向轨道由纵向滚动控制 | 8 | 浏览房间或作品集 | 优先原生拖动行；只有轨道短于三屏且支持键盘时才固定滚动：“横向画廊” |
| 幕布式页脚 | 8 | 让页面以场景结束 | 使用现有动效 |
| 数字滚动 | 6 | 让数字逐步出现 | 仅适用于核心内容由少量数字构成的页面：“数字滚动” |
| 悬停预览索引 | 5 | 按作品名称导航 | 使用升级过配方的现有动效 |

文字拆分单位方面：约 20 个网站按字符拆分，约 14 个按行拆分，约 11 个按词拆分。字符拆分适用于短标题和按钮滚动效果；用于较长陈述时，会导致滚动中出现残缺片段。

## 6. 配方

所有配方在 JavaScript 关闭时仍保持内容可见，将所有隐藏状态置于 `prefers-reduced-motion: no-preference` 条件内，并使用上述令牌。以下两点适用于多个配方：

 - **滚动时间轴需要可观测的滚动容器。** `animation-timeline: view()` 会使用最近的滚动容器，而 `overflow: hidden` 会创建滚动容器。因此，`overflow: hidden` 画框中的图片不会播放动画。画框使用 `overflow: clip`，或在分区上命名时间轴（`view-timeline-name: --hero`），并让子元素引用该名称。现有“滚动关联进度”配方也遵循此规则。
- **滚动关联动效意味着线性。**滚动本身就是缓动。研究中 18 个 scrub 网站有 14 个让动效直接跟随滚动条，CSS 滚动时间轴也是如此。

所有配方在 JavaScript 关闭或运行较慢时都保持内容可见：隐藏状态仅在 `html.js` 条件下生效；通过一行内联脚本设置该类名。

```html
<script>document.documentElement.classList.add('js')</script>
```

### 1.2 秒内完成加载动效

所有内容都在 HTML 中，并于首帧绘制；序列只添加入场效果。不等待 load 事件，导航内容也不做动画。

```html
<header class="hero">
  <h1 class="display lines">
    <span class="line"><span data-line style="--i:0">Stools for</span></span>
    <span class="line"><span data-line style="--i:1">small kitchens</span></span>
  </h1>
  <p class="lead" data-load style="--d:420ms">…</p>
  <a class="button" data-load style="--d:480ms" href="#stools">See the stools</a>
  <figure class="hero__picture" data-open><img src="stool.jpg" alt="…" fetchpriority="high"></figure>
</header>
```

```css
.hero__picture { overflow: clip; margin: 0; }
@media (prefers-reduced-motion: no-preference) {
  .js .hero [data-line] { transform: translateY(105%); animation: load-line 800ms var(--ease-expo) forwards; animation-delay: calc(100ms + var(--i) * var(--stagger-line)); }
  .js .hero [data-load] { opacity: 0; transform: translateY(12px); animation: load-rise 500ms var(--ease-out) forwards; animation-delay: var(--d); }
  .js .hero [data-open] { clip-path: inset(0 0 100% 0); animation: load-open 1000ms var(--ease-in-out) 150ms forwards; }
  .js .hero [data-open] img { transform: scale(1.08); animation: load-settle 1100ms var(--ease-expo) 100ms forwards; }
}
@keyframes load-line { to { transform: none; } }
@keyframes load-rise { to { opacity: 1; transform: none; } }
@keyframes load-open { to { clip-path: inset(0); } }
@keyframes load-settle { to { transform: none; } }
```

时间轴安排：标题文字行在 100 至 990 ms 内升起；图片在 150 至 1,150 ms 内打开；句子和按钮在 420 至 980 ms 内入场。最多四个元素，1.2 秒内全部完成。预加载展示字体（`<link rel="preload" as="font" type="font/woff2" crossorigin>`），确保文字行使用真实字体入场；为图片设置 `fetchpriority="high"`，并以图片取样色作为背景，这样图片加载较慢时显示的是匹配的底色，而非空白框。研究中，91 个页面有 22 个在首个引导帧即可阅读，另外 11 个在 1.2 秒内可读；读者认为得体的引导动画约在 1-1.2 秒内结束；三分之一页面在 4.5 秒后仍不可读。

### 遮罩文字行显现（经典作品展示标题）

每行文字从自身基线下方滑入。标题最多两行，因此应手动确定换行，并分别包裹每一行。

```html
<h1 class="lines">
  <span class="line"><span data-line style="--i:0">Stools for</span></span>
  <span class="line"><span data-line style="--i:1">small kitchens</span></span>
</h1>
```

```css
.lines .line { display: block; overflow: hidden; padding-bottom: 0.08em; margin-bottom: -0.08em; }
.lines [data-line] { display: block; }
@media (prefers-reduced-motion: no-preference) {
  .js .lines [data-line] {
    transform: translateY(105%);
    animation: line-up 900ms var(--ease-out) forwards;
    animation-delay: calc(var(--i) * 110ms + 150ms);
  }
}
@keyframes line-up { to { transform: none; } }
```

`padding-bottom` 与负 margin 配合使用，可避免 g、y、p 等下伸笔画被遮罩裁切。在窄屏手机上，手动设置的两行可能再次换行；应检查手机截图，如发生换行，则使用 `<br class="only-wide">` 模式为手机端设置更短的换行，或缩小字号。

### 滚动时显现（仅一次）

只用于值得采用的两三个分区，不要用于每个内容块。

```css
@media (prefers-reduced-motion: no-preference) {
  .js [data-reveal] { opacity: 0; transform: translateY(24px); transition: opacity 700ms var(--ease-out), transform 900ms var(--ease-out); }
  .js [data-reveal].is-in { opacity: 1; transform: none; }
}
```

```js
const io = new IntersectionObserver((entries) => {
  for (const e of entries) if (e.isIntersecting) { e.target.classList.add('is-in'); io.unobserve(e.target); }
}, { rootMargin: '0px 0px -12% 0px', threshold: 0.1 });
document.querySelectorAll('[data-reveal]').forEach((el) => io.observe(el));
```

绝不要用滚动监听器触发显现；元素重新进入视口时不要重播；即使 observer 未触发，也不要让元素保持 `opacity: 0`（`html.js` 条件处理无 JavaScript 情况；`unobserve` 防止重播）。

### 图片快门式打开

图片从一侧展开，同时在画框内轻微缩小。这是作品展示网站常见手法；仅用于主视觉或展示图片。

```css
.shutter { overflow: hidden; }
@media (prefers-reduced-motion: no-preference) {
  .js .shutter { clip-path: inset(0 0 100% 0); transition: clip-path 1100ms var(--ease-in-out); }
  .js .shutter img { transform: scale(1.12); transition: transform 1500ms var(--ease-soft); }
  .js .shutter.is-in { clip-path: inset(0); }
  .js .shutter.is-in img { transform: none; }
}
```

### 按下与悬停

```css
.button { transition: transform var(--t-press) var(--ease-out), background-color var(--t-hover) ease, color var(--t-hover) ease; }
.button:active { transform: scale(0.97); }
.link { text-decoration: underline; text-decoration-color: transparent; text-underline-offset: 0.2em; text-decoration-thickness: 0.07em; transition: text-decoration-color var(--t-hover) ease; }
@media (hover: hover) and (pointer: fine) {
  .button:hover { background-color: var(--accent-strong); }
  .link:hover { text-decoration-color: currentColor; }
}
```

悬停样式应放在 `(hover: hover)` 媒体查询中，因为触屏设备可能在轻触时触发悬停并让状态卡住。
悬停应提升对比度，不能降低。不要在悬停时改变字重（这会引起文字重新排版）。
不要让每张卡片悬停时都上浮或缩放；一种统一、轻微的反馈就够了。

### 无 JavaScript 的滚动关联进度

适用于主视觉离场时缩放字标、图片轻微漂移或进度条。使用 `@supports` 包裹，让不支持滚动时间轴的浏览器显示静态状态。

```css
@supports (animation-timeline: view()) {
  @media (prefers-reduced-motion: no-preference) {
    .drift { animation: drift linear both; animation-timeline: view(); animation-range: entry 0% exit 100%; }
    @keyframes drift { from { transform: translateY(-4%); } to { transform: translateY(4%); } }
  }
}
```

移动距离保持很小（低于元素尺寸的 8%）。过大的视差会降低文字可读性，而且显得过时。

### 固定叙事

分区标题保持不动，同时其他内容从旁经过。使用 `position: sticky`；不要劫持滚动行为。

```css
.story { display: grid; grid-template-columns: 5fr 7fr; gap: var(--gutter); align-items: start; }
.story__title { position: sticky; top: 18vh; }
@media (max-width: 800px) { .story { grid-template-columns: 1fr; } .story__title { position: static; } }
```

### 与行对齐的索引预览

按行列出名称；指针悬停或键盘 Tab 聚焦某一行时，在该行同一高度打开预览框。预览框跟随该行，不跟随指针。

```html
<section class="index">
  <ul class="index__list">
    <li><a class="index__row" href="/work/harbour-house" data-preview="/img/harbour-house.jpg">
      <span class="index__name">Harbour House</span><span class="index__year">2025</span>
      <img class="index__thumb" src="/img/harbour-house-small.jpg" alt="" loading="lazy" width="640" height="400">
    </a></li>
    <!-- … -->
  </ul>
  <div class="index__frame" aria-hidden="true"><img alt=""></div>
</section>
```

```css
.index { position: relative; }
.index__list { list-style: none; margin: 0; padding: 0; }
.index__row { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: baseline; gap: 0 var(--gutter); padding-block: 0.3em; font-size: var(--step-head); color: inherit; text-decoration: none; transition: opacity var(--t-hover) ease; }
.index__thumb { order: -1; flex-basis: 100%; width: 100%; height: auto; margin-bottom: 0.4rem; }
.index__frame { display: none; }
@media (hover: hover) and (pointer: fine) {
  .index__list { max-width: 62%; }
  .index__thumb { display: none; }
  .index__list:has(.index__row:hover, .index__row:focus-visible) .index__row:not(:hover, :focus-visible) { opacity: 0.4; }
  .index__frame { display: block; position: absolute; top: 0; right: var(--margin); width: 30%; aspect-ratio: 4 / 3; z-index: 1; pointer-events: none; clip-path: inset(100% 0 0 0); transition: clip-path 320ms var(--ease-out), transform 360ms var(--ease-out); }
  .index__frame.is-open { clip-path: inset(0); }
  .index__frame img { width: 100%; height: 100%; object-fit: cover; }
}
@media (prefers-reduced-motion: reduce) { .index__frame { transition: none; } }
```

```js
(() => {
  const root = document.querySelector('.index');
  if (!root) return;
  const frame = root.querySelector('.index__frame');
  const picture = frame.querySelector('img');
  const fine = matchMedia('(hover: hover) and (pointer: fine)');
  let warmed = false;
  const show = (row) => {
    if (!fine.matches) return;
    if (!warmed) { warmed = true; root.querySelectorAll('[data-preview]').forEach((a) => { new Image().src = a.dataset.preview; }); }
    picture.src = row.dataset.preview;
    const y = row.offsetTop + row.offsetHeight / 2 - frame.offsetHeight / 2;
    const max = root.offsetHeight - frame.offsetHeight;
    const opening = !frame.classList.contains('is-open');
    if (opening) frame.style.transitionProperty = 'clip-path';   // open in place, do not slide in from the top
    frame.style.transform = `translateY(${Math.min(max, Math.max(0, y))}px)`;
    if (opening) { frame.getBoundingClientRect(); frame.style.transitionProperty = ''; }
    frame.classList.add('is-open');
  };
  const hide = () => frame.classList.remove('is-open');
  root.querySelectorAll('.index__row').forEach((row) => {
    row.addEventListener('pointerenter', () => show(row));
    row.addEventListener('focus', () => show(row));
  });
  root.addEventListener('pointerleave', hide);
  root.addEventListener('focusout', (e) => { if (!root.contains(e.relatedTarget)) hide(); });
})();
```

触屏上，每行在名称上方显示自己的图片。研究中有 5 个网站用这种方式浏览作品；预览框从约 470x270 到铺在列表后的大画幅不等，其他行会变暗至约 0.3（本项目设为 0.4，这是变暗文字的最低值）。研究中其他网站使用的图片拖影和跟随光标预览，则属于噱头式做法。

### 滚动时文字行上升

适用于无法控制换行位置的分区标题或陈述。字体加载后再拆分，显现一次，然后还原为纯文本，使其正常重新换行。仅限纯文本（内部不能包含链接或强调样式）。

```html
<h2 class="head" data-lines>Turned by hand in one small workshop</h2>
```

```css
[data-lines] .line { display: block; overflow: clip; padding-bottom: 0.12em; margin-bottom: -0.12em; }
[data-lines] .line > span { display: block; }
@media (prefers-reduced-motion: no-preference) {
  .is-split .line > span { transform: translateY(110%); }
  .is-split.is-in .line > span { transform: none; transition: transform 900ms var(--ease-expo) calc(var(--i) * var(--stagger-line)); }
}
```

```js
(() => {
  const els = [...document.querySelectorAll('[data-lines]')];
  if (!els.length || !('IntersectionObserver' in window) || matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  const restore = (el) => { el.textContent = el.dataset.text; el.classList.remove('is-split', 'is-in'); };
  const split = (el) => {
    const text = el.textContent.trim().replace(/\s+/g, ' ');
    el.dataset.text = text;
    el.textContent = '';
    const words = text.split(' ').map((word) => {
      const s = document.createElement('span');
      s.style.display = 'inline-block';
      s.textContent = word;
      el.append(s, ' ');
      return s;
    });
    const lines = [];                                   // Group words by rendered line.
    for (const w of words) {
      const last = lines.at(-1);
      if (last && Math.abs(last.top - w.offsetTop) < 4) last.words.push(w.textContent);
      else lines.push({ top: w.offsetTop, words: [w.textContent] });
    }
    el.textContent = '';
    lines.forEach((line, i) => {
      const mask = document.createElement('span');
      const inner = document.createElement('span');
      mask.className = 'line';
      inner.style.setProperty('--i', i);
      inner.textContent = line.words.join(' ');
      mask.append(inner);
      el.append(mask, ' ');
    });
    el.classList.add('is-split');
  };
  const io = new IntersectionObserver((entries) => {
    for (const e of entries) {
      if (!e.isIntersecting) continue;
      io.unobserve(e.target);
      e.target.classList.add('is-in');
      e.target.querySelector('.line:last-of-type > span')
        .addEventListener('transitionend', () => restore(e.target), { once: true });
    }
  }, { rootMargin: '0px 0px -12% 0px' });
  document.fonts.ready.then(() => els.forEach((el) => { split(el); io.observe(el); }));
  let width = innerWidth;                               // Restore text if width changes before reveal.
  addEventListener('resize', () => {
    if (innerWidth === width) return;
    width = innerWidth;
    els.filter((el) => el.matches('.is-split:not(.is-in)')).forEach((el) => { io.unobserve(el); restore(el); });
  });
})();
```

研究中，遮罩上升距离为基线以下 100-120%，持续 0.6-1.2 秒，行间间隔 75-120 ms；当区块顶部到达视口下方 80-95% 处时触发。减少动态效果模式下不运行脚本，文字保持普通文本。

### 窗口展开

用于从文字屏切换到一张大图：图片先以窗口形式出现在固定舞台中央，再在约一屏的滚动过程中展开为全幅。

```html
<section class="opening">
  <div class="opening__stage">
    <img src="workshop-wide.jpg" alt="The workshop at first light, benches cleared" width="2400" height="1500">
  </div>
</section>
```

```css
.opening__stage { height: 100svh; overflow: clip; }
.opening__stage img { display: block; width: 100%; height: 100%; object-fit: cover; }
@supports (animation-timeline: view()) {
  @media (prefers-reduced-motion: no-preference) {
    .opening { height: 200svh; view-timeline-name: --opening; --inset-y: 20%; --inset-x: 28%; }
    .opening__stage { position: sticky; top: 0; animation: opening-window linear both; animation-timeline: --opening; animation-range: contain 0% contain 75%; }
    .opening__stage img { animation: opening-settle linear both; animation-timeline: --opening; animation-range: contain 0% contain 75%; }
  }
}
@media (max-width: 700px) { .opening { --inset-y: 18%; --inset-x: 8%; } }
@keyframes opening-window { from { clip-path: inset(var(--inset-y) var(--inset-x)); } to { clip-path: inset(0); } }
@keyframes opening-settle { from { transform: scale(1.15); } to { transform: none; } }
```

分区高两屏，舞台固定一屏；滚动到四分之三时窗口完全打开，让全幅图片短暂停留，然后页面继续滚动。研究中有 14 个页面采用此效果；起始窗口占宽度的 38-60%，滚动距离 600-1,800 px，读者认为一到两屏较合适。不支持滚动时间轴或启用减少动态效果时，图片显示为全幅静态画面。

### 图片固定，说明文字滚动

为摄影图片设计的固定叙事：图片固定在一侧，简短说明从另一侧滚过；位于屏幕中央的说明高亮显示，并展示对应图片。

```html
<section class="steps">
  <figure class="steps__media">
    <div class="steps__pictures">
      <img src="seasoning.jpg" alt="Ash boards stacked to season" class="is-on">
      <img src="turning.jpg" alt="A leg being turned on the lathe">
      <img src="finish.jpg" alt="Oil rubbed into a finished seat">
    </div>
    <figcaption class="steps__count" aria-hidden="true"></figcaption>
  </figure>
  <ol class="steps__list">
    <li class="steps__item"><h3>Seasoned for a year</h3><p>…</p></li>
    <li class="steps__item"><h3>Turned by hand</h3><p>…</p></li>
    <li class="steps__item"><h3>Finished with oil</h3><p>…</p></li>
  </ol>
</section>
```

```css
.steps { display: grid; grid-template-columns: 7fr 5fr; column-gap: var(--gutter); }
.steps__media { margin: 0; align-self: start; }           /* a stretched grid item cannot stick */
.steps__pictures img { display: block; width: 100%; height: auto; }
.steps__list { list-style: none; margin: 0; padding: 0; }
.steps__item { min-height: 80svh; display: flex; flex-direction: column; justify-content: center; }
.js .steps__media { position: sticky; top: 0; height: 100svh; display: flex; flex-direction: column; justify-content: center; gap: 0.75rem; }
.js .steps__pictures { position: relative; aspect-ratio: 4 / 5; max-height: 80svh; }
.js .steps__pictures img { position: absolute; inset: 0; height: 100%; object-fit: cover; opacity: 0; transition: opacity 500ms ease; }
.js .steps__pictures img.is-on { opacity: 1; }
.js .steps__item { opacity: 0.4; transition: opacity var(--t-ui) ease; }
.js .steps__item.is-active { opacity: 1; }
@media (max-width: 800px) {
  .steps { display: block; }                               /* the section, not a grid area, contains the sticky picture */
  .js .steps__media { height: auto; z-index: 1; background: var(--bg); padding-block: 0.5rem; }
  .js .steps__pictures { aspect-ratio: 3 / 2; max-height: 42svh; }
  .steps__item { min-height: 60svh; }
}
@media (prefers-reduced-motion: reduce) { .js .steps__pictures img, .js .steps__item { transition: none; } }
```

```js
(() => {
  const root = document.querySelector('.steps');
  if (!root || !('IntersectionObserver' in window)) return;
  const items = [...root.querySelectorAll('.steps__item')];
  const pictures = [...root.querySelectorAll('.steps__pictures img')];
  const count = root.querySelector('.steps__count');
  const show = (i) => {
    items.forEach((el, k) => el.classList.toggle('is-active', k === i));
    pictures.forEach((el, k) => el.classList.toggle('is-on', k === i));
    if (count) count.textContent = `${i + 1} of ${items.length}`;
  };
  const io = new IntersectionObserver((entries) => {
    for (const e of entries) if (e.isIntersecting) show(items.indexOf(e.target));
  }, { rootMargin: '-45% 0px -45% 0px' });                 // a band across the middle of the screen
  items.forEach((el) => io.observe(el));
  show(0);
})();
```

关闭 JavaScript 时，图片和说明以普通双栏显示。研究中，非激活项的不透明度为 20-40%（10-15% 会被误认为文字缺失，因此本项目下限为 40%），交叉淡化持续 400-600 ms，每步约一屏；超过两步的固定序列应显示计数。计数使用正文字体写成普通短句，不要使用补零数字。

### 横向画廊

适用于较短的作品集（八项或更少）：舞台固定时，纵向滚动控制图片行横向移动。基础方案使用原生拖动行；只有宽屏且允许动效时才添加固定版，并且该行长度须少于三屏。

```html
<section class="gallery">
  <div class="gallery__stage">
    <h2 class="head">Eight kitchens, one stool</h2>
    <ul class="gallery__track">
      <li class="gallery__item"><a href="/kitchens/leith"><img src="leith.jpg" alt="A narrow galley kitchen in Leith" width="1200" height="1500"><span>Leith</span></a></li>
      <!-- … -->
    </ul>
  </div>
</section>
```

```css
.gallery__track { display: flex; gap: var(--gutter); list-style: none; margin: 0; padding: 0 var(--margin); overflow-x: auto; scroll-snap-type: x mandatory; scroll-padding-inline: var(--margin); }
.gallery__item { flex: 0 0 min(72vw, 28rem); scroll-snap-align: start; }
.gallery__item img { display: block; width: 100%; height: auto; aspect-ratio: 4 / 5; object-fit: cover; }
.gallery.is-pinned .gallery__stage { position: sticky; top: 0; height: 100svh; display: flex; flex-direction: column; justify-content: center; gap: 2rem; overflow: clip; }
.gallery.is-pinned .gallery__track { overflow: visible; scroll-snap-type: none; }
.gallery.is-pinned .gallery__item { flex-basis: calc(62svh * 0.8); }
```

```js
(() => {
  const root = document.querySelector('.gallery');
  if (!root) return;
  const track = root.querySelector('.gallery__track');
  const wide = matchMedia('(min-width: 900px) and (prefers-reduced-motion: no-preference)');
  let dx = 0, queued = false;
  const place = () => {
    queued = false;
    if (!root.classList.contains('is-pinned')) return;
    const p = Math.min(1, Math.max(0, -root.getBoundingClientRect().top / dx));
    track.style.transform = `translate3d(${(-p * dx).toFixed(1)}px, 0, 0)`;
  };
  const measure = () => {
    root.classList.add('is-pinned');                     // measure the row as it would be when pinned
    track.style.transform = '';
    dx = track.scrollWidth - track.clientWidth;
    const pin = wide.matches && dx > 0 && dx < innerHeight * 3;
    root.classList.toggle('is-pinned', pin);
    root.style.height = pin ? `${innerHeight + dx}px` : ''; // one pixel of scroll moves the row one pixel
    place();
  };
  track.addEventListener('focusin', (e) => {             // keyboard: bring the focused item into view
    if (!root.classList.contains('is-pinned')) return;
    const item = e.target.closest('.gallery__item');
    const x = Math.min(dx, Math.max(0, item.offsetLeft - parseFloat(getComputedStyle(track).paddingLeft)));
    scrollTo({ top: root.getBoundingClientRect().top + scrollY + x, behavior: 'instant' });
  });
  addEventListener('scroll', () => { if (!queued) { queued = true; requestAnimationFrame(place); } }, { passive: true });
  addEventListener('resize', measure);
  addEventListener('load', measure);
  wide.addEventListener('change', measure);
  measure();
})();
```

研究中有 8 个页面固定了横向轨道；这些页面长度中位数为 25 屏，读者遇到的最差案例是三个卡片占用 9 屏，单条轨道则需要滚动滚轮 10,000-23,000px。这里的移动速度为 1:1，最后一张图片到达边距时固定阶段结束。手机、窄窗口、减少动态效果模式以及较长图片行都使用带吸附的原生图片行，同时支持触控、触控板和键盘。绝不要把唯一的行动号召放在会移动的图片行内。

### 主视觉退场

首屏离开视口时，图片略微下沉并变暗，文字以稍快速度上移淡出，让主视觉渐退，而不是直接滚出屏幕。

```html
<header class="hero">
  <img class="hero__picture" src="kitchen.jpg" alt="…" width="2400" height="1600" fetchpriority="high">
  <div class="hero__copy"><h1 class="display">…</h1><p class="lead">…</p></div>
</header>
```

```css
.hero { position: relative; min-height: 100svh; overflow: clip; display: grid; align-items: end; view-timeline-name: --hero; }
.hero__picture { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
.hero::after { content: ''; position: absolute; inset: 0; background: var(--ink); opacity: 0; pointer-events: none; }
.hero__copy { position: relative; z-index: 1; padding: var(--margin); }
@supports (animation-timeline: view()) {
  @media (prefers-reduced-motion: no-preference) {
    .hero__picture { animation: hero-sink linear both; animation-timeline: --hero; animation-range: exit 0% exit 100%; }
    .hero::after { animation: hero-dim linear both; animation-timeline: --hero; animation-range: exit 0% exit 100%; }
    .hero__copy { animation: hero-lift linear both; animation-timeline: --hero; animation-range: exit 0% exit 70%; }
  }
}
@keyframes hero-sink { to { transform: translateY(8%) scale(1.06); } }
@keyframes hero-dim { to { opacity: 0.35; } }
@keyframes hero-lift { to { transform: translateY(-6%); opacity: 0; } }
```

`exit` 范围从主视觉顶部到达屏幕顶部开始，至其底部也到达屏幕顶部结束；对于首屏而言，这段范围就是向下滚动一屏。研究中，主视觉图片离开时会下沉并变暗，标题会从 140px 缩到 60px，手机端标题卡会缩小；读者认为这种动效克制，让页面看起来像“一张纸”。移动距离低于 8%；遮罩使用纯墨色，不透明度最高 35%，不要使用渐变。不支持该效果或启用减少动态效果时，显示静态页面。





### 页面间转场

使用浏览器自带的视图转场在站内页面间导航：旧页面快速淡出，新页面上升显现，访客点击的图片移动到新页面主视觉位置。不需要额外库，也不需要全屏幕布效果。

```css
/* on every page */
@view-transition { navigation: auto; }
@media (prefers-reduced-motion: reduce) { @view-transition { navigation: none; } }
::view-transition-old(root) { animation: vt-leave 200ms var(--ease-exit) both; }
::view-transition-new(root) { animation: vt-arrive 380ms var(--ease-out) 60ms both; }
::view-transition-group(*) { animation-duration: 480ms; animation-timing-function: var(--ease-in-out); }
::view-transition-image-pair(*.picture) { overflow: clip; }
::view-transition-old(*.picture), ::view-transition-new(*.picture) { height: 100%; object-fit: cover; }
@keyframes vt-leave { to { opacity: 0; } }
@keyframes vt-arrive { from { opacity: 0; transform: translateY(16px); } }
```

```html
<!-- on the index: the card picture of one project -->
<img src="/img/leith.jpg" alt="…" style="view-transition-name: kitchen-leith; view-transition-class: picture">
<!-- on that project's page: its hero picture -->
<img src="/img/leith-wide.jpg" alt="…" style="view-transition-name: kitchen-leith; view-transition-class: picture">
```

每个名称在单页中只能出现一次。不支持跨文档视图转场的浏览器会直接执行普通导航。研究中，16 个页面加载了页面转场库并播放 0.7-2.4 秒的全屏幕布效果；6 个使用视图转场。新页面应在半秒内可读。

### 墨色填充

一条陈述在屏幕中上升时逐行由浅墨填充为完整墨色。填充前就应可读；填充效果只负责控制节奏。

```html
<p class="statement head" data-fill>Nine people, one workshop, no catalogue: every stool is made for the kitchen it goes to.</p>
```

```css
[data-fill] { --fill: var(--ink); color: var(--fill); }
@supports (animation-timeline: view()) {
  @media (prefers-reduced-motion: no-preference) {
    .is-filling > span { display: inline-block; color: color-mix(in oklab, var(--fill) 45%, transparent); animation: ink-fill linear both; animation-timeline: view(); animation-range: cover 20% cover 45%; }
  }
}
@keyframes ink-fill { to { color: var(--fill); } }
```

```js
(() => {
  if (!CSS.supports('animation-timeline: view()') || matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  document.querySelectorAll('[data-fill]').forEach((el) => {
    const words = el.textContent.trim().split(/\s+/);
    el.textContent = '';
    words.forEach((word, i) => {
      const s = document.createElement('span');
      s.textContent = word;
      el.append(s, i < words.length - 1 ? ' ' : '');
    });
    el.classList.add('is-filling');
  });
})();
```

每个词都会跟踪自己的位置，因此一行文字从屏幕下方四分之三处移动到略过中线时，该行文字会一起填充。深色章节应将 `--fill` 设为对应的墨色。研究中有 14 个页面将陈述从灰色 scrub 到墨色；未读文字初始不透明度约为 25-30%，静止帧仍能看到半透明陈述，容易被误认为禁用文字。本项目规则：每页只用一条陈述，三到五行，字号至少 32px，从 45% 墨色开始（与底色对比度约 3:1，足以满足大号文字）。不支持滚动时间轴或启用减少动态效果时显示完整墨色。

### 数字滚动

适用于核心论点由少量数字构成的页面：每位数字各滚动到目标值一次，数字位依次错开。真实数值保留在文本中，供屏幕阅读器读取和搜索引擎索引。

```html
<p class="figure"><span class="display" data-roll>1987</span> the year the first stool was sold</p>
```

```css
.roll__digits { display: inline-flex; font-variant-numeric: tabular-nums; line-height: 1; }
.roll__col { display: inline-block; height: 1em; overflow: clip; }
.roll__strip { display: flex; flex-direction: column; transform: translateY(calc(var(--d) * -1em)); }
.roll__strip > span { height: 1em; }
@media (prefers-reduced-motion: no-preference) {
  .roll:not(.is-in) .roll__strip { transform: none; }
  .roll.is-in .roll__strip { transition: transform 1100ms var(--ease-expo) calc(var(--i) * var(--stagger-item)); }
}
```

```js
(() => {
  const els = [...document.querySelectorAll('[data-roll]')];
  if (!els.length) return;
  els.forEach((el) => {
    const value = el.textContent.trim();
    const said = Object.assign(document.createElement('span'), { className: 'sr-only', textContent: value });
    const shown = Object.assign(document.createElement('span'), { className: 'roll__digits' });
    shown.setAttribute('aria-hidden', 'true');
    let i = 0;
    for (const ch of value) {
      if (!/\d/.test(ch)) { shown.append(ch); continue; }
      const col = Object.assign(document.createElement('span'), { className: 'roll__col' });
      const strip = Object.assign(document.createElement('span'), { className: 'roll__strip' });
      strip.style.setProperty('--d', ch);
      strip.style.setProperty('--i', i++);
      for (let n = 0; n < 10; n++) strip.append(Object.assign(document.createElement('span'), { textContent: n }));
      col.append(strip);
      shown.append(col);
    }
    el.classList.add('roll');
    el.replaceChildren(said, shown);
  });
  if (!('IntersectionObserver' in window)) { els.forEach((el) => el.classList.add('is-in')); return; }
  const io = new IntersectionObserver((entries) => {
    for (const e of entries) if (e.isIntersecting) { e.target.classList.add('is-in'); io.unobserve(e.target); }
  }, { rootMargin: '0px 0px -15% 0px' });
  els.forEach((el) => io.observe(el));
})();
```

研究中有 6 个页面使用数字位滚动（统计数值、年份、坐标），每位以 expo-out 动画约持续 0.9-1.1 秒，并按数位错开。适用于展示字号的三到四个数字；绝不要用于正文，也不要用于加载后会变化的数值。减少动态效果时直接显示目标数字。

### 手风琴

```css
.acc__panel { display: grid; grid-template-rows: 0fr; transition: grid-template-rows 320ms var(--ease-out); }
.acc__panel > div { overflow: hidden; }
.acc[open] .acc__panel, .acc__item.is-open .acc__panel { grid-template-rows: 1fr; }
```

将 `grid-template-rows` 从 `0fr` 动画到 `1fr`，即可展开到内容实际高度，无需使用 JavaScript 测量。

### 菜单或对话框

```css
.menu { transform-origin: top right; transition: opacity var(--t-ui) var(--ease-out), transform var(--t-ui) var(--ease-out); }
.menu[hidden], .menu.is-closed { opacity: 0; transform: scale(0.97) translateY(-6px); pointer-events: none; }
```

元素应从触发位置展开（将 `transform-origin` 设在触发点）。不要从 `scale(0)` 开始；初始缩放设为 0.95–0.98。居中对话框是唯一可以从中心缩放入场的情况。

## 7. 标志性动效

设计方向表会指定一个。以下动效在受研究的作品展示网站中反复出现。

| 动效 | 效果 | 实现方式 |
| --- | --- | --- |
| 遮罩标题 | 加载时文字行从基线下方升起 | 遮罩文字行显现配方 |
| 快门图片 | 主视觉/展示图从一侧打开，并从 1.12 缩放回原尺寸 | 图片快门式打开配方 |
| 缩放字标 | 主视觉滚出时，大字标缩小或放大几个百分点 | 使用 `scale` 的滚动关联配方 |
| 固定叙事 | 标题保持固定，条目从旁滚过 | 粘性布局配方 |
| 带预览的索引 | 文字行列表；悬停行显示对应图片 | 与行对齐的索引预览 |
| 幕布页脚 | 滚动到页面底部时，最后一个分区从页面下方显现 | 在带背景和较高 `z-index` 的 main 下方放置 `position: sticky; bottom: 0` 页脚 |
| 慢速交叉淡化 | 主视觉图片轮播 3–4 张照片，每张 5–6s | 堆叠图片并使用 opacity 关键帧；标签页隐藏时暂停 |
| 全宽跑马灯 | 一行超大文字缓慢横向移动 | 复制文字内容，以 `translateX(-50%)` 线性循环；悬停及减少动态效果时暂停 |
| 拖动行 | 可横向滚动的大图行，并带滚动吸附 | 使用 `overflow-x: auto; scroll-snap-type: x mandatory`，无需额外库 |
| 按章节换色 | 每章使用独立的全幅色块，在分区边界切换底色；固定页眉采用当前章节文字色 | 使用 CSS 设置分区背景；`base.js` 根据 `data-ink` 设置 `--header-ink`。不要通过 observer 重染整页 |
| 窗口展开 | 文字屏过渡到大图：固定舞台中央的窗口在约一屏滚动中展开为全幅 | 窗口展开配方 |
| 墨色填充陈述 | 一条陈述在屏幕中上升时从 45% 填充到完整墨色 | 墨色填充配方 |
| 固定图片上的纸页 | 全幅照片固定一屏；下一章像不透明纸页一样滑过 | 使用 100svh 的 `position: sticky; top: 0` 图片，后接自带背景且 `z-index` 更高的分区；无需脚本 |
| 横向画廊 | 短图片行在舞台固定时随纵向滚动横移 | 横向画廊配方 |
| 推移文字行 | 一行超大文字随滚动横移，并在运动中段完整可读 | 对文字行使用 `animation-timeline: view()`，`translateX` 从 12% 到 -12%，线性动画；不支持时显示静态内容 |
| 数字滚动 | 少量关键数字各自滚动到目标值一次 | 数字滚动配方 |
| 图片衔接 | 用户在列表中点击的图片移动到下一页主视觉位置 | 页面间转场配方 |

按主题选择动效。作品集适合带预览的索引；餐厅适合慢速交叉淡化；产品适合为主视觉对象添加快门效果。如果动效无法表达主题，就是装饰，不如去掉。

仍按主题选择：产品或拥有一张出色照片的地点适合窗口展开；每章各有图片时适合纸页覆盖；少量客房、厨房或作品适合横向画廊；主张浓缩为一个词的品牌适合推移文字行；以数字为主的报告、基金或机构适合数字滚动；列表页和作品详情页都已实现的作品集适合图片衔接。

## 8. 减少动态效果与性能

- `prefers-reduced-motion: reduce` 表示减少并柔化动效，而非全部移除：保留透明度和颜色变化，移除位移、缩放、视差和自动播放。上文所有配方都写在 `no-preference` 区块内，因此减少动态效果时会显示最终状态。
- 动画使用 `transform`、`opacity` 和 `clip-path`。动画化 `width`、`height`、`top`、`left`、`margin` 或 `padding` 会导致每帧重新布局。手风琴中的 `grid-template-rows` 是允许的例外，因为动画短且不常见。
- 不要让父元素上的单个变化 CSS 变量驱动大量子元素；应在实际移动的元素上设置 transform。
- 只在元素即将动画时使用 `will-change`，并在结束后移除。
- 页面滚出视口或标签页隐藏时暂停循环动画。
- 不要劫持滚动，也不要使用自定义光标。这些做法会降低可用性；可用性占 Awwwards 评分的 30%，也是多数获奖网站的最低分项。平滑滚动只能通过 `Stage.smooth()` 启用，触屏和减少动态效果时保持关闭。

## 9. 生成式动效的特征

- 每个区块都使用相同的淡入上移动效。
- 主视觉中有十几项元素依次入场。
- 每张卡片和图片悬停时都上浮或放大。
- 界面元素使用弹跳或弹性缓动。
- 毫无意义的无限循环：脉冲圆点、漂浮图形、闪烁文字、旋转徽章。
- 显现动效从未触发，导致页面留下空白区域。完成动效后运行 `inspect.mjs`，并检查每张截图是否有内容缺失。

### 近期每日精选网站中的常见做法

以下列出研究中观察到的做法、出现频率，以及本项目的替代方式。

- **预加载器和计数器（99 个中有 60 个使用；26 个带计数器）。**一半可用页面在加载完成 2.5 秒后仍不可读，4.5 秒后仍有三分之一不可读；预加载器大多出现在已经加载完的页面中。29 个在 3 秒内加载完成的网站中，仍有 25 个在 4.5 秒时没有可读内容。计数器会卡住、持续到加载结束之后，或只播放动画而没有实际内容。本项目：不使用预加载器。若场景必须加载，HTML 中的首屏（标题、图片、操作）应立即显示，场景准备好后在其后方淡入。
- **门槛页（99 个中有 10 个）：**在显示任何内容前，要求访客进入、开启声音、确认年龄或执行手势。本项目：不设门槛。声音控件放在页面上，默认关闭。
- **劫持滚动（16 个滚轮驱动场景，其中 9 个没有终点；另有 14 个屏幕滚轮完全无效的页面）。**访客无法判断当前位置、剩余距离或如何退出，键盘和屏幕阅读器也无法正常操作。此类页面可用性评分为 6.01，低于正常滚动页面的 6.50。本项目：使用原生滚动；场景通过粘性舞台的滚动位置驱动，舞台必须有终点并显示计数。
- **平滑滚动库（99 个中有 67 个）。**它们能让 scrub 场景更有重量感，但也会让手部操作和页面响应之间出现延迟；缓动时长较长时，滚轮停止后页面还会继续滑动。
- **自定义光标（99 个中有 28 个）。**包括跟随光标的元素、图片拖影、覆盖并模糊标题的镜片，以及仅在悬停时显示的标签；28 个中只有 10 个设置了减少动态效果规则。本项目：使用系统光标，标签直接显示在页面上。
- **乱码和打字机文字（分别有 11 个和 5 个网站使用）。**标题四秒内不可读，正文在滚动中乱码，访客必须等打字完成才能操作。本项目：不使用。真实文字应完整出现。
- **过长的固定滚动段。**含固定场景的页面平均长度翻倍，但每屏文字更少；17 个页面达到 20 屏或更长，有些整屏只显示缓慢旋转。 本项目：每步约一屏，每个舞台最多三屏；每个固定屏幕都应包含一行文字。
- **内容保持零不透明度。**滚动停止前文字一直隐藏；非激活项暗至 10-15%；陈述文字长时间半透明。本项目：只在首屏以下显现一次，且元素进入视口后不超过 900ms；变暗程度不得低于 40%；填充从 45% 开始。
- **动效遮挡文字。**跑马灯和漂浮对象横跨陈述，滑动线裁掉自身文字，文字在移动中仍带模糊。本项目：访客正在阅读的文字上不应有元素经过；移动文字行必须在运动过程中的某个时刻完整可读。
- **过冲和弹跳（19 个样式表使用）。**本项目仍禁止在界面元素上使用。
- **无法关闭的无限循环。**颗粒、脉冲圆点、均衡器、旋转徽章等效果在大多数页面上持续运行，且没有减少动态效果规则。本项目：循环元素离开视口时暂停，启用减少动态效果时停止。

研究中的做法与本项目规则冲突时，采用本项目方案：固定舞台上的发丝进度条和刻度轨道改为正文字体的普通计数（“2 of 4”）；补零计数器（“01/08”）改为普通计数或直接移除；交叉淡化的渐变底色改为章节纯色，并在分区边界硬切换；等宽 HUD 标签改为正文字体的小字。

## 10. 动效规则

1. **首帧。**标题、句子和图片都必须写在 HTML 中，并在首帧绘制。加载序列无需等待 load 事件，且应在 1.2 秒内完成，动画元素最多四个。
2. **不使用预加载器、计数器、门槛页、自定义光标或滚轮拦截。**仅通过 `Stage.smooth()` 实现平滑滚动（Lenis，lerp 0.1-0.14；触屏和减少动态效果时关闭）。只增加重量感，不能让页面在手停止后继续滑动。
3. **缓动曲线。**低于 600ms 使用 `--ease-out`；800ms 或更长的显现使用 `--ease-expo`；擦除和移动使用 `--ease-in-out`；`--ease-exit` 仅用于永久离场；滚动关联动效和循环使用 `linear`；颜色变化使用普通 `ease`。禁止过冲。
4. **时长。**按下 140ms；悬停颜色 180-200ms；悬停位移 300-400ms；菜单 240ms；显现 700-900ms；图片打开 1,100-1,300ms；离场时长为对应入场的 60-70%。
5. **错开。**文字行 80-110ms；列表项 50-90ms；字符 20-40ms，且仅用于一到三个词的标题；单个序列最多四步。
6. **显现。**当元素顶部到达视口下方 85-90% 时触发一次；上升 12-32px 或使用文字行遮罩；元素进入视口后隐藏时间不超过 900ms；首屏内容无需等待滚动。
7. **页面大胆表达应集中在滚动场景。**大型动效来自场景库（`references/scenes.md`）：设计方向表每页抽取两到三个场景，均基于 `assets/scenes/stage.js` 构建，每个固定一到四屏，并提供手机端版本和完成态构图。场景内部使用场景自身的参数（图片可从窗口扩展到全屏，文字可横跨舞台，镜头可穿过图片）；访客正在阅读的文字仍须遵循规则 8 和 10。
8. **场景之外的滚动关联移动应保持克制。**使用线性动画并直接跟随滚动条；视差位移低于元素尺寸的 8%；缩放范围为 0.94 至 1.15；在 `@supports` 内使用滚动时间轴，不支持时显示静态内容。其他固定舞台使用 sticky，每步约一屏，最多三屏；每个固定屏幕均显示一行文字。
9. **每类最多一个。**一个标志性动效（抽取的场景可兼任）、一张动态图片、最多一个跑马灯。两个场景之间留出一个安静分区，让每个场景都能发挥效果。
10. **文字保持可读。**填充从 45% 墨色开始；变暗程度不低于 40%；模糊最多 8px，停稳后清除；不要让元素经过正在阅读的文字。
11. **按章节换色：**在分区边界硬切换底色；固定页眉文字色在 300ms 内跟随变化。
12. **横向动效。**优先使用原生拖动行；固定式横向画廊仅适用于长度少于三屏且支持键盘的图片行。
13. **页面间转场。**使用视图转场，时长最多 480ms；减少动态效果时关闭。
14. **减少动态效果。**所有隐藏状态都必须置于 `prefers-reduced-motion: no-preference` 内；减少动态效果页面应直接显示完成态；循环停止。三分之二的获奖页面没有这样做，这恰好说明我们更应实现，而不是忽略此要求。
