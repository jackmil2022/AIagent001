# 防守深度验证

## 概览

通过一个地方添加验证，可以解决一个错误的错误，但这个单个检查可以通过不同的代码路径，重构或模仿来绕过

**核心原则，** 验证在 EVERY 层数据通过，结构性使错误是不可能的

## 为什么有多层

单次验证，"我们修复了错误" 多层，" 我们使错误是不可能的"

不同层捕捉不同的病例
- 输入验证捕获大多数错误
- 商业逻辑抓住边缘案例
- 保护环境防止特定环境危险
- 其他层失败时，调试记录有助于

## 四层

### 层1:进入点验证
**目的，** 拒绝在 API 边界显然无效输入

```typescript
function createProject(name: string, workingDirectory: string) {
  if (!workingDirectory || workingDirectory.trim() === '') {
    throw new Error('workingDirectory cannot be empty');
  }
  if (!existsSync(workingDirectory)) {
    throw new Error(`workingDirectory does not exist: ${workingDirectory}`);
  }
  if (!statSync(workingDirectory).isDirectory()) {
    throw new Error(`workingDirectory is not a directory: ${workingDirectory}`);
  }
  // 继续
}
```

### 层2:商业逻辑验证
**目的，** 确保数据是合理的

```typescript
function initializeWorkspace(projectDir: string, sessionId: string) {
  if (!projectDir) {
    throw new Error('projectDir required for workspace initialization');
  }
  // 继续
}
```

### 层3:环境保护
**目的，** 在特定环境中防止危险操作

```typescript
async function gitInit(directory: string) {
  // 在测试中，拒绝 Git init 在temp目录之外
  if (process.env.NODE_ENV === 'test') {
    const normalized = normalize(resolve(directory));
    const tmpDir = normalize(resolve(tmpdir()));

    if (!normalized.startsWith(tmpDir)) {
      throw new Error(
        `Refusing git init outside temp dir during tests: ${directory}`
      );
    }
  }
  // 继续
}
```

### 层4:调试仪器
**目的，** 捕捉法学背景

```typescript
async function gitInit(directory: string) {
  const stack = new Error().stack;
  logger.debug('About to git init', {
    directory,
    cwd: process.cwd(),
    stack,
  });
  // 继续
}
```

## 应用模式

当你发现一个虫子时

1. **追踪数据流** 坏价值源自哪里?
2. **绘制所有检查站的地图** - 列出每一个点数据通过
3. **添加每个层的验证** - 进入，业务，环境，调试
4. **测试每个层** - 试着绕过层1,检查层2抓住它

## 会议的例子

源代码中的空置 `projectDir` 导致 `git init`

**数据流量，**
1. 测试设置 →空串
2. `Project.create(name, '')`
3. `WorkspaceManager.createWorkspace('')`
4. `git init` 运行 `process.cwd()`

**增加了四层，**
- 层1:`Project.create()`不验证 empty/exists/writable
- 层2: `WorkspaceManager`验证了 projectDir 不空
- 层3: `WorktreeManager` 在测试中拒绝了 git init 在tmpdir之外
- 层4: 在 git init 之前，堆积记录

**结果，** 所有1847次测试都通过了，无法复制的错误

## 关键的洞察力

在测试过程中，每个层都发现了其他层错过了
- 通过输入验证的不同代码路径
- 假冒绕过商业逻辑检查
- 需要保护环境的不同平台的边缘案例
- 检测记录发现的结构性滥用

**不要停在一个验证点，** 增加每个层的检查
