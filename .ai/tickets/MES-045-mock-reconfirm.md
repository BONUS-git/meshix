# MES-045 G-019 変わったモックをコンソールで確かめ直す
状態: open
M: M1
種類: 実機の確認
担当: マスター
親: なし
依存: なし

## 目的

マスターが確かめたあと、2026-12-29 に `.ai/design/mock/` が変わり、デザインの確認が外れた（`.ai/gaps.md` の G-019）。これが目標 g-a26d137d の条件 3（と、それを前提にする条件 4）を止めている。変わったファイル:

- 足した画像（`.ai/design/mock/master-images/`）: `20261229-0240f8fa-01.png`・`20261229-b0e1da3c-01.png`・`20261229-bbe574b1-01.png`・`20261229-22386c22-01.jpg`・`20261229-c319477b-01.jpg`・`20261229-1f294c90-01.jpg`・`20261229-1a5fea46-01.png`・`20261229-732dd7b7-01.png`（MES-001〜006・MES-033・MES-034 で返された画像）
- 参照先を変えたファイル（`.ai/design/mock/c-hoshiakari/`）: `style.css`・`index.html`・`battle.html`・`recipe.html`・`hatch.html`・`partner.html`・`diagnosis.html`

## 範囲

- マスターがコンソールで案 C（`.ai/design/mock/c-hoshiakari/`）を開いて確かめることだけ
- モック・`.ai/design/notes.md` は変えない
- G-018（制限の画面への入口）のモックの直しは、この確かめ直しに入れない。直したあとで、もう一度確かめ直しが要る

## 受け入れ確認

- [ ] 秘書の記録でモックの確認が付いている
- [ ] `.ai/gaps.md` の G-019 の行の理由の末尾に「残りはない（MES-045）」がある
