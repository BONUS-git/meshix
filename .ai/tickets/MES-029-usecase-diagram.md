# MES-029 Mermaid のユースケース図を書く
状態: done
M: M1
種類: 地図と図

## 目的

目標 g-a26d137d の条件 5 のうちユースケース図を書く。マスターが確かめた `.ai/mvp.md` の中心の体験と M1 の機能 F-01〜F-07 から、
アクター（利用者・協力する相手・相棒）とユースケースを Mermaid の図 1 枚にする。コンポーネント図は MES-036 で `.ai/diagrams/component.md` に書く。

## 範囲

- `.ai/diagrams/usecase.md` を 1 図 1 ファイルで作る。頭に `- FR:`・`- ADR:`・`- 確かめた M: M1` の 3 行を置く。
  requirements.md がまだないので、FR の行には mvp.md の F-NN を書く [assumed]
- ADR の行は、図の中身に関わる 0001（制限）・0002（1 人のときの相棒の手番）・0003（同梱のレシピ）。MES-028 の ADR は参照しない
- mvp.md §3 で入れないとした機能（対戦型・推測による追加質問・食事記録など）は図に入れない
- 地図 `.ai/INDEX.md` に図とこのチケットの 2 行だけを足す
- `scripts/check.sh` に、図の mermaid のブロックの数・頭の 3 行・F-NN の出現・地図の行の点検を足す
- 変えない: `.ai/mvp.md`・`.ai/brief-map.md`・`.ai/design/`・`.ai/adr/`・`.ai/status.md`

## 受け入れ確認

- [x] `.ai/diagrams/usecase.md` に ```mermaid のブロックが 1 つあり、F-01〜F-07 のそれぞれがユースケースとして図に現れている
- [x] 同じファイルに `- FR:`・`- ADR:`・`- 確かめた M: M1` の 3 行がある
- [x] `.ai/INDEX.md` に `.ai/diagrams/usecase.md` の行がある
- [x] `sh scripts/check.sh` が通る
