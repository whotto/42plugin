#!/bin/bash
# =============================================================================
# 42Plugin 本地隔离安装包 v1.0
# =============================================================================
# 博客配套脚本 - https://42plugin.com
# 作者: 开发者笔记
# 更新: 2026-01-07
# =============================================================================

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

INSTALL_DIR="$(pwd)/42plugin-local"

# 打印 Logo
echo -e "${BLUE}"
cat << 'EOF'
  _  _  ____  ____  _             _
 | || ||___ \|  _ \| |_   _  __ _(_)_ __
 | || |_ __) | |_) | | | | |/ _` | | '_ \
 |__   _/ __/|  __/| | |_| | (_| | | | | |
    |_||_____|_|   |_|\__,_|\__, |_|_| |_|
                            |___/
    本地隔离安装 - 保持系统干净 ✨
EOF
echo -e "${NC}"

echo ""
echo "📂 安装位置: $INSTALL_DIR"
echo "⚡ 特性: 不修改系统配置 | 可随时删除 | 完全隔离"
echo ""

# 检查依赖
echo "🔍 检查系统环境..."
if ! command -v curl &> /dev/null; then
    echo -e "${RED}❌ 未找到 curl，请先安装${NC}"
    exit 1
fi
echo -e "${GREEN}✅ curl 已安装${NC}"

# 创建安装目录
echo ""
echo "📦 创建安装目录..."
mkdir -p "$INSTALL_DIR"
cd "$INSTALL_DIR"

# 步骤 1: 安装 bun
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo "📦 步骤 1/3: 安装 bun 到本地目录"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

export BUN_INSTALL="$INSTALL_DIR/bun"

# 备份配置文件
if [ -f ~/.zshrc ]; then
    cp ~/.zshrc ~/.zshrc.bak.tmp 2>/dev/null || true
fi
if [ -f ~/.bashrc ]; then
    cp ~/.bashrc ~/.bashrc.bak.tmp 2>/dev/null || true
fi

# 安装 bun
echo "正在下载 bun..."
curl -fsSL https://bun.sh/install | bash

# 恢复配置文件
if [ -f ~/.zshrc.bak.tmp ]; then
    mv ~/.zshrc.bak.tmp ~/.zshrc
    echo -e "${GREEN}✅ 已保护 .zshrc 不被修改${NC}"
fi
if [ -f ~/.bashrc.bak.tmp ]; then
    mv ~/.bashrc.bak.tmp ~/.bashrc
    echo -e "${GREEN}✅ 已保护 .bashrc 不被修改${NC}"
fi

echo -e "${GREEN}✅ Bun 已安装到: $BUN_INSTALL${NC}"

# 设置 PATH
export PATH="$BUN_INSTALL/bin:$PATH"

# 步骤 2: 安装 42plugin
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo "📦 步骤 2/3: 安装 42plugin"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

bun install -g @42ailab/42plugin

echo -e "${GREEN}✅ 42plugin 已安装${NC}"

# 步骤 3: 创建启动脚本
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo "📦 步骤 3/3: 创建环境脚本"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# 创建 activate.sh
cat > "$INSTALL_DIR/activate.sh" << 'ACTIVATESCRIPT'
#!/bin/bash
# 42Plugin 环境激活脚本

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export BUN_INSTALL="$SCRIPT_DIR/bun"
export PATH="$BUN_INSTALL/bin:$PATH"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ 42Plugin 本地环境已激活"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📦 可用命令:"
echo "   • bun      - JavaScript 运行时"
echo "   • 42plugin - 插件管理工具"
echo ""
echo "🔍 验证安装:"
echo "   bun:      $(which bun)"
echo "   42plugin: $(which 42plugin)"
echo ""
echo "📌 版本信息:"
bun --version | sed 's/^/   bun:      /'
42plugin --version 2>&1 | sed 's/^/   42plugin: /'
echo ""
echo "💡 使用提示:"
echo "   • 搜索插件: 42plugin search \"关键词\""
echo "   • 安装插件: 42plugin install 作者/插件名"
echo "   • 查看已安装: 42plugin list"
echo "   • 退出环境: deactivate"
echo ""
echo "📚 快速开始:"
echo "   1. 登录: 42plugin auth"
echo "   2. 搜索: 42plugin search \"科研\""
echo "   3. 安装: 42plugin install 42ailab/kit/sci"
echo ""

# 创建 deactivate 函数
deactivate() {
    export PATH="${PATH//$BUN_INSTALL\/bin:/}"
    unset BUN_INSTALL
    unset -f deactivate
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "✅ 已退出 42Plugin 环境"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}
ACTIVATESCRIPT

chmod +x "$INSTALL_DIR/activate.sh"
echo -e "${GREEN}✅ 激活脚本创建完成${NC}"

# 创建快速开始指南
cat > "$INSTALL_DIR/QUICKSTART.md" << 'QUICKSTART'
# 🚀 42Plugin 快速开始

## 第一步：激活环境

```bash
source ./activate.sh
```

## 第二步：登录账号

```bash
42plugin auth
```

会打开浏览器，用 GitHub 账号登录即可。

## 第三步：搜索插件

```bash
# 搜索科研相关插件
42plugin search "科研"

