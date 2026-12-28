# newjiang的学习仓

> 基于 *MkDocs* + *Material* 的笔记站，支持 *Markdown* 与 *Jupyter Notebook,* 自动构建并部署到 GitHub Pages

GitHub Pages: https://newjiang.github.io/learninghub/

## 1.本地写作

```bash
# 1. 建虚拟环境并激活
Python -m venv .venv
.venv\Scripts\activate # macOS/Linux => source .venv\Scripts\activate

# 2. 装依赖
pip install -r requirements.txt

# 3. 本地预览（改文件自动刷新）
mkdocs serve
# 打开 http://127.0.0.1:8000
```
### 1.1.特性

- ✅ Markdown 写笔记，`.ipynb` 直接放进 `docs/` 就能渲染
- ✅ 中文搜索（jieba 分词）、代码高亮 + 复制按钮、Mermaid 图、深色模式
- ✅ GitHub Actions 自动部署，`--strict` 构建校验拦截坏链
- ✅ 本地 `mkdocs serve` 热更新

### 1.2.日常写作

```bash
# 新建 Markdown 笔记
touch docs/backend/new-topic.md

# 或把 .ipynb 丢进 docs/notebooks/，在 mkdocs.yml 的 nav 里加一行

mkdocs serve          # 本地写+预览
mkdocs build --strict # 提交前校验

git add -A && git commit -m "post: xxx" && git push

# → 自动部署
```
如果需要自定义导航栏，请到[mkdocs.yml](mkdocs.yml)的`5. 导航`进行自定义配置