#!/usr/bin/env bash
# 渲染双语网站到 docs/（zh → docs/zh，en → docs/en）
# 用法：在 Git Bash 中运行  ./render.sh
set -e

# Quarto 可执行文件位置（免安装解压到 D:/Quarto）
QUARTO="${QUARTO:-D:/Quarto/bin/quarto.exe}"

# 关键：你的 Windows 用户名含中文（华为），Quarto 在中文临时目录下会编码报错，
# 因此把临时目录重定向到纯英文路径，并指定系统代码页。
export TMP="D:/temp"
export TEMP="D:/temp"
export TMPDIR="D:/temp"
export QUARTO_WIN_CODEPAGE=936

mkdir -p "D:/temp"

cd "$(dirname "$0")"

# 同步设计资源到各语言目录（Quarto 只复制项目目录内的文件）
mkdir -p zh/styles en/styles zh/images en/images
cp styles/custom.css zh/styles/custom.css
cp styles/custom.css en/styles/custom.css
cp images/avatar.jpg zh/images/avatar.jpg
cp images/avatar.jpg en/images/avatar.jpg

echo "==> 渲染中文站 (docs/zh)"
(cd zh && "$QUARTO" render)

echo "==> 渲染英文站 (docs/en)"
(cd en && "$QUARTO" render)

echo ""
echo "完成：docs/zh 与 docs/en 已更新。"
