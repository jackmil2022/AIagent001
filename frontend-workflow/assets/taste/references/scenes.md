# 滚动场景

页面中的重要时刻：滚动一段距离后，页面不再是由分区组成的纵向列表，而转变为一个场景。镜头穿过一组图片，一张图片从窗口逐渐扩展至全屏，文字随滚动弯折，或一组照片环绕移动后落入网格。这些是访客对获奖网站印象深刻的部分，也是只由整齐分区构成的页面所缺少的体验。

场景库以近期 Awwwards 每日精选网站为研究对象（2026 年 10 月：逐帧记录 43 个网站的滚动表现，描述 261 个场景，归纳出 30 种类型），再用自有代码从头重建，并在桌面、手机视口及减少动态效果模式下逐帧测试，同时对照原始场景复核。场景库不包含任何网站专有内容。在 `library/scenes.json` 发布之前，抽取器不会提供场景；需要场景的页面应根据舞台（第 8 节）自行构建，并遵循本文全部规则。

## 目录

1. 什么是场景
2. 在页面中加入场景
3. 填充场景内容
4. 让场景适配页面
5. 手机、减少动态效果和无脚本情况
6. 检查
7. 场景规则
8. 场景库中没有合适场景时
9. 目录

## 1. 什么是场景

这是一个较高的分区：页面滚动经过时，舞台保持固定。舞台使用 `position: sticky`；分区高度为 (hold + 1) 个屏幕，因此舞台会固定 `hold` 个屏幕的滚动距离；GSAP 时间轴随滚动从 0 播放到 1。不拦截滚轮：滚动条始终准确反映位置，键盘和触控板操作方式与其他页面相同，场景也会正常结束。

以下不属于场景：淡入上移、轻微视差、粘性页脚、跑马灯。这些属于轻量动效层（`references/motion.md`）。场景会改变整个屏幕。

设计方向表会从不同系列中选出两到三个场景（见该表第 9 节），分别放在能够承载其表达内容的分区。应在步骤 6 中与对应分区一同构建场景：场景属于构图，不是最后添加的装饰。

## 2. 在页面中加入场景

将共享舞台和抽取到的场景文件复制到项目中（`assets/scenes/stage.css`、`stage.js`、`<id>.css`、`<id>.js`）。每个场景文件开头的注释会列出所需标记和选项；同时参照 `assets/scenes/demo/<id>.html` 中的完整可运行页面。

```html
<head>
  <script>document.documentElement.classList.add('js')</script>
  <link rel="stylesheet" href="scenes/stage.css">
  <link rel="stylesheet" href="scenes/<id>.css">
</head>
<body>
  …
  <section class="scene" data-scene="<id>" data-options='{"hold": 3}' aria-label="…">
    <div class="scene-stage">
      <!-- the markup from the scene file's header, filled with this page's content -->
    </div>
  </section>
  …
  <script src="https://cdn.jsdelivr.net/npm/gsap@3.15.0/dist/gsap.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/gsap@3.15.0/dist/ScrollTrigger.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/lenis@1.3.26/dist/lenis.min.js"></script>
  <script src="scenes/stage.js"></script>
  <script src="scenes/<id>.js"></script>
  <script>Stage.smooth(); Stage.init();</script>
</body>
```

- 只有场景文件明确要求时，才加载 SplitText（`gsap@3.15.0/dist/SplitText.min.js`）。
- `Stage.smooth()` 会添加带惯性的滚轮滚动（Lenis 的 lerp 为 0.12）。触屏和减少动态效果模式下会关闭。轻量页面可不启用；场景无论是否启用平滑滚动都能正常工作。
- `Stage.init()` 会启动页面中的所有 `[data-scene]`。页面有两个场景时，需加载两组场景文件。
- 版本号已锁定。不要改为 `@latest` 或未锁定的主版本。

## 3. 填充场景内容

场景的表现力取决于其中的内容。场景文件开头和设计表的“内容”行会说明所需图片和文字的数量；以下规则适用于所有场景：

- **图片风格统一。** 使用相同光线、调色和主体类型：风格混杂的图库照片会比任何时序错误更快破坏空间感。图片按优先级选自主题实际环境（`assets.mjs`）、项目自有素材或抽取的照片（`references/imagery.md`）。每张图片按最大显示尺寸准备，并设置 `width` 和 `height`。
- **文字一口气读完。** 固定显示的陈述为 4 到 12 个词；说明文字为 1 到 4 个词，使用正文字体和句首字母大写格式。屏幕上一次只显示一条陈述。
- **场景应表达主题。** 例如展示工作室作品的穿行视角、真实的货运路线、房屋中的四个房间，或产品状态的变化。填满无关图片的场景只是噱头，也会显得如此。
- **只用真实内容。** 场景需要八张主题图片但实际只有三张时，应使用 `--redraw scenes` 重做，绝不要用占位图凑数。

## 4. 让场景适配页面

