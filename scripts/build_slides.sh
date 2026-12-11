#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v marp >/dev/null 2>&1; then
  echo "Error: marp not found. Install with: npm install -g @marp-team/marp-cli" >&2
  exit 1
fi

mkdir -p "$root_dir/slides"

for input_file in "$root_dir"/_slides_src/*.md; do
  [ -f "$input_file" ] || continue

  filename="$(basename "$input_file" .md)"
  html_output="$root_dir/slides/$filename.html"
  pdf_output="$root_dir/slides/$filename.pdf"

  marp --html --allow-local-files --output "$html_output" "$input_file"
  marp --pdf --allow-local-files --output "$pdf_output" "$input_file"

  echo "Generated: $html_output"
  echo "Generated: $pdf_output"
done
