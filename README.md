# 无界智行 · EasyWay

> 建筑-城市一体化无障碍数据平台 (BCAID)
>
> 孵化于清华大学 · 26Spring 金融科技与创业实践

## 🚀 快速开始

```bash
# 本地预览（必须用 http server，file:// 协议下高德地图加载不了）
python3 -m http.server 8000
# 打开 http://localhost:8000
```

## 📤 推送到 GitHub

```bash
bash push-to-github.sh
```

## ☁️ 部署到 Vercel

1. 访问 <https://vercel.com/new>
2. Import Git Repository → 选择 `daisq24/Easyway-Platform`
3. 直接点 Deploy（纯静态站，不需要配置）
4. 拿到 `https://easyway-platform.vercel.app`

## 🔑 高德地图 Key 配置

前端用的是 Web 端 JS API key，需要在 [高德控制台](https://console.amap.com/dev/key/app) 给这个 key 配置域名白名单：
- `localhost`
- `easyway-platform.vercel.app`

## 🎨 设计系统

| Token | 值 | 用途 |
|---|---|---|
| Primary | 蓝绿渐变 `#3FA8C0 → #7FC88A` | 标题 / 主按钮 |
| Lavender | `#9776C6` / `#D9C8EB` / `#F3ECF8` | 背景 / 卡片 |
| Ink | `#1F1B38` | 深色文字 / 执行段 |
| Amber | `#F59E0B` | 次要强调 |
| Coral | `#FF8A6B` | 警告 |

## 👥 Team

| | 角色 | 院系 | 方向 |
|---|---|---|---|
| 蒋思杨 | Co-founder · CEO | 公共管理学院 | AI + 能源场景下的智能社会治理 |
| 戴诗琪 | Co-founder · CPO | 建筑学院 | 城市数据与人-环-机系统集成 |
| 谭俊毅 | Co-founder · CTO | 交叉信息研究院 | 量子计算 |
| 林思宇 | Co-founder · COO | 土木系 | 建筑材料与智能建造 |

## 🏙 试点城市路线

| Q | 城市 | 备注 |
|---|---|---|
| 2026 Q1 | 清华科技园 · 双清苑 | MVP 起点 |
| 2026 Q2 | 北京 · 亦庄 | 宇树联合 |
| 2026 Q3 | 河北 · 雄安 | 新城标准共建 |
| 2026 Q4 | 北京 · 昌平 | 泰康对接 |
| 2027 H1 | 北京 · 西城 | 首都核心区 |
| 2027 H2 | 上海 · 徐汇 | 长三角首站 |

## 🛠 Stack

- 静态 HTML + Tailwind CDN + Vanilla JS
- 高德 AMap JS API v2.0 (真实地图 + 自定义无障碍数据图层)
- 无构建、无依赖、可直接部署

---

© 2026 · EasyWay
