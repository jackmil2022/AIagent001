# 排版

排版占据访客所见内容的大部分，也最能决定页面看起来是经过设计还是拼凑而成。
设计方向表会给出一套字体系统（字型、字重、设置）；本文说明如何使用它。

## 目录

1. 研究测量了什么
2. 字号阶梯：数量少，差异大
3. 设置展示文字
4. 设置正文
5. 正确加载字体
6. 使用一套还是两套字体
7. 精排文字与普通输入文字的区别
8. 检查器无法发现的问题

## 1. 研究测量了什么

在研究的 247 个网站中，有 202 个具备可测量数据（Chrome，1440×900 和 390×844）：

| | 中位数 | 中间 50% | 备注 |
| --- | --- | --- | --- |
| 项目 | 中位数 | 中间 50% | 备注 |
| 主视觉标题字号 | 72px (5.0vw) | 43–109px | 高分网站中位数：6.0vw |
| 页面最大字号 | 6.4vw | 最高 10.4vw | 高分网站为 8.4vw，低分网站为 5.0vw |
| 手机端主视觉标题 | 40px | 32–59px | |
| 主视觉字距 | -0.01em | -0.03 至 0 | 字号越大，字距越紧 |
| 主视觉行高 | 1.0 | 0.95–1.1 | |
| 正文字号 | 16px | 14–18px | |
| 标题字号 ÷ 正文字号 | 4.3 | | 高分网站为 4.7 |
| 实际使用的字体数 | 2 | 31% 用一套，45% 用两套，22% 用三套 | |
| 主视觉字重 | 常规 48%、中等 18%、粗体或更粗 22% | | 大字号不一定要用粗体 |
| 主视觉使用全大写 | 24% | | |
| 主视觉居中 | 39% | | 低分网站中为 52% |

这组数据说明两点。第一，字号对比是主要手段，优秀网站会更充分地拉开字号差异。
第二，字重并非关键：一半主视觉使用常规字重。字号和间距足以建立文字的力量感，粗体只是多种选择之一。

## 2. 字号阶梯：数量少，差异大

评审组指出，114 个表现最佳的网站中约有 30 个只用两到三种字号，彼此之间没有过渡；没有一个使用五到六级的渐进式字号阶梯。因此，页面主要由一种展示字号、一种正文字号和一种小字号构成；确有需要时再加入引导文字字号和标题字号。最多五级。常见错误是设置九种彼此接近的字号（16、18、20、24、28、32……），导致层级含混。应选择差异明显的字号：

```css
:root {
  --step-small: clamp(0.8125rem, 0.79rem + 0.1vw, 0.875rem);   /* 13–14px  captions, legal */
  --step-body:  clamp(1.0625rem, 1rem + 0.25vw, 1.1875rem);    /* 17–19px  paragraphs */
  --step-lead:  clamp(1.25rem, 1.1rem + 0.7vw, 1.625rem);      /* 20–26px  supporting line, large body */
  --step-head:  clamp(2rem, 1.3rem + 3.2vw, 4rem);             /* 32–64px  section headings */
  --step-display: clamp(3rem, 1rem + 9vw, 9rem);               /* set by the hero blueprint */
}
```

- `--step-display` 由设计方向决定。纪念碑式字标可用 16–24vw；克制的工具型页面标题可为 28px。采用主视觉蓝图给出的字号，并用 `clamp()` 使字号随视口变化，同时限制其在手机和超宽屏上的范围。
- 保持字号间距：桌面端展示字号至少是正文字号的四倍。除非设计确实需要第六级字号，否则不要在 `--step-lead` 和 `--step-head` 之间再设字号。
- 不要为每张卡片和标签都另设一种“副标题”字号。如果两种字号看起来几乎相同，就统一使用一种。

## 3. 设置展示文字

大字号会显露出正文尺寸下不明显的间距问题。所有超过 40px 的文字都应应用以下设置：

```css
.display {
  font-size: var(--step-display);
  line-height: 0.95;              /* 0.85–1.05; tighter for capitals and condensed faces */
  letter-spacing: -0.035em;       /* -0.02 to -0.05em; use the value on the direction sheet */
  font-kerning: normal;
  text-wrap: balance;
  max-width: 14ch;                /* choose the measure so lines break where you want */
  margin: 0;
}
```