- 场景文件会读取页面令牌：`--ground`、`--ink`、`--muted`、`--accent`、`--font-display`、`--font-text`（含回退值）。根据设计表在 `:root` 上设置这些令牌，场景就会采用页面的配色和字体。应让示例适配页面，而不是反过来。
- 场景中的展示文字使用抽取到的展示字体，并遵守两行标题规则；陈述文字保持陈述字号。
- 两个场景之间留一个轻量分区（文字、列表或普通图片），让场景各自发挥效果。两个场景连续出现会像一段冗长的旅程，后一个场景也会失去力量。
- 首屏场景在进度为 0 时必须可读：标题、句子和操作应在第一帧出现（动效规则 1），且只有访客开始滚动后场景才开始移动。
- 为分区添加标题。如果场景中没有可见标题，分区仍须包含标题（在分区上设置 `aria-label`，并在最终构图中放置真实标题）。

## 5. 手机、减少动态效果和无脚本情况

- **手机端。** 每个场景文件都包含手机适配方案：调整参数后保留相同场景、使用简化版本，或设置 `phone: 'rest'`，让手机显示最终静态构图。触屏滚动绝不启用平滑处理。手机端设计表应与桌面端一样仔细检查。
- **减少动态效果和无脚本情况。** 分区应作为普通内容分区显示最终构图：内容相同，但布局无需动效即可阅读。不能隐藏内容并等待脚本加载。检查器的 `reduced-hidden` 检查和 `scenes.mjs` 的减少动态效果设计表可用于核验。
- **CDN 加载失败时**也应回退到最终构图（舞台会添加 `.is-rest`）。检查器会将桌面端处于静止状态的场景判为失败（`scene-not-live`），因此脚本故障不能蒙混过关。

## 6. 检查

```bash
node <skill>/scripts/scenes.mjs <page>        # every scene at 0, 10 … 100%, desktop and phone, and reduced motion
node <skill>/scripts/inspect.mjs <page>       # the gate; with scenes on the sheet it also films the scroll
```

`scenes.mjs` 会为每个场景和视口宽度在 `.taste-skill/scenes/` 中生成一张缩略图表。逐张查看。
检查每一帧：是否有一个明确的视觉焦点；屏幕上的陈述是否可读；是否有元素突然出现、留白、被裁切或遮挡文字；表现是否足够有力？检查器生成的 `desktop-film-NN.jpg` 会以每次约三分之一屏幕的跨度展示整页滚动过程：确认场景及其间的轻量分区形成节奏，且场景之间没有空洞。

## 7. 场景规则

1. **每页两个或三个场景，**来自不同系列，场景之间留一个轻量分区。超过四个时检查器会警告（`many-scenes`）；场景占页面超过 60% 时也会警告（`scene-heavy`）。
2. **每个场景持续一到四屏：**故事的每个节拍约占一屏；没有新内容的停留段应删掉，不要填充拖长。
3. **仅使用原生滚动。** 不拦截滚轮，不锁定页面，不创建只能点击启动的场景。平滑滚动只能通过 `Stage.smooth()` 实现。
4. **停留点必须可读。** 屏幕上的陈述应完整可读；阅读期间不能有元素掠过文字；图片上的文字应有纯色遮罩或平静区域衬托。
5. **场景内部遵循场景规则**（动效规则 7）：图片可从窗口扩展到全屏，文字可横跨舞台，镜头可穿过图片。场景以外仍须遵守 `references/motion.md` 中的轻量限制。
6. **使用 transform、opacity、clip-path。** 不要使用会导致每一帧都触发布局的属性。图片应在开始移动前完成解码。
7. **场景内部同样遵守全局规则：**说明文字不使用等宽字体；不使用 01/07 式计数器（确需计数时使用普通的“3 of 7”）；不使用渐变（可用纯色遮罩）；不使用阴影或光晕、细线装饰、装饰粒子或紫色。
8. **最终静态构图也必须经过设计，**不能事后敷衍：减少动态效果、脚本失败或部分手机用户看到的都是它。

## 8. 场景库中没有合适场景时

先重新抽取（`--redraw scenes`）。如果需求确实需要场景库中没有的场景，就在同一舞台上构建，以继承其保护机制：

```js
Scenes['my-scene'] = (root, opts = {}) => Stage.scene(root, {
  hold: opts.hold ?? 2,          // screens the stage is held for
  scrub: opts.scrub ?? true,     // true when Lenis runs; 0.4-0.8 without it reads as weight
  phone: 'same',                 // or 'rest', or { hold, build } for a phone plan
  build(tl, { q, phone }) {      // positions are fractions of the scene, 0-1
    tl.fromTo(q('.picture'), { clipPath: 'inset(30% 30% 30% 30%)' }, { clipPath: 'inset(0% 0% 0% 0%)', duration: 0.6 }, 0)
      .to(q('.title'), { yPercent: -40, autoAlpha: 0, duration: 0.25 }, 0.7);
  },
});
```

先在 CSS 中编写其最终静态构图，再编写 `.scene.is-live` 下的动态布局。与其他场景一样，使用 `scenes.mjs` 检查。

## 9. 目录

（由 `library/scenes.json` 生成；抽取器会从中抽选。运行 `node <skill>/scripts/draw.mjs --list scenes` 可打印目录。）
