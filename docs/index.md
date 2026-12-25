---
title: 首页
description: 我的全栈学习笔记入口
---

# 👋 欢迎

这里是我的学习笔记，支持 **Markdown** 和 **Jupyter Notebook** 两种内容，提交即自动发布。

!!! tip "怎么用"
    - 左侧是目录，顶部可切换深色模式
    - 右上角搜索**支持中文**（已配 jieba 分词）
    - Markdown 与 `.ipynb` 混排，导航、搜索、代码高亮都打通

## 写作速查

=== "提示框"
    ```markdown
    !!! note "标题"
        内容

    ??? tip "可折叠"
        点击展开的内容
    ```

=== "代码标注"
    ````markdown
    ```python
    x = 1   # (1)!
    ```
    1. 这是第 1 行的标注说明
    ````

=== "Mermaid 图"
    ````markdown
    ```mermaid
    graph LR
      A --> B
    ```
    ````

## python code
```python
x = 1   # (1)!
```
## mermaid graph
```mermaid
graph LR
  A --> B
```