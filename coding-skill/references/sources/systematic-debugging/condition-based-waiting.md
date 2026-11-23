# 基于条件的等待

## 概览

 的测试通常会随意推测时间，从而创造出竞态条件，测试通过快速机器，但在负载下或在 CI中失败

**核心原则，** 等待你真正关心的情况，而不是猜测需要多长时间

## 何时使用

```dot
digraph when_to_use {
    "Test uses setTimeout/sleep?" [shape=diamond];
    "Testing timing behavior?" [shape=diamond];
    "Document WHY timeout needed" [shape=box];
    "Use condition-based waiting" [shape=box];

    "Test uses setTimeout/sleep?" -> "Testing timing behavior?" [label="yes"];
    "Testing timing behavior?" -> "Document WHY timeout needed" [label="yes"];
    "Testing timing behavior?" -> "Use condition-based waiting" [label="no"];
}
```

**使用，**
- 测试有任意延迟 (`setTimeout`, `sleep`,`time.sleep()`)
- 测试不稳定 (有时通过，在负载下失败)
- 测试时间限在并行运行时
- 等待异步操作完成

**当，**
- 测试实际时刻行为 (弹出，气间隔)
- 随时记录 WHY 如果使用任意的时间

## 核心模式

```typescript
//   BEFORE: 猜测时间
await new Promise(r => setTimeout(r, 50));
const result = getResult();
expect(result).toBeDefined();

// ✅ AFTER: 等待待情况
await waitFor(() => getResult() !== undefined);
const result = getResult();
expect(result).toBeDefined();
```

## 快速的模式

| 情景 | 模式 |
|----------|---------|
| 等待事件 | `waitFor(() => events.find(e => e.type === 'DONE'))` |
| 等待州 | `waitFor(() => machine.state === 'ready')` |
| 等待数量 | `waitFor(() => items.length >= 5)` |
| 等待文件 | `waitFor(() => fs.existsSync(path))` |
| 复杂的情况 | `waitFor(() => obj.ready && obj.value > 10)` |

## 实施

统计选项
```typescript
async function waitFor<T>(
  condition: () => T | undefined | null | false,
  description: string,
  timeoutMs = 5000
): Promise<T> {
  const startTime = Date.now();

  while (true) {
    const result = condition();
    if (result) return result;

    if (Date.now() - startTime > timeoutMs) {
      throw new Error(`Timeout waiting for ${description} after ${timeoutMs}ms`);
    }

    await new Promise(r => setTimeout(r, 10)); // 每10秒就会进行调查
  }
}
```

看到 `condition-based-waiting-example.ts` 在本目录中，可使用特定领域的辅助工具进行全面实施 (`waitForEvent`, `waitForEventCount`, `waitForEventMatch`) 从实际调试会议

## 常见的错误

**  投票太快，** `setTimeout(check, 1)` - 废物 CPU
**✅ 修复，** 每10秒就会进行调查

**  没有时间，** 如果条件从来没有达到，永远循环
**✅ 修复，** 总是包含时间限度，并且有明显的错误

**  陈旧数据，** 在循环之前缓存状态
**✅ 修复，** 调用内环获取新数据

## 当任意的时间限期 IS 正确

```typescript
// 工具每100ms一次点击 - 需要2点点击来验证部分输出
await waitForEvent(manager, 'TOOL_STARTED'); // 首先，等待条件
await new Promise(r => setTimeout(r, 200));   // 然后，等待定时的行为
// 200ms = 100ms间隔的2次   - 记录和证明
```

**要求，**
1. 首先等待触发状态
2. 根据已知时间 (不猜测)
3. 评论解释 WHY

## 现实世界影响

根据"数据"的数据
- 固定15个  片测试在3个文件中
- 合格率，60% →100%
- 执行时间，快 40%
- 赛事不再有条件
