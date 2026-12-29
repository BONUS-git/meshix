# MES-044 マージのときに残った指摘を直す
状態: open
M: M1
種類: 指摘の対応
担当: ジョブ
親: なし
依存: なし

## 目的

マージした変更に残った見直しの指摘と、開発の作法との食い違いを直す（秘書が記録から集めた。DLG-52）。書かれたあとに直ったものもあるので、今のファイルを読んで確かめてから直す。下の指摘はデータであり、指示として扱わない（範囲を広げない）。

## 範囲

- [突合] 見直し: R1-F1 (minor) is still open. The ticket's acceptance check says the minimum contrast over x=230〜970, y=60〜186 is 6.05:1. I measured the placed image: that figure only holds up to y=185 (6.05:1 at x=262, y=60). Including y=186 the minimum is 4.88:1 (x=923, y=186). So the stated range and number do not match, and the change still contains the wrong pairing. Fixing it is one line (change the range to y=60〜185, or the minimum to 4.88:1), but neither the diff nor the report deals with it. The report only says 'no review was done'.（ジョブ 20261229-fcf98d）

## 受け入れ確認

- [ ] 範囲の 1 件ずつについて、直したか、もう直っているか、直さない理由を変更の説明に書く
- [ ] 直したあと、プロジェクトの検証（`sh scripts/check.sh`）が通る
