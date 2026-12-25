# overrides 目录

这是 Material 主题的覆盖目录（在 mkdocs.yml 里通过 `theme.custom_dir: overrides` 挂载）。

需要自定义时在这里放同名模板即可覆盖主题默认模板，例如：

- `overrides/main.html`        — 覆盖整体布局
- `overrides/partials/footer.html` — 覆盖页脚
- `overrides/home.html`        — 自定义首页

样式文件可放 `docs/assets/stylesheets/extra.css`，并在 mkdocs.yml 的 `extra_css` 中引用。

暂时留空不影响构建。
