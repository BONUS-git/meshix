# MES-043 K-001 ユースケース図に利用者と協力する相手から制限の登録・解除への線を足す
状態: done
M: M1
種類: 決定
担当: ジョブ

## 目的

K-001・R-002・ADR-0001。診断のあとも本人が制限を登録・解除できる経路を、図と FR-003 に置く。
今の図では R に届く線が F-02 の「含む」だけで、診断のあとに制限を解除する・足す経路がなかった（安全にかかわる）。

## 範囲

- `.ai/diagrams/usecase.md` の mermaid と「読み方」、`.ai/requirements.md` の FR-003、`.ai/INDEX.md` にこのチケットの行を足す。
- 変えない: `scripts/check.sh`・コード・`.ai/status.md`・`.ai/triage.md`・`.ai/mvp.md`・`.ai/design/mock/`・`.ai/adr/`
- どの画面から制限の画面に入るかは、設計（詳細）で決める。入口をモックと notes.md に置く作業は G-018 が持つ（モックの確かめ直しは次にマスターの確認が要る変更とまとめる）。

## 依存

なし

## 受け入れ確認

- [x] `.ai/diagrams/usecase.md` の mermaid に、`U1 -->` で R へ向かう行と `U2 -->` で R へ向かう行がある
- [x] 同じ mermaid に `F02 -.->|"含む"| R` の行が残っている
- [x] 「読み方」に、制限は診断の中の入口からも、診断のあとにも、本人が自分の分だけ登録・解除できると書かれている
- [x] `.ai/requirements.md` の FR-003 の仕様に、診断のあとも制限の画面へ進めることが書かれている。受け入れ条件に、診断のあとに制限を登録・解除できることが書かれている
- [x] `.ai/INDEX.md` に `.ai/tickets/MES-043-usecase-restriction-path.md` の行がある
- [x] `.ai/gaps.md` に G-018（M1・暫定）があり、診断のあとの制限の画面への入口をモックと notes.md に置くことを受けている
- [x] `sh scripts/check.sh` が通る
- [x] `.ai/mvp.md`・`.ai/triage.md`・`.ai/status.md`・`scripts/check.sh` に差分がない