- **字距随字号变化。** 字号越大，字距通常越紧；适用于 120px 的值可能会让 32px 的文字挤在一起。按每级字号分别设置字距，不要所有标题共用一个值。
- **行高低于 1.0 时必须检查。** 留意某行下伸笔画与下一行上伸笔画或重音符号是否碰撞。两行标题最容易通过目测发现问题。
- **全大写文字**即使字号很大，也适合略微加宽字距（0 至 +0.03em），行高约为 0.9。
- **视觉对齐。** 左侧为圆形或斜边的大字母（O、C、A、T、W）看起来会缩进。将标题向左拉约 0.04–0.06em（`margin-left: -0.05em`），使其与下方文字在视觉上对齐。
- **横跨视口的文字。** 对于必须横跨屏幕的一行文字，用 `vw` 设置字号，并在 390 和 1440 宽度下检查；设置 `white-space: nowrap`，让容器裁切而非换行。根据字符数计算字号：`font-size ≈ container width ÷ (characters × k)`，其中 k 取自 `copy.md` §2。
- 展示文字不得添加文字阴影、描边或渐变填充。

## 4. 设置正文

```css
body { font-size: var(--step-body); line-height: 1.5; font-kerning: normal; text-rendering: optimizeLegibility; }
p { max-width: 62ch; text-wrap: pretty; margin: 0; }
p + p { margin-top: 0.9em; }
.lead { font-size: var(--step-lead); line-height: 1.35; max-width: 40ch; }
small, .caption { font-size: var(--step-small); line-height: 1.45; }
```

- 行宽：45–75 个字符。再宽，视线就难以追踪下一行；检查器会在约 88 个字符以上发出警告。
- 行高：正文使用 1.45–1.6；较大的引导字号可更紧（1.3–1.4）；长篇阅读则应放宽。
- 次要文字使用相同字体，但采用较柔和的文字色（`--muted`）；不要改用更细字重，也不要小于 13px。
- 超过三行的段落不要居中，也不要两端对齐。
- 深色背景上的浅色文字看起来更粗：降低一个字重等级，或增加 0.01em 字距，并略微提高行高。

## 5. 正确加载字体

设计表会提供 `<link>` 标签。必须原样使用，不要擅自换成偏好的字体。

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="…from the direction sheet…" rel="stylesheet">
```

```css
:root {
  --font-display: "Family From Sheet", "Helvetica Neue", Arial, sans-serif;
  --font-text: "Family From Sheet", Georgia, serif;
}
```

- 只请求实际使用的字重（通常总共两到三种）。
- 始终提供字体大类相同的回退字体栈（无衬线对应无衬线，衬线对应衬线）。
- 使用框架时，应使用其字体加载器，并指定相同的字体系列和字重（`next/font/google`，或设置了 `font-display: swap` 的自托管 `@font-face`）。设计表中的 Fontshare 字体通过 `api.fontshare.com` 样式表加载。
- 构建后，`inspect.mjs` 会报告实际渲染的字体系列。如果它警告某字体未加载，截图中显示的就是回退字体，此时基于截图得出的判断都不可靠。先修复链接。

## 6. 使用一套还是两套字体

约三分之一的受研究网站全站只使用一套字体，这是最稳妥的保持视觉统一的方法。设计系统提供两套字体时：

- 明确各自用途，不要互换：一套用于标题，另一套用于其他所有内容。
- 不要为标签、数字或引文再引入第三套字体。
- 同一个标题中不要混用两套字体。
- 斜体用于作品标题和段落中的实际强调，不要只作装饰。

## 7. 精排文字与普通输入文字的区别

- 使用弯引号和弯撇号、规范的破折号和省略号（见 `copy.md` §7）。
- 价格、表格和纵向排列的日期使用 `font-variant-numeric: tabular-nums`；衬线正文字体适合使用 `oldstyle-nums`。
- 链接使用 `text-underline-offset: 0.18em; text-decoration-thickness: 0.07em`，让下划线避开下伸笔画。
- 标题设置 `hyphens: none`。`overflow-wrap: anywhere` 仅用于较长的网址或电子邮件地址。
- 标题属于其后的正文：标题上方的间距至少是下方间距的两倍。
- 设置 `::selection { background: var(--accent); color: var(--accent-ink); }`，并使用清晰可见的强调色 `:focus-visible` 轮廓，让浏览器自身状态也融入设计。
- 鼠标悬停时不要改变字重，否则文本行会重新排版。

## 8. 检查器无法发现的问题

- 标题虽然符合两行规则，但换行效果很差：第二行只剩一个孤词，或把短语拆开（"Stools for small / kitchens"）。应手动指定换行位置。
- 展示文字字距过紧，字母彼此碰撞；或字距过松，整体松散。
- 强势的主视觉之后，分区标题几乎与它一样大。每个屏幕只应有一个主导字号。
- 展示字体只适合大字号，却被用于正文。
- 所有文字都用粗体。每行都强调，就等于没有重点。
