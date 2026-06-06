#!/usr/bin/env bash
# Dev Workflow Pack — 安装脚本 (macOS / Linux / WSL)
set -euo pipefail

SKILLS_DIR="${HOME}/.claude/skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "╔══════════════════════════════════════════╗"
echo "║  🛠️  Dev Workflow Pack 安装程序          ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# Create skills directory if needed
mkdir -p "${SKILLS_DIR}"

# Copy all skills
SKILL_COUNT=0
for skill_dir in "${SCRIPT_DIR}/skills/"*; do
    if [ -d "$skill_dir" ]; then
        skill_name=$(basename "$skill_dir")
        cp -r "$skill_dir" "${SKILLS_DIR}/"
        echo "  ✅ ${skill_name}"
        ((SKILL_COUNT++)) || true
    fi
done

echo ""
echo "  已安装 ${SKILL_COUNT} 个 Skill 到 ${SKILLS_DIR}"
echo ""
echo "  现在打开 Claude Code，输入开发需求即可自动触发相应 Skill。"
echo "  试试输入：「帮我做一个用户注册页面」看看 brainstorming 的效果！"
