#!/usr/bin/env bash
set -euo pipefail

input="${1:-hohhot.md}"
output="${2:-${input%.md}.pdf}"

if ! command -v pandoc >/dev/null 2>&1; then
  echo "pandoc not found. Install with: brew install pandoc" >&2
  exit 1
fi

if [[ ! -f "$input" ]]; then
  echo "Input not found: $input" >&2
  exit 1
fi

# 修改了这里：增加了字体设置
# -V mainfont="PingFang SC"  设置主字体（用于英文/数字）
# -V CJKmainfont="PingFang SC" 设置中文字体（自动调用 xeCJK 包）
pandoc "$input" -o "$output" \
    --pdf-engine=xelatex \
    -V mainfont="PingFang SC" \
    -V CJKmainfont="PingFang SC" \
    -V geometry:margin=1in

echo "Wrote $output"