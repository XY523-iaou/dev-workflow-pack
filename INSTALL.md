# 安装指南

## 方法 1：一键安装（推荐）

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/XY523-iaou/dev-workflow-pack/main/install.ps1 | iex
```

### macOS / Linux / WSL
```bash
curl -fsSL https://raw.githubusercontent.com/XY523-iaou/dev-workflow-pack/main/install.sh | bash
```

## 方法 2：Git 克隆

```bash
git clone https://github.com/XY523-iaou/dev-workflow-pack.git
cp -r dev-workflow-pack/skills/* ~/.claude/skills/
```

## 方法 3：手动下载

1. 从 [Releases](https://github.com/XY523-iaou/dev-workflow-pack/releases) 下载最新版本
2. 解压后复制 `skills/` 目录到 `~/.claude/skills/`

## 验证安装

安装完成后，在 Claude Code 中输入任意开发需求，相应的 Skill 会自动触发。

例如输入：
```
帮我做一个用户注册页面
```

你会看到 `brainstorming` skill 自动介入，开始引导你思考设计。

## 按需安装

每个 Skill 是独立的。如果你只需要特定的几个，只复制对应的目录即可：

```bash
# 只要代码审查
cp -r skills/code-review ~/.claude/skills/

# 只要 TDD + 调试
cp -r skills/test-driven-development ~/.claude/skills/
cp -r skills/systematic-debugging ~/.claude/skills/
```

## 卸载

```bash
rm -rf ~/.claude/skills/brainstorming
rm -rf ~/.claude/skills/writing-plans
rm -rf ~/.claude/skills/test-driven-development
rm -rf ~/.claude/skills/code-review
rm -rf ~/.claude/skills/security-review
rm -rf ~/.claude/skills/systematic-debugging
rm -rf ~/.claude/skills/verification-before-completion
rm -rf ~/.claude/skills/finishing-a-development-branch
```

## 更新

```bash
cd dev-workflow-pack
git pull
cp -r skills/* ~/.claude/skills/
```
