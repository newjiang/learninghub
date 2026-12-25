#!/usr/bin/env bash
# =============================================================================
# 一键初始化：把 mkdocs.yml / README 里的占位符替换成你的真实信息，并做一次构建校验
#
# 用法（在仓库根目录）：
#   bash scripts/init-repo.sh <GitHub用户名> <仓库名> [站点标题]
#
# 例：
#   bash scripts/init-repo.sh zhangsan my-notes "我的学习笔记"
#
# 做完会：
#   1) 替换 __GITHUB_USERNAME__ / __REPO_NAME__ / __SITE_TITLE__
#   2) 尝试 mkdocs build --strict 校验（装了依赖才跑）
#   3) 提示后续 git 命令
# =============================================================================
set -euo pipefail

USER_NAME="${1:-}"
REPO_NAME="${2:-}"
SITE_TITLE="${3:-我的学习笔记}"

if [[ -z "$USER_NAME" || -z "$REPO_NAME" ]]; then
  echo "用法: bash scripts/init-repo.sh <GitHub用户名> <仓库名> [站点标题]"
  echo "示例: bash scripts/init-repo.sh zhangsan my-notes \"我的学习笔记\""
  exit 1
fi

# 定位仓库根目录（脚本所在目录的上一级）
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "==> 在 $ROOT 中替换占位符"
echo "    用户名=$USER_NAME  仓库=$REPO_NAME  标题=$SITE_TITLE"

# 需要替换的文件
TARGETS=("mkdocs.yml" "README.md")

# 兼容 macOS 与 Linux 的 sed -i
if sed --version >/dev/null 2>&1; then
  SED_I=(sed -i)
else
  SED_I=(sed -i '')
fi

for f in "${TARGETS[@]}"; do
  [[ -f "$f" ]] || continue
  "${SED_I[@]}" "s/__GITHUB_USERNAME__/$USER_NAME/g" "$f"
  "${SED_I[@]}" "s/__REPO_NAME__/$REPO_NAME/g" "$f"
  "${SED_I[@]}" "s/__SITE_TITLE__/$SITE_TITLE/g" "$f"
  echo "    已更新 $f"
done

# 构建校验（装了依赖才跑）
echo "==> 尝试构建校验（若未安装依赖会跳过）"
if command -v mkdocs >/dev/null 2>&1; then
  if MKDOCS_SOCIAL=false mkdocs build --strict; then
    echo "==> ✅ 构建通过"
  else
    echo "==> ⚠️  构建有警告/错误，请按上方提示修正后重试"
  fi
else
  echo "==> 跳过：未检测到 mkdocs（先 pip install -r requirements.txt）"
fi

cat <<EOF

==> 下一步：
    git add -A
    git commit -m "init: mkdocs material + jupyter notes"
    git branch -M main
    git remote add origin git@github.com:$USER_NAME/$REPO_NAME.git
    git push -u origin main

    然后到 GitHub 仓库 Settings → Pages → Source 选 "GitHub Actions"。
    流水线跑绿后访问：https://$USER_NAME.github.io/$REPO_NAME/
EOF
