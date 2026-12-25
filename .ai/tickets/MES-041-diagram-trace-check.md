# MES-041 check.sh で各図の FR・ADR・確かめた M の行を点検する
状態: done
M: M1
種類: 基盤構築
担当: ジョブ

## 目的

目標 g-a26d137d の条件 5。`.ai/diagrams/` のユースケース図とコンポーネント図に、対応する FR・ADR・確かめた M の欄があることを、
`scripts/check.sh` の点検で示せるようにする。今はユースケース図だけを点検し（MES-029）、コンポーネント図はこの点検の外にある。

## 範囲

- `scripts/check.sh` に、`.ai/diagrams/` の下の各 `.md` について次を確かめる点検を足す。欠けていればファイル名と欠けた欄を出して失敗する。
  - `- FR: FR-` で始まる行が 1 つ以上ある
  - `- ADR: ` に 4 桁の番号が続く行が 1 つ以上ある
  - `- 確かめた M: M` に数字が続く行が 1 つ以上ある
  - ```mermaid のブロックが 1 つ以上ある
- 今のユースケース図の点検（MES-029）の `'^- FR: F-'` の形は、新しい点検の `- FR: FR-` と食い違う。同じ変更でそろえる
  （`F-NN` が図の中にあることの点検は残す）[assumed]。
- 点検で図に欠けが見つかれば、同じ変更でその図を直す（`.ai/diagrams/usecase.md`・`.ai/diagrams/component.md`）。
  - FR の行は今 `- FR: F-01, …` で、`- FR: FR-` を満たさない。`.ai/requirements.md` の M1 の FR-NNN のうち、図が受けるものの番号に書き直す。
    FR-NNN の番号を作り出さない（下の「依存」）。
  - ADR の番号は `.ai/adr/` にあるものだけを書く（今は 0001〜0004）。
- 食い違う文書を同じ変更で直す（例: `.ai/README.md` の `diagrams/` の行、`.ai/INDEX.md` の図の行）。done のチケットの記録は変えない。
  `standards/` は変えず、食い違いがあれば変更の説明に書く。
- check.sh の命令を変えるので、マスターの承認を待つ（CLAUDE.md の「確かめを足す」）。
- 変えない: `standards/`・`.github/`・`.ai/mvp.md`・`.ai/adr/`・図の mermaid の中身。

## 依存

- 前に要るもの MES-042（`.ai/requirements.md` に M1 の FR-NNN を置く）が done であること（今はファイルがなく、FR-NNN はない）

## 受け入れ確認

- [ ] `scripts/check.sh` に、`.ai/diagrams/*.md` の各ファイルで `- FR:`・`- ADR:`・`- 確かめた M:` の行と ```mermaid のブロックを確かめる点検がある
- [ ] `.ai/diagrams/usecase.md` と `.ai/diagrams/component.md` のそれぞれに、`- FR: FR-` の行、`- ADR: ` に `.ai/adr/` にある 4 桁の番号が続く行、`- 確かめた M: M1` の行がある
- [ ] いずれかの図から `- ADR:` の行を消すと `sh scripts/check.sh` が失敗する（手で確かめた結果を変更の説明に書く）
- [ ] `sh scripts/check.sh` が通る

## 取り下げ

取り下げ: 秘書（やり方を変えても 1 回の変更で進まなかった）。済んではいない。同じやり方で作り直さない（AUT-106）。
開き直すときは、この節を消す。
