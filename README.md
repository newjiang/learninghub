# __SITE_TITLE__

基于 **MkDocs + Material** 的笔记站，同时支持 **Markdown** 与 **Jupyter Notebook（.ipynb）**，
push 到 `main` 自动构建并部署到 GitHub Pages。

## 特性

- ✅ Markdown 写笔记，`.ipynb` 直接放进 `docs/` 就能渲染
- ✅ 中文搜索（jieba 分词）、代码高亮+复制按钮、Mermaid 图、深色模式
- ✅ GitHub Actions 自动部署，`--strict` 构建校验拦截坏链
- ✅ 本地 `mkdocs serve` 热更新

## 快速开始（Windows / Git Bash）

```bash
# 1. 建虚拟环境并激活
python -m venv .venv
.venv\Scripts\activate # macOS / Linux => source .venv\Scripts\activate

# 2. 装依赖
pip install -r requirements.txt

# 3. 本地预览（改文件自动刷新）
mkdocs serve
# 打开 http://127.0.0.1:8000
```

> macOS / Linux 激活用 `source .venv/bin/activate`。

## 一键填你的信息

```bash
bash scripts/init-repo.sh <GitHub用户名> <仓库名> "站点标题"
# 例：bash scripts/init-repo.sh zhangsan my-notes "我的学习笔记"
```

脚本会替换 `mkdocs.yml` / `README.md` 里的占位符，并跑一次构建校验。

## 部署到 GitHub Pages

1. GitHub 建同名空仓库
2. 仓库 → Settings → Pages → Source 选 **GitHub Actions**
3. 推送：
   ```bash
   git add -A
   git commit -m "init: notes"
   git branch -M main
   git remote add origin git@github.com:<用户名>/<仓库名>.git
   git push -u origin main
   ```
4. 到 Actions 看流水线跑绿，访问 `https://<用户名>.github.io/<仓库名>/`

## 日常写作

```bash
# 新建 Markdown 笔记
touch docs/backend/new-topic.md

# 或把 .ipynb 丢进 docs/notebooks/，在 mkdocs.yml 的 nav 里加一行

mkdocs serve          # 本地写+预览
mkdocs build --strict # 提交前校验
git add -A && git commit -m "post: xxx" && git push
# → 自动部署
```

## 关于 Notebook 的重要说明

- **构建不重跑 notebook**：`execute: false`，站点用的是你 notebook 里已保存的输出。
  要刷新输出请在本地 Jupyter 跑完再提交。设 `true` 会每次构建都执行，慢且易让 CI 失败。
- **GitHub Pages 不渲染裸 .ipynb**：直接访问 `.ipynb` 只会看到 JSON，必须经 MkDocs 插件构建成 HTML（本仓库已配好）。
- **控制单元格显隐**：给 cell 打 tags —— `hide-input`（只显输出）、`hide-output`（只显代码）、`hide`（整格隐藏）。
- **大图/大输出会撑爆仓库**：提交前可清输出 `jupyter nbconvert --clear-output --inplace xxx.ipynb`。
- **不是交互式内核**：页面呈现的是渲染好的代码+输出，非可运行内核。要真交互需另接 Binder/JupyterLite/Voila。

## 目录结构

```
my-notes/
├── .github/workflows/deploy.yml   # 自动部署
├── docs/
│   ├── index.md                   # 首页
│   ├── assets/logo.svg
│   ├── backend/  frontend/        # 分章节
│   └── notebooks/demo.ipynb       # 示例 notebook
├── overrides/                     # 主题覆盖（可空）
├── scripts/init-repo.sh           # 一键填信息
├── mkdocs.yml                     # 核心配置（注释齐全）
├── requirements.txt
├── .gitignore
└── README.md
```

## 常见坑

| 现象 | 原因 | 解决 |
|---|---|---|
| 搜索框在但搜不到中文 | 没装 jieba / lang 没加 zh | 装 jieba，`search.lang` 含 `zh` |
| 改了 plugins 后搜索消失 | 声明 plugins 时忘了写回 `- search` | 把 search 加回 plugins |
| 社交卡片让 CI 失败 | social 插件缺依赖 | CI 里 `MKDOCS_SOCIAL=false` |
| notebook 没渲染 | 扩展没匹配 / 插件没装 | 装 mkdocs-jupyter，`include: ["*.ipynb"]` |
| 部署后 .ipynb 显示成 JSON | 直接访问了裸 ipynb | 经 MkDocs nav 引用，别当静态资源外链 |

## 进阶（跑通后再加）

- 标签归档：`plugins` 加 `- tags`，笔记 frontmatter 写 `tags`
- 评论：接 giscus（GitHub Discussions 驱动，零后端）
- 统计：Umami / Plausible
- RSS：`mkdocs-rss-plugin`
- 多版本文档：`mike`
