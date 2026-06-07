---
name: finishing-a-development-branch
description: "Use when implementation is complete, all tests pass, and you need to decide how to handle the work. Guide through merge, PR creation, or branch cleanup. | 实现完成/测试通过时使用，引导合并/PR创建/分支清理。"
---

# 📦 完成开发分支

## 概述

引导完成开发工作：验证 → 检测环境 → 呈现选项 → 执行选择 → 清理。

## 核心原则

**测试通过后再谈合并。** 别把没验证的代码推上去。

## 工作流程

### 步骤 1：验证测试

**在呈现选项之前，验证测试通过：**

```bash
npm test / cargo test / pytest / go test ./...
```

**如果测试失败：**
```
测试失败（N 个失败）。必须先修复才能继续：

[显示失败信息]

测试通过之前不能进行合并/PR。
```

停止，不要进入步骤 2。

**如果测试通过：** 继续到步骤 2。

### 步骤 2：检测环境

确定当前分支状态：

```bash
git status
git branch --show-current
git log --oneline -5
```

### 步骤 3：确定基础分支

```bash
git merge-base HEAD main 2>/dev/null || git merge-base HEAD master 2>/dev/null
```

### 步骤 4：呈现选项

向用户呈现以下选项：

```
实现已完成。你想怎么处理？

1. 本地合并到 <基础分支>
2. 推送并创建 Pull Request
3. 保持分支现状（我稍后处理）
4. 丢弃这些工作

哪个选项？
```

### 步骤 5：执行选择

**选项 1：本地合并**
```bash
git checkout <base-branch>
git merge <feature-branch>
```

**选项 2：创建 PR**
```bash
git push -u origin <feature-branch>
gh pr create --base <base-branch> --title "..." --body "..."
```

**选项 3：保持**
确认并退出，不执行任何操作。

**选项 4：丢弃**
确认后：
```bash
git checkout <base-branch>
git branch -D <feature-branch>
```

## 提交消息格式

```
<type>: <简短描述>

<可选的详细描述>
```

类型：feat, fix, refactor, docs, test, chore, perf, ci

## PR 创建要点

创建 PR 时：
1. 分析完整提交历史
2. 使用 `git diff <base-branch>...HEAD` 查看所有更改
3. 撰写全面的 PR 摘要
4. 包含测试计划
5. 使用 `-u` 标志推送新分支
