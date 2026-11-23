# 整合说明与冲突清单

## 来源与归属

| 来源技能 | 合并位置 |
| --- | --- |
| `ui-ux-pro-max`（仓库版） | 常规 UX 规则、设计系统工具、数据和技术栈检索 |
| `ui-ux-pro-max`（禁用目录版） | 产品目标梳理、交付范围与状态清单 |
| `frontend-design` | 视觉方向、排版、主题、动效和落地实现 |
| `design-taste-frontend`（`taste-skill`） | 从产品内容提炼创意、使用真实素材、浏览器截图评审和复查 |
| `frontend-patterns` | 组件组合、状态、请求、性能、表单和可访问性 |
| `nextjs-turbopack` | Next.js 打包器与缓存诊断 |
| `e2e-testing` | Playwright 用户流程、CI、偶发失败与诊断产物 |
| `frontend-slides` | HTML 单屏演示、风格预设与 PPT/PPTX 转换 |

## 已解决的差异

| 冲突或重叠 | 本技能的取舍 |
| --- | --- |
| `frontend-design` 允许用渐变、阴影、纹理和构图表达风格。Taste 对这些效果及部分配色有统一限制。 | 采用 `frontend-design` 的表达方式，按品牌、内容、可读性与渲染成本选择手法。 |
| `ui-ux-pro-max` 的设计系统与 Taste 的蓝图可能给出不同的色板、字体和构图。 | 项目已有设计系统与品牌优先。需要新建议时，统一采用 UI/UX Pro Max 的设计系统和布局建议。 |
| 两份 `ui-ux-pro-max` 同名。禁用版本的入口指向 `design_system.py`，数据目录也与仓库版不同。 | 统一使用仓库版的 `search.py --design-system` 和匹配数据。禁用版的需求与交付清单合并到常规模式。 |
| HTML 幻灯片要求每页单屏完整呈现，页面流程允许滚动与分段叙事。部分幻灯片预设允许阴影、渐变或等宽字体。 | HTML 演示使用独立的单屏验收和预设。网页与应用采用各自的布局规则。 |
| 旧 E2E 示例在动画场景使用 `networkidle`，部分 trace 示例不适合通用浏览器上下文。旧 Next.js 指南也列了随版本变化的开关。 | E2E 用 Playwright 自动等待及业务可观察的状态，trace 优先由 runner 收集。Next.js 依据项目安装版本核实参数、缓存与打包器。 |

页面内容与视觉评审使用统一的界面设计规则，验证依据是用户目标、项目约束和浏览器截图。
