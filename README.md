# 7/∞ 工厂 · 七分厂（B1 Factory）

《工厂》七天展览的单页网页：以工人身份入场，用一周时间走完 **打卡 → 培训 → 实操 → 提速 → 发薪 → 罢工 → 狂欢** 的流水线叙事。

## 项目简介

本项目是「7/∞ 工厂 · 七分厂」课程展览的配套网站，围绕工厂劳动与流水线主题，把七天拆解成七个依次推进的页面，参观者按周一到周日的顺序体验一个工人从入场到离场的完整过程。

- **面向对象**：展览现场观众、课程评审与线上访客。
- **当前阶段**：前端工程（React + TypeScript + Vite）已构建为静态产物并部署上线；本仓库存放的是**构建后的成品文件**，可直接用于静态托管。
- **在线访问**：
  - Cloudflare Pages（主部署）：<https://b1-factory.pages.dev>
  - GitHub Pages（备用）：<https://caascd-curation.github.io/B1-factory/>

## 功能

- **七天叙事路线**：周一打卡、周二培训、周三实操、周四提速、周五发薪、周六罢工、周日狂欢，共 7 个页面，以单页应用（SPA）路由串联。
- **展览配图与档案**：`images/` 存放页面配图、历史人物与案例图片；`archive/` 存放展览过程档案图片。
- **静态资源打包**：`assets/` 内含构建后的 JS、CSS、字体与零件图标，由 `index.html` 引用。
- **SPA 路由回退**：`_redirects`（Cloudflare Pages）与 `404.html`（GitHub Pages）配置了子路径回退，直接刷新 `/friday` 等子路由不会 404。
- **本地一键预览**：Windows 下可通过 `启动预览.bat` 启动带 SPA 回退的本地静态服务器。

## 项目结构

```text
B1-factory/
├── index.html            # SPA 入口页（构建产物）
├── 404.html              # GitHub Pages 的 SPA 回退页
├── _redirects            # Cloudflare Pages 的 SPA 回退规则
├── preview-server.ps1    # 本地静态预览服务（含 SPA 回退，端口 4177）
├── 启动预览.bat           # Windows 一键启动本地预览
├── 打开说明.txt           # 工程打开与运行的完整说明
├── README.md             # 项目说明（本文件）
├── assets/               # 构建后的 JS / CSS / 字体 / 零件图标（22 个文件）
├── images/               # 页面配图、人物与案例图片（352 个文件）
└── archive/              # 展览档案图片（193 张）
```

> 说明：本仓库仅包含**已构建的静态产物**，不含 `src/` 源码与 `package.json`；源码工程由策展组另行打包分发。

## 环境要求

- **预览本仓库成品**：无需安装 Node.js，任意静态文件服务器即可；Windows 可直接运行 `启动预览.bat`。
- **运行/修改源码工程**：需要 Node.js 18 或更高版本（LTS），包管理器以工程内锁定方式为准。

## 安装与运行

### 方式一：克隆仓库后静态预览（本仓库）

```bash
git clone https://github.com/CAASCD-Curation/B1-factory.git
cd B1-factory
```

任选一种静态服务器启动：

```bash
# Windows：双击 启动预览.bat，或在 PowerShell 中执行
powershell -ExecutionPolicy Bypass -File preview-server.ps1

# 或使用 Node 工具
npx serve .

# 或使用 Python
python -m http.server 8080
```

启动后浏览器访问终端提示的地址（`preview-server.ps1` 默认端口为 `4177`）。

### 方式二：运行源码工程（源码另行分发）

```bash
npm install        # 安装依赖
npm run dev        # 本地开发，默认 http://localhost:3000
npm run build      # 构建产物，输出到 dist/
```

## 使用说明

- 线上访客直接打开上方在线链接，按页面引导依次浏览周一至周日的内容。
- 本地预览时，子路径（如 `/friday`）需要服务器支持 SPA 回退；`preview-server.ps1` 已内置回退逻辑，不建议用 `file://` 直接双击 `index.html` 打开。
- 端口被占用时，开发模式可通过 `npm run dev -- --port 5173` 更换端口。

## 配置说明

本项目不依赖环境变量，也未提交任何密钥或敏感信息。与部署相关的配置文件如下：

| 文件 | 用途 |
| --- | --- |
| `_redirects` | Cloudflare Pages 的 SPA 回退规则，所有子路径回退到 `index.html` |
| `404.html` | GitHub Pages 的 404 / SPA 回退页 |
| `preview-server.ps1` | 本地预览服务器的端口与 MIME 类型配置 |

## 测试

目前项目**未配置自动化测试**，验证方式为本地预览人工核对：

- 七个页面路由可正常访问、配图与字体加载正常；
- 子路径刷新后能正确回退到入口页；
- 线上两个部署地址内容一致。

## 贡献成员

| 成员 | 主要贡献 |
| --- | --- |
| 待小组补充 | 策展、视觉设计、前端开发、内容资料整理 |

## 已知问题与后续计划

- 仓库当前只保留构建产物，源码工程未纳入本仓库，后续可评估是否补充源码与构建配置。
- 前端路由命名大小写尚不统一（如 `monday` / `Friday` / `sunday`），后续可统一为小写规范。
- `404.html` 内引用的资源哈希为旧构建版本，后续重新构建时需同步更新。

## 许可证

本项目为课程展览展示用途，尚未选择开源许可证；除课程展示外，未经授权不得用于其他商业用途。