# 搜索开发工具
42plugin search "git"

# 搜索数据分析
42plugin search "数据"
```

## 第四步：安装插件

```bash
# 安装科研套包（推荐）
42plugin install 42ailab/kit/sci

# 安装 Web 开发套包
42plugin install 42ailab/kit/web-dev

# 安装数据科学套包
42plugin install 42ailab/kit/data-science
```

## 第五步：在 Claude Code 中使用

```bash
# 启动 Claude Code
claude

# 使用插件（示例）
/psych-review "帮我综述工作记忆研究"
/code-review src/main.js
/data-analysis "分析 data.csv"
```

## 退出环境

```bash
deactivate
```

## 常用命令

```bash
42plugin list              # 查看已安装
42plugin search "关键词"   # 搜索插件
42plugin install xxx       # 安装
42plugin uninstall xxx     # 卸载
42plugin --help            # 帮助
```

## 推荐套包

| 套包 | 说明 | 安装命令 |
|------|------|---------|
| sci | 科研工具集 | `42plugin install 42ailab/kit/sci` |
| web-dev | Web 开发 | `42plugin install 42ailab/kit/web-dev` |
| data-science | 数据科学 | `42plugin install 42ailab/kit/data-science` |

---

更多帮助: https://42plugin.com/docs
QUICKSTART

echo -e "${GREEN}✅ 快速指南创建完成${NC}"

# 创建卸载脚本
cat > "$INSTALL_DIR/uninstall.sh" << 'UNINSTALL'
#!/bin/bash
# 42Plugin 卸载脚本

echo "⚠️  即将删除 42Plugin 本地安装"
echo "位置: $(pwd)"
echo ""
read -p "确认删除？(y/N): " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    cd ..
    rm -rf 42plugin-local
    echo "✅ 卸载完成，零残留"
else
    echo "❌ 取消卸载"
fi
UNINSTALL

chmod +x "$INSTALL_DIR/uninstall.sh"
echo -e "${GREEN}✅ 卸载脚本创建完成${NC}"

# 完成
echo ""
echo -e "${GREEN}"
cat << 'EOF'
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    ✨ 安装完成！
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
EOF
echo -e "${NC}"

echo ""
echo "📂 安装位置: $INSTALL_DIR"
echo ""
echo "🚀 下一步："
echo ""
echo "  1. 进入目录:"
echo -e "     ${BLUE}cd $INSTALL_DIR${NC}"
echo ""
echo "  2. 激活环境:"
echo -e "     ${BLUE}source ./activate.sh${NC}"
echo ""
echo "  3. 登录账号:"
echo -e "     ${BLUE}42plugin auth${NC}"
echo ""
echo "  4. 查看快速指南:"
echo -e "     ${BLUE}cat QUICKSTART.md${NC}"
echo ""
echo "💡 小技巧："
echo "  在 ~/.zshrc 添加别名："
echo -e "  ${YELLOW}alias activate42=\"source $INSTALL_DIR/activate.sh\"${NC}"
echo ""
echo "🗑️  卸载方法："
echo -e "  ${RED}./uninstall.sh${NC}"
echo "  或"
echo -e "  ${RED}rm -rf $INSTALL_DIR${NC}"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
