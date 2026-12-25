# MES-040 ユースケース図とコンポーネント図に FR・ADR・確かめた M の欄をそろえる
状態: done
M: M1
種類: 地図と図
担当: ジョブ

## 目的

目標 g-a26d137d の条件 5。各図の頭に、図が受ける FR・前提の ADR・確かめた M をそろえて置く。
要求仕様（FR-NNN）はまだないので、FR の欄はそのことと、図が扱う `.ai/mvp.md` の F-01〜F-07 を書く [assumed]。

## 範囲

- `.ai/diagrams/usecase.md`・`.ai/diagrams/component.md` の ```mermaid ブロックの前に、`- FR: F-…`・`- ADR: …`・`- 確かめた M: M1` の 3 行を置く。
  - FR: `F-01, …, F-07` で始め、FR-NNN がまだないことを括弧で書く（`scripts/check.sh` が `- FR: F-` で始まる行を求める）。
  - ADR: ユースケース図は 0001・0002・0003、コンポーネント図は 0001・0002・0003・0004（図の中で参照する ADR）。
- `.ai/INDEX.md` にこのチケットの行を 1 行足す。
- 変えない: `scripts/check.sh`・`standards/`・`.github/`・`.ai/mvp.md`・`.ai/adr/`・図の mermaid の中身。FR-NNN を作らない。

## 依存

- なし

## 受け入れ確認

- [x] `.ai/diagrams/usecase.md` と `.ai/diagrams/component.md` のそれぞれに `- FR:`・`- ADR:`・`- 確かめた M: M1` で始まる行があり、```mermaid ブロックがある
- [x] 各図の `- ADR:` の行の番号が `.ai/adr/` にある ADR のファイル名の番号である
- [x] `.ai/INDEX.md` に `.ai/tickets/MES-040-diagram-trace-fields.md` の行がある
- [x] `sh scripts/check.sh` が通る
- [x] `scripts/check.sh` と `standards/` に差分がない
