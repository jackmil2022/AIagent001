---
name: dmux-workflows
description: 使用 dmux（AI Agent 的 tmux 窗格管理器）编排多 Agent。涵盖 Claude Code、Codex、OpenCode 和其他框架的并行 Agent 工作流模式。并行运行多个 Agent 会话或协调多 Agent 开发工作流时使用。
origin: ECC
---

# dmux 工作流

使用 dmux（Agent 框架的 tmux 窗格管理器）编排并行 AI Agent 会话。

## 适用场景

- 并行运行多个 Agent 会话。
- 协调 Claude Code、Codex 和其他框架之间的工作。
- 适合分而治之并行处理的复杂任务。
- 用户说“并行运行”“拆分这项工作”“使用 dmux”或“多 Agent”。

## 什么是 dmux

dmux 是基于 tmux 的编排工具，用于管理 AI Agent 窗格：
- 按 `n` 创建新窗格并输入提示。
- 按 `m` 将窗格输出合并回主会话。
- 支持：Claude Code、Codex、OpenCode、Cline、Gemini、Qwen。

**安装：**运行 `npm install -g dmux`，或参见 [github.com/standardagents/dmux](https://github.com/standardagents/dmux)。

## 快速开始

```bash
# Start dmux session
dmux

# Create agent panes (press 'n' in dmux, then type prompt)
# Pane 1: "Implement the auth middleware in src/auth/"
# Pane 2: "Write tests for the user service"
# Pane 3: "Update API documentation"

# Each pane runs its own agent session
# Press 'm' to merge results back
```

## 工作流模式

### 模式 1：调研 + 实现

将调研和实现拆分为并行任务：

```
Pane 1 (Research): "Research best practices for rate limiting in Node.js.
  Check current libraries, compare approaches, and write findings to
  /tmp/rate-limit-research.md"

Pane 2 (Implement): "Implement rate limiting middleware for our Express API.
  Start with a basic token bucket, we'll refine after research completes."

# After Pane 1 completes, merge findings into Pane 2's context
```

### 模式 2：多文件功能

在互不依赖的文件间并行工作：

```
Pane 1: "Create the database schema and migrations for the billing feature"
Pane 2: "Build the billing API endpoints in src/api/billing/"
Pane 3: "Create the billing dashboard UI components"

# Merge all, then do integration in main pane
```

### 模式 3：测试 + 修复循环

在一个窗格运行测试，在另一个窗格修复：

```
Pane 1 (Watcher): "Run the test suite in watch mode. When tests fail,
  summarize the failures."

Pane 2 (Fixer): "Fix failing tests based on the error output from pane 1"
```

### 模式 4：跨框架协作

针对不同任务使用不同 AI 工具：

```
Pane 1 (Claude Code): "Review the security of the auth module"
Pane 2 (Codex): "Refactor the utility functions for performance"
Pane 3 (Claude Code): "Write E2E tests for the checkout flow"
```

### 模式 5：代码评审流水线

并行执行多个评审视角：

```
Pane 1: "Review src/api/ for security vulnerabilities"
Pane 2: "Review src/api/ for performance issues"
Pane 3: "Review src/api/ for test coverage gaps"

# Merge all reviews into a single report
```

## 最佳实践

1. **只并行独立任务。**不要并行拆分那些依赖彼此输出的任务。
2. **明确边界。**每个窗格负责不同的文件或关注点。
3. **有策略地合并。**先检查窗格输出再合并，避免冲突。
4. **使用 git worktrees。**容易发生文件冲突时，每个窗格使用独立 worktree。
5. **注意资源消耗。**每个窗格都会使用 API Token；总窗格数控制在 5-6 个以内。

## 集成 Git Worktree

For tasks that touch overlapping files:

```bash
# Create worktrees for isolation
git worktree add ../feature-auth feat/auth
git worktree add ../feature-billing feat/billing

# Run agents in separate worktrees
# Pane 1: cd ../feature-auth && claude
# Pane 2: cd ../feature-billing && claude

# Merge branches when done
git merge feat/auth
git merge feat/billing
```

## 配套工具

| 工具 | 功能 | 适用场景 |
|------|-------------|-------------|
| **dmux** | tmux pane management for agents | Parallel agent sessions |
| **Superset** | Terminal IDE for 10+ parallel agents | Large-scale orchestration |
| **Claude Code Task tool** | In-process subagent spawning | Programmatic parallelism within a session |
| **Codex multi-agent** | Built-in agent roles | Codex-specific parallel work |

## 故障排查

- **窗格无响应：**检查 Agent 会话是否在等待输入。按 `m` 查看输出。
- **合并冲突：**使用 git worktrees 隔离各窗格的文件变更。
- **Token 用量过高：**减少并行窗格数量。每个窗格都是完整的 Agent 会话。
- **找不到 tmux：**macOS 使用 `brew install tmux` 安装；Linux 使用 `apt install tmux`。
