#!/usr/bin/env bash
# ==========================================================================
# 🚀 一键推送到 GitHub: daisq24/Easyway-Platform
# 用法:
#   1. 在本地终端 cd 到这个文件夹所在目录
#   2. 运行: bash push-to-github.sh
# ==========================================================================
set -e

REPO_URL="https://github.com/daisq24/Easyway-Platform.git"

cd "$(dirname "$0")"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📦 无界智行 · EasyWay · 推送到 GitHub"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Step 1: 清理可能的旧 .git
if [ -d .git ]; then
  echo "⏳ 检测到旧的 .git 目录，清理中..."
  rm -rf .git
fi

# Step 2: 初始化
echo "① 初始化 git 仓库"
git init -b main
git config user.email "$(git config --global user.email || echo 'f_raike@mail.com')"
git config user.name "$(git config --global user.name || echo 'daisq24')"

# Step 3: 添加远端
echo "② 配置 GitHub remote"
git remote add origin "$REPO_URL" 2>/dev/null || git remote set-url origin "$REPO_URL"

# Step 4: 首次提交
echo "③ 提交初始版本"
git add .
git commit -m "init: 无界智行 EasyWay landing page v3

- 建筑-城市一体化无障碍数据平台 (BCAID)
- 接入高德 AMap JS API v2.0 · 真实北京海淀清华科技园地图
- 6 类数据图层(建筑可达性/盲道/热力/障碍物)
- 6 座试点城市路线图(清华→亦庄→雄安→昌平→西城→上海)
- 团队页 · 清华四人介绍
- 孵化于清华大学 26Spring 金融科技与创业"

# Step 5: 推送
echo "④ 推送到 GitHub (会提示登录 GitHub 账号)"
echo ""
echo "   如果弹出浏览器让你授权，选择 daisq24 账号即可"
echo ""
git push -u origin main --force

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ 推送完成！"
echo ""
echo "📍 仓库地址: https://github.com/daisq24/Easyway-Platform"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎯 下一步：在 Vercel 部署"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  1. 打开 https://vercel.com/new"
echo "  2. Import Git Repository → 选择 daisq24/Easyway-Platform"
echo "  3. Framework Preset: Other (纯静态站)"
echo "  4. Root Directory: ./ (默认)"
echo "  5. Build Command: 留空"
echo "  6. Output Directory: 留空 (用 vercel.json 里的配置)"
echo "  7. 点 Deploy"
echo ""
echo "📍 约 30 秒后你会得到: https://easyway-platform.vercel.app"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "⚠️  别忘了给高德 Key 加域名白名单"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  https://console.amap.com/dev/key/app"
echo "  → 找到 key '242638...1' → 白名单配置 → 添加："
echo "    • localhost"
echo "    • easyway-platform.vercel.app"
echo "    • *.vercel.app (若用预览部署)"
echo ""
