# MES-036 R-010 残りの条件のコンポーネント図にチケットがない
状態: open
M: M1
種類: 指摘の対応
担当: ジョブ

## 目的

段階の達成の条件で残っているのは、コンポーネント図だけである。前提の ADR-0004 は採用済みで、その「影響」の節は「コンポーネント図はこの 4 部品を写す（配信は載せない）」と書いている。出どころは評価 E-015 と `.ai/reviews/0002-phase-evaluation-2026-12-25.md` の R-010。

## 範囲

- `.ai/diagrams/component.md` を作る。Mermaid のブロックは 1 つ。
  - 節点は ADR-0004 の 4 部品（画面・規則・保存・同梱データ）。
  - 矢印は「画面 → 規則」「画面 → 保存」「画面 → 同梱データ」の 3 本だけ。配信は載せない。
  - usecase.md と同じく、`- FR: F-01, F-02, F-03, F-04, F-05, F-06, F-07`・`- ADR: 0001, 0002, 0003, 0004`・`- 確かめた M: M1` の 3 行を置く。
- `.ai/INDEX.md` に 2 行を足す。図の行（図の列に component.md、文書の列に ADR-0004 の決定の節）と、このチケットの行。
- 確かめは `scripts/checks/component-diagram.sh` として足す。中身は、図のファイルがあること・mermaid が 1 個・3 行の欄・4 部品の名前・「配信」がないこと・INDEX の行。`scripts/checks/` のファイルをすべて動かす行が `scripts/check.sh` になければ、最初の 1 回だけ足す（足すだけなら承認は要らない）。
- 変えない: ADR-0004・`.ai/mvp.md`・`.ai/design/`・`.ai/status.md`・usecase.md

## 依存

- なし（ADR-0004 は採用済み）

## 受け入れ確認

- [ ] `.ai/diagrams/component.md` があり、mermaid のブロックが 1 個である
- [ ] 図に 4 つの節点があり、矢印は画面から他の 3 つへの 3 本だけで、「配信」の語がない
- [ ] `- FR:`・`- ADR:`・`- 確かめた M:` の 3 行がある
- [ ] INDEX に `.ai/diagrams/component.md` と `.ai/tickets/MES-036-component-diagram.md` の行がある
- [ ] `scripts/checks/component-diagram.sh` が `sh scripts/check.sh` から動き、通る
