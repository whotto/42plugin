# 42Plugin 快速参考卡

## 🚀 常用命令速查

```bash
# === 账号管理 ===
42plugin auth              # 登录
42plugin auth --status     # 查看状态
42plugin auth --logout     # 登出

# === 搜索插件 ===
42plugin search "关键词"                # 基础搜索
42plugin search "关键词" -t skill       # 搜索技能
42plugin search "关键词" -k             # 搜索套包
42plugin search "关键词" -i             # 交互式搜索

# === 安装插件 ===
42plugin install 作者/插件名            # 安装插件
42plugin install 作者/kit/套包名        # 安装套包
42plugin install like                   # 安装收藏
42plugin install 作者/插件名 -g         # 全局安装
42plugin install 作者/插件名 -f         # 强制重装

# === 管理插件 ===
42plugin list              # 查看已安装
42plugin ls                # 同上（简写）
42plugin uninstall 插件名  # 卸载插件
42plugin rm 插件名         # 同上（简写）

# === 套包管理 ===
42plugin kit list          # 我的套包
42plugin kit create 名称   # 创建套包
42plugin kit delete 名称   # 删除套包
42plugin kit quota         # 查看配额

# === 插件开发 ===
42plugin check .           # 检查格式
42plugin publish .         # 发布插件
42plugin pub .             # 同上（简写）

# === 其他 ===
42plugin setup             # 配置环境（补全）
42plugin version           # 版本信息
42plugin --help            # 帮助
```

## 📦 插件类型

| 类型 | 说明 | 使用方式 | 示例 |
|------|------|---------|------|
| **Skill** | 专业知识扩展 | `/skill-name "请求"` | 心理学综述、LaTeX模板 |
| **Command** | 效率工具脚本 | `/command-name --参数` | Git助手、代码审查 |
| **Agent** | 智能任务代理 | `/agent-name "任务"` | 研究助理、项目管理 |
| **Hook** | 事件触发钩子 | 自动触发 | pre-commit检查 |

## 🎯 快速开始流程

```bash
# 1. 激活环境（本地安装）
cd ~/42plugin-local
source activate.sh

# 2. 登录
42plugin auth

# 3. 安装套包
42plugin install 42ailab/kit/sci

# 4. 查看安装
42plugin list

# 5. 在 Claude Code 中使用
# 直接使用 /技能名 或 /命令名
```

## 💡 使用技巧

```bash
# 搜索并立即安装
42plugin search "python" -i

# 批量安装（脚本）
for kit in sci web-dev data-science; do
  42plugin install 42ailab/kit/$kit
done

# 查看 JSON 格式（用于脚本）
42plugin search "python" --json

# 详细输出（调试）
42plugin --verbose install 42ailab/kit/sci

# 禁用彩色（适合日志）
42plugin --no-color list
```

## 📁 安装位置

```
项目级（默认）:
  ./claude/plugins/

全局级（-g）:
  ~/.claude/plugins/

本地隔离安装:
  ~/42plugin-local/
```

## ⚡ Shell 别名推荐

```bash
# 添加到 ~/.zshrc 或 ~/.bashrc
alias p42='42plugin'
alias p42s='42plugin search'
alias p42i='42plugin install'
alias p42l='42plugin list'
alias p42u='42plugin uninstall'

# 使用
p42s "git"
p42i 42ailab/kit/dev
```

## 🔗 常用套包

```bash
# 科研套包
42plugin install 42ailab/kit/sci

# Web 开发
42plugin install 42ailab/kit/web-dev

# 数据科学
42plugin install 42ailab/kit/data-science

# Python 开发
42plugin install 42ailab/kit/python

# 前端开发
42plugin install 42ailab/kit/frontend
```

## ⚠️ 注意事项

1. **首次使用必须登录**: `42plugin auth`
2. **插件需要 Claude Code**: 确保已安装 claude-code
3. **全局安装慎用**: 建议按项目安装
4. **套包优先**: 优先使用套包而非单个插件
5. **定期更新**: 使用 `-f` 参数强制更新

## 🆘 常见错误

```bash
# "请先登录"
→ 42plugin auth

# "404 Not Found"
→ 检查插件名是否正确
→ 42plugin search "插件名" 确认

# "网络错误"
→ 检查网络连接
→ 使用代理或镜像源

# "权限错误"
→ 检查是否有写入权限
→ 使用 -g 全局安装需要权限
```

## 📞 获取帮助

```bash
# 任何命令后加 --help
42plugin --help
42plugin search --help
42plugin install --help

# 官方资源
官网: https://42plugin.com
文档: https://42plugin.com/docs
社区: https://42plugin.com/community
```

---

**保存此文件以便快速查阅！**
