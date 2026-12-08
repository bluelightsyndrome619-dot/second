# MediKataru LP — Claude Code 向けルール

## 公開
- `main` ブランチの内容が GitHub Pages（https://bluelightsyndrome619-dot.github.io/second/）にそのまま公開される。
- ユーザーはコードを手作業で編集しない。すべての修正は Claude Code が行う。

## CSS / JS のキャッシュ対策（必須）
- `index.html` は `styles.css?v=<ハッシュ>` / `script.js?v=<ハッシュ>` の形で読み込んでいる。
  GitHub Pages は CSS/JS を最大10分ブラウザに保存させるため、版番号が古いままだと
  「新しいHTML＋古いJS」の組み合わせになり、表示が崩れる（過去に本文が全部消えた事例あり）。
- 版番号は `scripts/bump-assets.sh` が各ファイルの中身から自動計算して書き換える。
  `.claude/settings.json` のフックでファイル編集のたびに自動実行される。
- コミット前に必ず `scripts/bump-assets.sh` を実行し、`index.html` の差分も一緒にコミットすること。

## 表示の安全策（壊さないこと）
- `.reveal` 要素を透明にするのは `html.js` が付いている時だけ（`styles.css`）。
- `script.js` 冒頭で `html` に `js` クラスを付け、エラー発生時は全 `.reveal` を表示する。
  この2点を消すと、JSエラー時に本文が真っ白になる。

## 変更後の確認
- Playwright でPC幅（1280px）とスマホ幅（390px）を開き、JSエラーがないこと・最後までスクロールして全 `.reveal` が表示されることを確認する。
- `main` へ反映後は GitHub Actions の「pages build and deployment」の成功と、公開URLの表示を確認する。
