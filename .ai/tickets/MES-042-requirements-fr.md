# MES-042 M1 の FR を requirements.md に置く
状態: open
M: M1
種類: 基盤構築
担当: ジョブ

## 目的

`.ai/requirements.md` を作り、M1 の FR-NNN を置く。`.ai/allocation.md` の M1 の要件（REQ-NNN）をすべて受け、
各 FR に `- 要件: REQ-NNN` の行を書く。図（`.ai/diagrams/`）が FR-NNN を指せるようにする（MES-041 の前に要る）。

## 範囲

- `.ai/requirements.md` を新しく作る。FR-NNN の番号は、今の図の F-01〜F-07（`.ai/mvp.md`）との対応を各 FR に書く [assumed]。
- 答えか仕様の見直しを待つ REQ（REQ-131・REQ-139・REQ-178）は、まだ作らない。
- 地図 `.ai/INDEX.md` に `.ai/requirements.md` の行を足す。
- 変えない: `standards/`・`.github/`・`.ai/mvp.md`・`.ai/adr/`・`.ai/allocation.md`。

## 依存

- なし

## 受け入れ確認

- [ ] `.ai/requirements.md` があり、M1 の要件（待つ 3 件を除く）の REQ-NNN が、いずれかの FR の `- 要件: REQ-NNN` の行に書かれている
- [ ] 各 FR に、対応する F-NN が書かれている
- [ ] `sh scripts/check.sh` が通る
