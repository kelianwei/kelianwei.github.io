# Ke Hub · 产品站

[Ke Hub](https://github.com/kelianwei) 的产品介绍站，Apple 产品页风格，纯静态、零外部依赖（系统字体 + 本地截图资源），直接托管在 GitHub Pages：

**https://kelianwei.github.io/**

站点分三大块：**首页**（Ke Hub 工作台介绍 + 软件 / Skill 双栏选择面板）、**Skill**（`skills.html`，8 个 ke-* 自研技能）、**软件**（6 个自研软件各一页：Ke Hub → 首页、Talk Browser、Ke Mark、Ke Rec、Ke Vault、本地模型对话）。三块都支持中 / 日 / 英三语。

站内导航统一是**面包屑下拉**：每页顶部 `首页 ▾ › Skill ▾` 或 `首页 ▾ › 软件 ▾ › 当前软件 ▾`，每一段都能点开下拉，直接跳到任意软件页或任意 Skill 的锚点。

另有一张独立页面：互动简历 `resume/index.html`（不进导航，三张主体页也不放任何入口/链接，只能直接访问 URL；带 `noindex`）。

## 在线地址

| 页面 | GitHub Pages | 豆包 Link |
| --- | --- | --- |
| 首页（Ke Hub 工作台） | https://kelianwei.github.io/ | https://4mscfme74r7ez.doubao.link/app/app_17mm952kne2 |
| Skill（技能图鉴） | https://kelianwei.github.io/skills.html | https://4mscfme74r7ez.doubao.link/app/app_17mngqksgrc |
| 软件 · Talk Browser | https://kelianwei.github.io/ke-browser.html | — |
| 软件 · Ke Mark | https://kelianwei.github.io/ke-mark.html | — |
| 软件 · Ke Rec | https://kelianwei.github.io/ke-rec.html | — |
| 软件 · Ke Vault | https://kelianwei.github.io/ke-vault.html | — |
| 软件 · 本地模型对话 | https://kelianwei.github.io/local-chat.html | https://4mscfme74r7ez.doubao.link/app/app_17mn5ahr9pg |
| 互动简历 | https://kelianwei.github.io/resume/index.html | https://4mscfme74r7ez.doubao.link/app/app_17mma9jx1u8 |

豆包 Link 上只有首页 / Skill / 本地模型对话 / 简历四个应用；在这四个页面里，指向 4 个新软件页（Talk Browser / Ke Mark / Ke Rec / Ke Vault）的链接会由页内脚本改写到 GitHub Pages 的对应地址。

## 页面结构

| 页面 | 内容 |
| --- | --- |
| `index.html` | 首页：Hero、数据条、**软件 & Skill 双栏选择面板**（两个面包屑下拉，选一个就显示一句简介，点「查看详细介绍」跳对应页）、AI 协作、内容创作、系统管理、菜单栏与自动化、个人（近期计划 / 求职看板 / 健康）、设备（7 台各一块详情卡：九号电动车 / 石头扫地机 / 小米互联 / 米家智能 / 松下冰箱 / 方太洗碗机 / 追觅洗地机——顶部 7 个锚点 pills，每台 4 个数字统计 + 3~5 组能力清单 + 边界说明，三语）、工程实现、20 入口 / 26 模块规格 |
| `skills.html` | 技能图鉴：8 个 ke-* 自研技能逐项拆解，含共享仓库 → 技能中心截图、触发方式、执行链路、技术栈与边界，附技术栈总览与 8 行速查表 |
| `ke-browser.html` | Talk Browser：给自己用的 Mac 极简浏览器（Chromium 160 内核、Talk 语音操控、九宫格标签页总览、后台标签休眠、整页长图、只读旁听、广告 / 钓鱼拦截、26 个 CLI 命令、本机 HTTP 17391 与 CDP 9222） |
| `ke-mark.html` | Ke Mark：菜单栏视觉反馈（⌥⌘Q 框选 → 标注 → ⌘↵ 提交 → launchd 守护交给豆包 CLI → AI 结论卡；6 种状态、管理窗口 ⌘O） |
| `ke-rec.html` | Ke Rec：菜单栏录屏（ScreenCaptureKit 30 fps H.264 mp4、系统声 + 麦克风混一条 AAC 48 kHz、⌥⌘R 起停、面板选屏选麦、ke-rec CLI） |
| `ke-vault.html` | Ke Vault：自研密码库（kevaultd 常驻服务、127.0.0.1:8787 本机管理页、*:9443 自签 HTTPS + 证书固定、PBKDF2 310,000 + AES-256-GCM、TOTP、5 分钟自动锁、每日 03:30 备份、0 元） |
| `local-chat.html` | 本地模型对话：独立 macOS 聊天工具介绍，含本地 / 云端对话、Agent 工具与确认卡片、Ollama 模型管理与配置、云端服务商、工程实现与规格表 |
| `resume/index.html` | macOS 桌面风格互动简历（独立页面，所有其他页面均不放链接、不进导航；`noindex`） |

## 特点

- **单文件页面**：每个 `.html` 内联全部 CSS / JS，无构建步骤、无 CDN 请求；站内各页互相链接。
- **真实截图**：`assets/` 下 WebP 均来自本机运行中的 Ke Hub、Talk Browser、Ke Mark、Ke Rec、Ke Vault 与本地模型对话，未做合成或重绘。
- **站内导航 · 面包屑下拉**：每页顶部统一用面包屑下拉（`首页 ▾` 大菜单含 6 个软件 + 8 个 Skill 两组；`软件 ▾` 列 6 个软件；`Skill ▾` 列 8 个 Skill，按锚点跳转；当前页那项带 ✓）。移动端展开为汉堡菜单，下拉变成手风琴。
- **多语言**：首页 / Skill / 4 个软件页 / 本地模型对话全部支持中 / 日 / 英三语切换（导航栏右侧的「中 EN 日」胶囊，`?lang=zh/en/ja`，**默认中文**，用户手动切换后用 localStorage 记忆）；互动简历只保留中文。各页带 `translate=no` + `notranslate`，避免浏览器自带机翻覆盖手动切换。
- **交互**：滚动揭示、数字滚动、滚动高亮导航、点击截图灯箱放大、移动端汉堡菜单；尊重 `prefers-reduced-motion`。
- **响应式**：桌面 / 平板 / 手机三档布局，规格表在窄屏可横向滚动；互动简历在手机和窄屏下也保持与桌面一致的 macOS 桌面布局（整张桌面等比缩放适配屏幕宽度，不改成卡片流）。

## 本地预览

```bash
python3 -m http.server 8899
# 打开 http://localhost:8899/ 或 /skills.html、/ke-browser.html、/ke-mark.html、/ke-rec.html、/ke-vault.html、/local-chat.html
```

## 名单由谁来定

- **软件名单**（6 个）：Ke Hub / Talk Browser / Ke Mark / Ke Rec / Ke Vault / 本地模型对话。
- **Skill 名单**（8 个）：视频剪辑 / 视频洞察 / 投稿物料 / 爬虫运维 / 桌面操控 / 安卓操控 / 米家极客版 / 求职流水线。
- 两个名单由用户定；要加减，改各页顶部的面包屑下拉菜单（`首页 ▾` 的 6 + 8 两组、`软件 ▾`、`Skill ▾`）即可。

## 同步更新 GitHub Pages 与豆包 Link

源文件以本目录（`~/Documents/网页`）为准。改完页面后，在本目录执行：

```bash
./sync.sh "更新说明"
```

脚本会先提交并推送到 GitHub Pages，再把 4 个页面覆盖部署到已有的豆包 Link 应用，并等待发布完成。

每天 04:00 由本机 LaunchAgent「产品站介绍页自动更新」（`com.kelianwei.ke-site-refresh`）自动调豆包 CLI 核对 AI共享仓库的最新状态，更新**三大块全部页面**——首页 `index.html`、Skill `skills.html`、软件页 `ke-browser.html` / `ke-mark.html` / `ke-rec.html` / `ke-vault.html` / `local-chat.html`——包括菜单名单与三语词条；有实质改动时自动执行 `./sync.sh`。脚本在 AI共享仓库 `code/ke-hub/scripts/site_refresh_daily.py`（安装 `site_refresh_install.sh`），日志 `~/Library/Application Support/KeHub/site-refresh/refresh.log`。

| 页面 | 源文件 | 豆包 Link 地址 | app_id |
| --- | --- | --- | --- |
| Ke Hub首页 | `index.html` | https://4mscfme74r7ez.doubao.link/app/app_17mm952kne2 | `app_17mm952kne2` |
| 技能图鉴 | `skills.html` | https://4mscfme74r7ez.doubao.link/app/app_17mngqksgrc | `app_17mngqksgrc` |
| 本地模型对话 | `local-chat.html` | https://4mscfme74r7ez.doubao.link/app/app_17mn5ahr9pg | `app_17mn5ahr9pg` |
| 互动简历 | `resume/index.html` | https://4mscfme74r7ez.doubao.link/app/app_17mma9jx1u8 | `app_17mma9jx1u8` |

## 目录

```
index.html       首页（工作台主页 + 软件 & Skill 双栏选择面板）
skills.html      Skill 页（技能图鉴）
ke-browser.html  软件页 · Talk Browser
ke-mark.html     软件页 · Ke Mark
ke-rec.html      软件页 · Ke Rec
ke-vault.html    软件页 · Ke Vault
local-chat.html  软件页 · 本地模型对话
resume/          互动简历页
assets/          截图与图标（WebP）
sync.sh          一键同步：推送 GitHub Pages + 覆盖部署 4 个豆包 Link
README.md
```

## 说明

页面中所有界面截图与数字均来自真实运行的本机软件（Ke Hub、Talk Browser、Ke Mark、Ke Rec、Ke Vault、本地模型对话；macOS 原生 / Electron 应用）。界面里的数值是截图当时的真实状态。

© 2026 柯联威
