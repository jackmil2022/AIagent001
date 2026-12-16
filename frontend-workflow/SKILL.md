---
name: frontend-workflow
description: >-
  前端开发与目录架构。初始化项目、搭建前端脚手架、新增目录、新建页面或业务模块、拆分组件、移动文件、重构项目和迁移前端代码时使用。
  适用于 Vue、React、Next.js 及前后端同仓项目的文件归属、接口请求和状态管理。
  配置前端页面路由、页面跳转、路由守卫、动态参数、公共布局或联调前后端接口时使用。
  设计或排查前端全局异常处理、接口报错、登录失效、重复弹窗、表单错误、网络超时、SSE 断流和组件渲染失败时使用。
  也用于独立 HTML、网页和应用界面的设计、实现、排错、改版、UI/UX 设计稿与原型、视觉排版、交互优化、组件选型、响应式布局、无障碍和渲染性能优化。
---

# 网页与应用界面规范

界面设计须符合目标设备、项目设计系统和组件库的约束。

## 先确定前端文件归属

**初始化项目、新增目录、开发新功能、拆分组件或重构项目时，必须先读 coding-skill 的[目录规范与完整目录树](../coding-skill/references/python-web-layout.md)，按同一套架构安排文件。** 纯前端项目取前端分支。框架要求的路由入口保留在指定位置，业务实现归入对应领域。独立 HTML 单文件交付保持单文件。

- 页面、专用组件、请求、类型、状态和交互逻辑放在 `frontend/src/domain/<领域>/`。例如订单页面放在 `frontend/src/domain/orders/views/`，订单请求写入 `frontend/src/domain/orders/api.ts`。
- **新增页面、配置跳转或重构路由时，先读 coding-skill 的[前端页面路由](../coding-skill/references/python-web.md#前端页面路由)。** 每个有独立页面的领域用一个 `frontend/src/domain/<领域>/routes.ts` 维护页面映射。`frontend/src/router/index.ts` 统一注册，`frontend/src/router/guards.ts` 处理登录与访问提示。框架强制使用文件路由时避免重复注册。
- 公共客户端放在 `frontend/src/api/client.ts`。跨领域组件、交互逻辑和全局状态分别归 `frontend/src/components/`、`frontend/src/composables/`、`frontend/src/stores/`。优先复用已有组件和封装。
- **处理接口失败、登录失效、运行时异常或错误提示时，先读[前端全局异常处理](../coding-skill/references/python-web-errors.md#前端全局异常处理)。** 请求层统一识别错误，`frontend/src/errors/handler.ts` 协调全局提示和页面恢复。同一失败只提示一次，主动取消保持静默。
- 移动文件时同步更新导入、路由、测试及构建引用。只调整文件归属时无需检索界面设计方案。涉及页面或交互设计时，继续执行下方检索要求。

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
| 初始化前端、决定文件位置、新增目录或重构业务模块 | [完整目录树](../coding-skill/references/python-web-layout.md#完整目录树) · [前端领域与共享代码](../coding-skill/references/python-web.md#前端领域与共享代码) |
| 配置页面路由、导航守卫、详情页参数或联调前后端接口 | [前端页面路由](../coding-skill/references/python-web.md#前端页面路由) · [前后端交互流程](../coding-skill/references/python-web.md#前后端交互流程) · [路由验收](../coding-skill/references/python-web.md#路由验收) |
| 排查请求失败、重复提示、异常上报或页面崩溃 | [错误分类与展示](../coding-skill/references/python-web-errors.md#错误分类与展示) · [异常处理与恢复](references/implementation.md#异常处理与恢复) · [异常处理验收](../coding-skill/references/python-web-errors.md#异常处理验收) |
| 从内容、设计稿或原型搭建页面，改版已有页面 | [页面结构与布局](references/html-pages.md) |
| 选择视觉风格、安排首屏与内容区、适配不同屏幕 | [视觉风格](references/html-pages.md#页面视觉风格) · [响应式布局](references/html-pages.md#响应式布局) |
| 选择组件、应用设计系统、设计交互与无障碍行为 | [界面设计与设计系统](references/interface-design.md) |
| 查询库、框架、CLI 或 Web API 的版本与用法 | [专用 MCP 与文档查询](references/implementation.md#专用-mcp-与文档查询) |
| 处理组件状态、表单、焦点、动效或渲染边界 | [组件、状态与交互](references/implementation.md#组件状态与交互) |
| 配置框架，优化渲染或构建性能 | [性能](references/implementation.md#性能) · [Next.js 与 Turbopack](references/implementation.md#nextjs-与-turbopack) |
