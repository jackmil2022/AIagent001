// 完全实施基于条件的等待公用事项
// 来自，蕾丝测试基础设施改进 (2025-10-03)
// 环境，通过取代任意时间的固定15次  片测试

import type { ThreadManager } from '~/threads/thread-manager';
import type { LaceEvent, LaceEventType } from '~/threads/types';

/**
 * 等一个特定事件类型在线索中出现
 *
 * @param threadManager - 查询的线程管理器
 *  们都在  threadId - 查看事件的线程
 *  们都在  eventType - 预期事件的类型
 *  们都在  timeoutMs - 最长等待时间 (默认5000ms)
 * @回报 承诺解决第一个匹配事件
 *
 * 举个例子
 *   await waitForEvent(threadManager, agentThreadId, 'TOOL_RESULT');
 */
export function waitForEvent(
  threadManager: ThreadManager,
  threadId: string,
  eventType: LaceEventType,
  timeoutMs = 5000
): Promise<LaceEvent> {
  return new Promise((resolve, reject) => {
    const startTime = Date.now();

    const check = () => {
      const events = threadManager.getEvents(threadId);
      const event = events.find((e) => e.type === eventType);

      if (event) {
        resolve(event);
      } else if (Date.now() - startTime > timeoutMs) {
        reject(new Error(`Timeout waiting for ${eventType} event after ${timeoutMs}ms`));
      } else {
        setTimeout(check, 10); // 调查每10秒一次，以确定效率
      }
    };

    check();
  });
}

/**
 * 等待特定类型的事件数量
 *
 * @param threadManager - 查询的线程管理器
 *  们都在  threadId - 查看事件的线程
 *  们都在  eventType - 预期事件的类型
 * @param count - 需要等待的事件数量
 *  们都在  timeoutMs - 最长等待时间 (默认5000ms)
 * @回报 答应在计算完成后，将所有匹配事件解决
 *
 * 举个例子
 *   待在两个 AGENT_MESSAGE 事件 (初步反应+继续)
 *   await waitForEventCount(threadManager, agentThreadId, 'AGENT_MESSAGE', 2);
 */
export function waitForEventCount(
  threadManager: ThreadManager,
  threadId: string,
  eventType: LaceEventType,
  count: number,
  timeoutMs = 5000
): Promise<LaceEvent[]> {
  return new Promise((resolve, reject) => {
    const startTime = Date.now();

    const check = () => {
      const events = threadManager.getEvents(threadId);
      const matchingEvents = events.filter((e) => e.type === eventType);

      if (matchingEvents.length >= count) {
        resolve(matchingEvents);
      } else if (Date.now() - startTime > timeoutMs) {
        reject(
          new Error(
            `Timeout waiting for ${count} ${eventType} events after ${timeoutMs}ms (got ${matchingEvents.length})`
          )
        );
      } else {
        setTimeout(check, 10);
      }
    };

    check();
  });
}

/**
 * 等待一个与定制预言相匹配的事件
 * 需要查看事件数据，而不仅仅是输入
 *
 * @param threadManager - 查询的线程管理器
 *  们都在  threadId - 查看事件的线程
 * @param预言 - 当事件匹配时返回 true 的函数
 * @param描述 - 错误信息的可读性描述
 *  们都在  timeoutMs - 最长等待时间 (默认5000ms)
 * @回报 承诺解决第一个匹配事件
 *
 * 举个例子
 *   待我 TOOL_RESULT 具体的 ID
 *   待在 waitForEventMatch(
 *     threadManager,
 *     agentThreadId,
 *     (e) => e.type === 'TOOL_RESULT' && e.data.id === 'call_123',
 *     "TOOL_RESULT与 id=call_123"
 *   );
 */
export function waitForEventMatch(
  threadManager: ThreadManager,
  threadId: string,
  predicate: (event: LaceEvent) => boolean,
  description: string,
  timeoutMs = 5000
): Promise<LaceEvent> {
  return new Promise((resolve, reject) => {
    const startTime = Date.now();

    const check = () => {
      const events = threadManager.getEvents(threadId);
      const event = events.find(predicate);

      if (event) {
        resolve(event);
      } else if (Date.now() - startTime > timeoutMs) {
        reject(new Error(`Timeout waiting for ${description} after ${timeoutMs}ms`));
      } else {
        setTimeout(check, 10);
      }
    };

    check();
  });
}

// 从实际调试会话中的使用例
//
// BEFORE 现在，我们要做什么?
// ---------------
// const messagePromise = agent.sendMessage('Execute tools');
// 预期新的承诺(r => setTimeout(r, 300)); // 希望工具开始在300ms
// agent.abort();
// await messagePromise;
// 期待新的承诺(r => setTimeout(r, 50)); // 希望结果到达50ms
// 预期(toolResults.length).toBe(2); // 随机失败
//
// AFTER (可靠):
// ----------------
// const messagePromise = agent.sendMessage('Execute tools');
// 待在 waitForEventCount(threadManager, threadId, 'TOOL_CALL等待工具启动
// agent.abort();
// await messagePromise;
// 待在 waitForEventCount(threadManager, threadId, 'TOOL_RESULT预期结果
// 预期(toolResults.length).toBe(2); // 总是成功
//
// 结果，60% 通过率 → 100%, 40% 快速执行
