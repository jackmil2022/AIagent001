---
name: frontend-workflow
description: >-
  设计、实现、排查、修复和评审网页及应用界面。适用于新建页面、页面改版、美化、重新排版、交互优化、UI/UX 设计稿与原型图、组件选用、响应式布局、无障碍、截图验收、React 与 Next.js 渲染和性能、浏览器测试及端到端回归。
---

# 网页与应用界面工作流

先确认交付物、目标设备、项目设计系统和组件库。根据是否需要重新设计布局或交互，选择起点。

## 何时必须检索设计方案

| 任务 | 确定方案和写代码前 |
| --- | --- |
| 新建页面、改版、美化、重新排版或优化整页交互 | 必须按[组件选型](references/interface-design.md#组件选型)调用组件库专用 MCP，先查布局和功能区块，再查主要交互示例。 |
| 优化局部交互 | 必须用专用 MCP 检索对应的组件组合示例。 |
| 仅修复局部样式，或按用户明确要求调整细节 | 确认无需重新设计布局或交互后，可直接复用本地实现。 |

shadcn/ui 项目使用 `mcp__shadcn`，Ant Design 项目使用 `mcp__antd`。**即使本地组件齐全、无需安装依赖，设计任务仍须检索。** 同一任务可复用仍适用的检索结果。Context7 仅补查专用 MCP 未覆盖的问题。

## 按任务加载参考

| 要做什么 | 从哪里开始 |
| --- | --- |
| 设计页面或原型、选择组件、检查布局与无障碍 | [界面设计与设计系统](references/interface-design.md) |
| 核对库、框架、CLI 或 Web API 的版本与行为 | [专用 MCP 与文档查询](references/implementation.md#专用-mcp-与文档查询) |
| 处理组件状态、表单、焦点、动效或渲染边界 | [组件、状态与交互](references/implementation.md#组件状态与交互) |
| 调整框架配置，诊断渲染或构建耗时 | [性能](references/implementation.md#性能) · [Next.js 与 Turbopack](references/implementation.md#nextjs-与-turbopack) |
| 新建或优化浏览器演示、转换 PPT/PPTX、制作离线演示 | [HTML 幻灯片](references/html-slides.md) |
| 评审页面、核对截图或回归关键流程 | [验收与交付](references/interface-design.md#验收与交付) |

## 实施与交付

1. **复用组件**　方案确定后优先复用本地组件和封装，只为缺失的能力补充控件。
2. **确定位置**　新增或移动文件前，核对用户指定的目录、仓库约定和同类文件。
   新建 Python Web 前后端分离同仓项目且无布局约定时，按[默认目录](../coding-skill/references/python-web.md#前后端分离项目的默认目录)使用 `frontend/` 和 `backend/`。
3. **验证结果**　在目标视口检查关键操作、交互状态和异常反馈。演示按页验收。
