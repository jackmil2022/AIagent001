---
name: frontend-workflow
description: >-
  设计、实现、排查或修复网页和应用内页面。适用于独立 HTML 页面、页面新建与改版、UI/UX 设计稿与原型、视觉风格与排版、交互优化、组件选型、响应式布局、无障碍、React 与 Next.js 渲染和性能优化。
---

# 网页与应用界面规范

界面设计须符合目标设备、项目设计系统和组件库的约束。

## 何时必须检索设计方案

| 任务 | 确定方案和写代码前 |
| --- | --- |
| 新建页面、改版、美化、重新排版或优化整页交互 | 必须按[组件选型](references/interface-design.md#组件选型)调用组件库专用 MCP，先查布局和功能区块，再查主要交互示例。 |
| 优化局部交互 | 必须用专用 MCP 检索对应的组件组合示例。 |
| 仅修复局部样式，或按用户明确要求调整细节 | 无需重新设计布局或交互时，可直接复用本地实现。 |

shadcn/ui 项目使用 `mcp__shadcn`，Ant Design 项目使用 `mcp__antd`。**即使本地组件齐全、无需安装依赖，设计任务仍须检索。** 同一任务可复用仍适用的检索结果。Context7 仅补查专用 MCP 未覆盖的问题。

## 按任务查阅规范

| 任务 | 相关规范 |
| --- | --- |
| 从内容、设计稿或原型搭建页面，改版已有页面 | [页面结构与布局](references/html-pages.md) |
| 选择视觉风格、安排首屏与内容区、适配不同屏幕 | [视觉风格](references/html-pages.md#页面视觉风格) · [响应式布局](references/html-pages.md#响应式布局) |
| 选择组件、应用设计系统、设计交互与无障碍行为 | [界面设计与设计系统](references/interface-design.md) |
| 查询库、框架、CLI 或 Web API 的版本与用法 | [专用 MCP 与文档查询](references/implementation.md#专用-mcp-与文档查询) |
| 处理组件状态、表单、焦点、动效或渲染边界 | [组件、状态与交互](references/implementation.md#组件状态与交互) |
| 配置框架，优化渲染或构建性能 | [性能](references/implementation.md#性能) · [Next.js 与 Turbopack](references/implementation.md#nextjs-与-turbopack) |

## 组件与文件归属

- **组件复用**　优先使用项目已有组件和封装，只为缺失的能力补充控件。
- **目录约定**　新增或移动文件时，遵循用户指定的布局、仓库约定和同类文件的组织方式。
- **默认目录**　新建 Python Web 前后端分离同仓项目且无布局约定时，按[默认目录](../coding-skill/references/python-web.md#前后端分离项目的默认目录)使用 `frontend/` 和 `backend/`。
