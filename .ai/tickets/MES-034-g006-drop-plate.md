# MES-034 画像の依頼（G-006）: 「外す」の板を白い文字に対して 4.5:1 の濃さで作り直す
状態: done
M: M1
種類: 画像の依頼
担当: マスター
置く場所: `.ai/design/mock/master-images/20261229-1a5fea46-01.png`

## 目的

gaps の G-006 のとおり、MES-022 の「外す」の板は、白い文字が重なる上半分（元の画像の y=75〜105）で白との差が 4.16〜4.33:1 と 4.5:1 に届かない。G-005（MES-033）と同じ形で、全面で 4.5:1 を満たす濃さで作り直す。出どころは評価 E-008 と `.ai/reviews/0001-phase-evaluation-2026-12-18.md` の R-001（MES-030）。

## 使う所

案 C の「外す」ボタン（`.btn.drop`）の地。`.btn.drop` の `border-image` が置く場所の画像を相対のパス `../master-images/20261229-1a5fea46-01.png` で指す（9 分割は MES-022 と同じ上下 40px・左右 230px）。
大きさ 1200×240（5:1）。背景は透過。文字は入れない（白い文字を CSS で重ねる）。
テラコッタ（`#A84E30` より濃い側）の艶のあるガラスの板で、金の細い縁取り。両端の飾りは左右それぞれ 120px の中に収める。中央は横に伸ばしても崩れない無地。
ハイライトは上半分にも置くが、白い文字が重なる範囲では白との差が 4.5:1 を下回らない濃さに抑える。
MES-033 と形・大きさ・光をそろえ、色だけを変える。MES-016〜020・021・023 とも、金の色味・光の向き（左上）をそろえる。

## プロンプト

```
Wide horizontal glossy deep terracotta glass button plate (base color around #8F3F25, no area lighter than #A84E30) with a thin polished gold border, nine-slice friendly, decorative ends within 120px of each end, plain stretch-safe center, soft restrained highlight only along the very top edge so that white text placed over the plate keeps a contrast ratio of at least 4.5:1 everywhere, blank (no text), 1200x240, 5:1 aspect ratio, transparent background.
Game UI asset, ornate antique temple style: polished ivory marble with soft gray and gold veins, carved polished gold trim, soft light from the top-left, gentle soft shadow, painterly game-art rendering with fine detail, not a photograph, no text, no logo.
```

## 説明

「外す」ボタンのテラコッタのガラスの板の作り直し。意味の割り当て（テラコッタ＝外す）は notes.md §2 のとおり。背景は透過の PNG。
返す画像は上の「置く場所」に置く（秘書が置いて閉じる）。モックの画像を差し替えるので、マスターの確かめ直しが要る（G-005 と同じ変更にまとめる）。

## 依存

- なし（すぐ着手できる）
- 次にマスターの確認が要る変更（モックと mvp.md を確かめ直す変更）の側が、このチケットを前に要るものとして、done になってから出す（gaps の G-006 の行）
- M1 の達成の確認の前には回さない（gaps の G-006 の行のとおり）

## 受け入れ確認

- [x] マスターが生成した画像を `.ai/design/mock/master-images/20261229-1a5fea46-01.png` に置いた
- [x] 白い文字が重なる範囲のすべてで、画像と白との差が 4.5:1 以上である（中央 x=300〜900・y=58〜196 で 5.8:1 以上。最小 5.82:1）
- [x] `style.css` の `.btn.drop` が、この画像を相対のパス `../master-images/20261229-1a5fea46-01.png` で 9 分割（上下 40px・左右 230px）で指し、text-shadow なし（`none`）で白い文字が読める
