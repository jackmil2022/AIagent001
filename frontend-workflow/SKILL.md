---
name: frontend-workflow
description: >-
  设计、实现、排查、修复和评审网页及应用界面。适用于新建页面、页面改版、UI/UX 设计稿与原型图、组件选用、响应式布局、无障碍、截图验收、React 与 Next.js 渲染和性能、浏览器测试及端到端回归。
---

# 网页与应用界面工作流

## 默认流程

1. **组件选用。** 新增或替换控件时，先查项目已有组件和封装，满足需求就直接复用。需要查找新组件时，按组件库规则筛选候选，检查交互语义、状态、键盘与焦点及运行环境兼容性。见 [组件选型](references/interface-design.md#组件选型)。
2. **目录结构。** 新增或移动文件前，按用户指定的目录结构和仓库约定确定归属，参考同类文件的位置。新建 Python Web 前后端分离同仓项目且无布局约定时，使用 `frontend/` 和 `backend/` 作为应用根目录。见 [Python Web 默认目录](../coding-skill/references/python-web.md#前后端分离项目的默认目录)。

## 按任务加载参考

| 任务 | 参考 |
| --- | --- |
| 需要选组件、实现新界面或交付浏览器 HTML 幻灯片 | [界面实现与交付](references/interface-design.md) |
| 复杂状态、渲染边界、性能、构建或框架配置 | [前端实现与构建](references/implementation.md) |
| 核对库、框架、CLI 或 Web API 的用法与版本 | [专用 MCP 与文档查询](references/implementation.md#专用-mcp-与文档查询) |
