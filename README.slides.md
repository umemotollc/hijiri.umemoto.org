---
# Feel free to add content and custom Front Matter to this file.
# To modify the layout, see https://jekyllrb.com/docs/themes/#overriding-theme-defaults
author: Hijiri UMEMOTO
layout: post
title: スライドの作り方メモ
---

# スライドの作り方メモ

## サンプル

* [2026-03-01 wikimedia25（ソース）](https://www.google.com/search?q=./_slides_src/2026-03-01-wikimedia25.md)
* [2026-03-01 wikimedia25（HTMLスライド）](https://hijiri.umemoto.org/slides/2026-03-01-wikimedia25.html)
* [2026-03-01 wikimedia25（PDFスライド）](https://hijiri.umemoto.org/slides/2026-03-01-wikimedia25.pdf)

## スライドのビルド

1. Marp CLIをインストールする（初回のみ）: `npm install -g @marp-team/marp-cli`
2. `_slides_src/` 配下の全Markdownから、HTMLとPDFを生成する:

```bash
./scripts/build_slides.sh
```

個別のファイルだけを生成する場合は、次のコマンドを使います。

```bash
marp --html --allow-local-files -o ./slides/2026-03-01-wikimedia25.html ./_slides_src/2026-03-01-wikimedia25.md
marp --pdf --allow-local-files -o ./slides/2026-03-01-wikimedia25.pdf ./_slides_src/2026-03-01-wikimedia25.md
```

生成物は `slides/` 配下に配置されます。HTMLとPDFの両方が生成されます。

## コミットとプッシュ

### 推奨（ソースのみをコミット）

`slides/` 配下のHTMLとPDFはGitHub Pagesのデプロイ時に生成されるため、ソースとアセットのみをコミットすれば十分です。生成されたファイルはPagesアーティファクトに含まれるため、コミットする必要はありません。

```bash
git status -sb
git add _slides_src/ assets/
git commit -m "Update slide source"
git push
```

### ローカルでHTMLまたはPDFを生成した場合（任意）

`slides/` をローカルで生成し、それをコミットしたい場合は、`slides/` が無視（ignore）設定になっているため、強制追加（`-f`）する必要があります。

```bash
git status -sb
git add _slides_src/ assets/ -f slides/2026-03-01-wikimedia25.html
git add -f slides/2026-03-01-wikimedia25.pdf
git commit -m "Update slides"
git push
```
