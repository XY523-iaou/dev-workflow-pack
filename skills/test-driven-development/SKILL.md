---
name: test-driven-development
description: "Use when implementing any feature or fixing any bug, BEFORE writing implementation code. Enforce red-green-refactor cycle, ensure 80%+ test coverage. | 实现功能/修Bug前使用，强制执行红-绿-重构循环。"
---

# 🧪 测试驱动开发 (TDD)

## 概述

**先写测试。看它失败。写最小代码通过。**

核心原则：如果你没有亲眼看到测试失败，你就不知道它测试的是否正确。

## 铁律

```
没有失败的测试，就不能写生产代码。
```

在测试之前写了代码？删掉，重来。

**没有例外：**
- 不要留着做"参考"
- 不要在写测试的时候"改编"它
- 不要看它
- 删除意味着删除

## 红-绿-重构循环

```
🔴 RED: 写一个失败的测试
    ↓
✅ 验证：测试因正确的原因失败
    ↓
🟢 GREEN: 写最少代码让测试通过
    ↓
✅ 验证：所有测试通过
    ↓
🔵 REFACTOR: 清理代码，消除重复
    ↓
✅ 验证：测试仍然通过
    ↓
重复
```

## 何时使用

**始终使用：**
- 新功能
- Bug 修复
- 重构
- 行为变更

**例外（须经人类伙伴确认）：**
- 一次性原型
- 生成的代码
- 配置文件

想"就这一次跳过 TDD"？停下，这是合理化借口。

## 测试结构 (AAA 模式)

```typescript
test('精确描述行为', () => {
  // Arrange — 准备数据和依赖
  const input = { name: 'test' }

  // Act — 执行被测操作
  const result = processInput(input)

  // Assert — 验证结果
  expect(result.isValid).toBe(true)
})
```

## 测试命名

用描述性名称解释被测行为：
- `test('当查询无匹配市场时返回空数组')`
- `test('API key 缺失时抛出错误')`
- `test('Redis 不可用时回退到子串搜索')`

## 覆盖率目标

- **最低 80%** 行覆盖率
- 新代码覆盖率不到 80% 不能声称完成
