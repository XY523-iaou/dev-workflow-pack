# 🛠️ Dev Workflow Pack — Claude Code 开发者工作流套装

> 8 个精选 Skill，覆盖从想法到交付的完整开发流程。一键安装，即可在 Claude Code 中获得结构化的开发方法论。

## 为什么需要这个套装？

Claude Code 很强，但**怎么用好它**才是关键。这个套装把软件工程最佳实践编码为 8 个自动触发的 Skill，让你在 Claude Code 中自然遵循：

```
🤔 模糊想法  →  🧠 brainstorming  →  清晰设计文档
                                    ↓
                              📋 writing-plans  →  可执行任务清单
                                    ↓
                              🧪 TDD  →  🔴 先写测试, 🟢 最小实现, 🔵 重构
                                    ↓
                              🔍 code-review  →  质量/性能/可维护性
                                    ↓
                              🛡️ security-review  →  OWASP Top 10 扫描
                                    ↓
                              🐛 出 Bug?  →  systematic-debugging  →  根因修复
                                    ↓
                              ✅ verification  →  确认改动真的生效
                                    ↓
                              📦 finishing-a-development-branch  →  PR / 合并
```

## 包含的 Skill

| # | Skill | 触发时机 | 一句话 |
|---|-------|---------|--------|
| 1 | **brainstorming** | 任何新功能/改动前 | 想清楚再动手，不做无用功 |
| 2 | **writing-plans** | 设计确认后 | 把设计变成可执行的步骤清单 |
| 3 | **test-driven-development** | 写代码前 | 先写测试，80% 覆盖率基线 |
| 4 | **code-review** | 写完代码后 | 审查质量/安全/重复代码 |
| 5 | **security-review** | 提交前 | 扫密钥泄露、注入漏洞 |
| 6 | **systematic-debugging** | Bug 出现时 | 结构化排查，不盲目试错 |
| 7 | **verification-before-completion** | 改完后 | 确认改动真的生效了 |
| 8 | **finishing-a-development-branch** | 分支完成时 | 规范的 Git 流程 + PR |

## 快速开始

### 安装

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/XY523-iaou/dev-workflow-pack/main/install.ps1 | iex
```

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/XY523-iaou/dev-workflow-pack/main/install.sh | bash
```

### 手动安装

```bash
git clone https://github.com/XY523-iaou/dev-workflow-pack.git
cp -r dev-workflow-pack/skills/* ~/.claude/skills/
```

### 验证安装

在 Claude Code 中输入任意开发需求，相应的 Skill 会自动触发。例如输入 "帮我加一个登录功能"，`brainstorming` skill 会自动介入。

## 设计原则

- **独立可用**：每个 Skill 可单独使用，不需要安装全部
- **串联增值**：串联使用时产生 1+1>2 的效果
- **零依赖**：只需复制文件到 `~/.claude/skills/`
- **自动触发**：通过 `description` 中的触发规则自动介入

## 许可证

MIT License — 详见 [LICENSE](LICENSE)
