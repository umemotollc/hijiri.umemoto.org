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

## スライドのビルド

1. Marp CLIをインストールする（初回のみ）: `npm install -g @marp-team/marp-cli`
2. HTMLを出力する: `marp ./_slides_src/2026-03-01-wikimedia25.md -o ./slides/2026-03-01-wikimedia25.html`

## コミットとプッシュ

### 推奨（ソースのみをコミット）

`slides/` 配下のHTMLはGitHub Pagesのデプロイ時に生成されるため、ソースとアセットのみをコミットすれば十分です。生成されたファイルはPagesアーティファクトに含まれるため、コミットする必要はありません。

```bash
git status -sb
git add _slides_src/ assets/
git commit -m "Update slide source"
git push
```

### ローカルでHTMLを生成した場合（任意）

`slides/` をローカルで生成し、それをコミットしたい場合は、`slides/` が無視（ignore）設定になっているため、強制追加（`-f`）する必要があります。

```bash
git status -sb
git add _slides_src/ assets/ -f slides/2026-03-01-wikimedia25.html
git commit -m "Update slides"
git push
```