# 追踪根源

## 概览

错误的数据库是错误路径打开的.你的本能是修复错误出现的地方，但这是在治疗症状

**核心原则，** 在电话链中追溯到你找到原始触发器，然后在源头上固定

## 何时使用

```dot
digraph when_to_use {
    "Bug appears deep in stack?" [shape=diamond];
    "Can trace backwards?" [shape=diamond];
    "Fix at symptom point" [shape=box];
    "Trace to original trigger" [shape=box];
    "BETTER: Also add defense-in-depth" [shape=box];

    "Bug appears deep in stack?" -> "Can trace backwards?" [label="yes"];
    "Can trace backwards?" -> "Trace to original trigger" [label="yes"];
    "Can trace backwards?" -> "Fix at symptom point" [label="no - dead end"];
    "Trace to original trigger" -> "BETTER: Also add defense-in-depth";
}
```

**使用，**
- 执行过程中发生错误 (不是进入点)
- 堆积痕迹显示长的电话链
- 不清楚无效数据来源
- 需要找出哪个 test/code 引发问题

## 追踪过程

### 1. 观察症状
```
Error: git init failed in ~/project/packages/core
```

### 2. 找出立即的原因
**什么代码直接导致这?**
```typescript
await execFileAsync('git', ['init'], { cwd: projectDir });
```

### 3.问，这叫什么?
```typescript
WorktreeManager.createSessionWorktree(projectDir, sessionId)
  → called by Session.initializeWorkspace()
  → called by Session.create()
  → called by test at Project.create()
```

### 4. 继续追踪
**什么值被传递?**
- `projectDir = ''` 没有任何东西!
- 随着 `cwd` 的解答，空串将为 `process.cwd()`
- 这就是源代码目录!

### 5. 找到原始触发器
**什么是空弦?**
```typescript
const context = setupCoreTest(); // Returns { tempDir: '' }
Project.create('name', context.tempDir); // 在 beforeEach之前访问!
```

## 添加堆  痕迹

如果不能手动追踪

```typescript
// 在出现问题之前
async function gitInit(directory: string) {
  const stack = new Error().stack;
  console.error('DEBUG git init:', {
    directory,
    cwd: process.cwd(),
    nodeEnv: process.env.NODE_ENV,
    stack,
  });

  await execFileAsync('git', ['init'], { cwd: directory });
}
```

**关键，** 在测试中使用 `console.error()` (不记录器 - 可能不显示)

**运行和捕获，**
```bash
npm test 2>&1 | grep 'DEBUG git init'
```

**分析堆  的痕迹，**
- 查找测试文件名称
- 查找打电话的线号
- 确定模式 (相同的测试?相同的参数?)

## 发现污染的检测

如果在测试中出现什么，但你不知道哪个测试

在本目录中使用分区字体 `find-polluter.sh`:

```bash
bash ./find-polluter.sh '.git' 'src/**/*.test.ts'
```

运行测试一对一，第一位污染者就停止

## 实际例子，空的 projectDir

**症状，** 在 `packages/core/` (源代码) 中创建的 `.git`

**追踪链，**
1. `git init` 运行 `process.cwd()` ← 空的cwd参数
2. WorktreeManager 没有任何东西 projectDir
3. Session.create() 通过了空连串
4. 在 beforeEach之前访问了 `context.tempDir`
5. setupCoreTest() 返回 `{ tempDir: '' }` 起初

**根源，** 进入空值的最高级别变量初始化

**修复，** 制造 tempDir 一个在前面接触时投  的  子 beforeEach

**另外还增加了深入的防御，**
- 层1: Project.create() 验证目录
- 层2: WorkspaceManager验证不空
- 层3: NODE_ENV 警卫拒绝在tmpdir之外的 git init
- 层4: 在 git init 之前，堆积记录

## 关键原则

```dot
digraph principle {
    "Found immediate cause" [shape=ellipse];
    "Can trace one level up?" [shape=diamond];
    "Trace backwards" [shape=box];
    "Is this the source?" [shape=diamond];
    "Fix at source" [shape=box];
    "Add validation at each layer" [shape=box];
    "Bug impossible" [shape=doublecircle];
    "NEVER fix just the symptom" [shape=octagon, style=filled, fillcolor=red, fontcolor=white];

    "Found immediate cause" -> "Can trace one level up?";
    "Can trace one level up?" -> "Trace backwards" [label="yes"];
    "Can trace one level up?" -> "NEVER fix just the symptom" [label="no"];
    "Trace backwards" -> "Is this the source?";
    "Is this the source?" -> "Trace backwards" [label="no - keeps going"];
    "Is this the source?" -> "Fix at source" [label="yes"];
    "Fix at source" -> "Add validation at each layer";
    "Add validation at each layer" -> "Bug impossible";
}
```

**NEVER 修复错误的位置，** 追踪回来找出原始的  子

##  起跟踪提示

**在测试中，** 使用 `console.error()` 不是登记器 - 登记者可能被删除
**在运行前，** 危险操作之前记录，而不是失败后记录
**包含下文，** 目录，环境变量，时间 
**捕获堆  :** `new Error().stack` 显示完整的呼叫链

## 现实世界影响

根据"数据"的数据
- 通过5级的痕迹找到根源
- 固定在源头 (获取验证)
- 增加了4层防卫
- 经过1847次测试，零污染
