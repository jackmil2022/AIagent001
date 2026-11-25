---
name: bun-runtime
description: 将 Bun 用作运行时、包管理器、打包器和测试运行器。说明如何在 Bun 与 Node 之间选择、迁移注意事项及 Vercel 支持。
origin: ECC
---

# Bun 运行时

Bun 是快速的一体化 JavaScript 运行时和工具包，集运行时、包管理器、打包器和测试运行器于一体。

## 适用场景

- **优先选 Bun**：新建 JS/TS 项目、重视安装/运行速度的脚本、在 Vercel 上使用 Bun 运行时部署，或希望使用统一工具链（运行 + 安装 + 测试 + 构建）。
- **优先选 Node**：需要最大生态兼容性、遗留工具默认依赖 Node，或某项依赖已知与 Bun 不兼容。

以下任务使用：采用 Bun、从 Node 迁移、编写或调试 Bun 脚本/测试，或在 Vercel 等平台配置 Bun。

## 工作原理

- **运行时**：可直接替代 Node 的兼容运行时（基于 JavaScriptCore，以 Zig 实现）。
- **包管理器**：`bun install` 明显快于 npm/yarn。当前 Bun 默认使用文本锁文件 `bun.lock`；旧版本使用二进制文件 `bun.lockb`。
- **打包器**：内置应用和库打包器及转译器。
- **测试运行器**：内置 `bun test`，提供类似 Jest 的 API。

**从 Node 迁移：**将 `node script.js` 替换为 `bun run script.js` 或 `bun script.js`。用 `bun install` 替代 `npm install`；大多数包都可正常工作。用 `bun run` 执行 npm 脚本；用 `bun x` 执行类似 npx 的一次性命令。Bun 支持 Node 内置模块；若有对应 Bun API，优先使用以获得更好的性能。

**Vercel：**在项目设置中将运行时设为 Bun。构建命令：`bun run build` 或 `bun build ./src/index.ts --outdir=dist`。为保证部署可复现，安装时使用 `bun install --frozen-lockfile`。

## 示例

### 运行与安装

```bash
# Install dependencies (creates/updates bun.lock or bun.lockb)
bun install

# Run a script or file
bun run dev
bun run src/index.ts
bun src/index.ts
```

### 脚本与环境变量

```bash
bun run --env-file=.env dev
FOO=bar bun run script.ts
```

### 测试

```bash
bun test
bun test --watch
```

```typescript
// test/example.test.ts
import { expect, test } from "bun:test";

test("add", () => {
  expect(1 + 2).toBe(3);
});
```

### 运行时 API

```typescript
const file = Bun.file("package.json");
const json = await file.json();

Bun.serve({
  port: 3000,
  fetch(req) {
    return new Response("Hello");
  },
});
```

## 最佳实践

- 提交锁文件（`bun.lock` 或 `bun.lockb`），确保安装可复现。
- 脚本优先使用 `bun run`。Bun 可原生运行 TypeScript 的 `.ts` 文件。
- 保持依赖更新；Bun 及其生态变化很快。
