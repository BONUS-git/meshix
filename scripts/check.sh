#!/bin/sh
# このレポジトリの確認の入り口（SEC-056）。秘書の変更のジョブは、これが通らないとマージに進めない。
# ネットワークなしで動くこと。コードとテストが増えたら、ここから動かす。
set -eu
cd "$(dirname "$0")/.."

test -s .ai/brief.md
test -s LICENSE
for f in .ai/*.md .ai/adr/*.md .ai/reviews/*.md; do
    [ -e "$f" ] || continue
    test -s "$f" || { echo "空の文書: $f" >&2; exit 1; }
done
# ブリーフの見出しと brief-map の対応（MES-008）
map=.ai/brief-map.md
test -s "$map" || { echo "brief-map がない: $map" >&2; exit 1; }
rows=$(awk -F'|' '/^\|/ {
    h=$2; v=$3; r=$4
    gsub(/^[ ]+|[ ]+$/, "", h); gsub(/^[ ]+|[ ]+$/, "", v); gsub(/^[ ]+|[ ]+$/, "", r)
    if (h == "ブリーフの見出し" || h ~ /^-+$/) next
    print h "\t" v "\t" r
}' "$map")
fids=$(grep -oE '^### F-[0-9]{2}' .ai/mvp.md | sed 's/^### //')
printf '%s\n' "$rows" | awk -F'\t' '$1 ~ /^#/' | grep -q . && { echo "brief-map: 1 列目に # の記号がある" >&2; exit 1; }
hn=$(grep -cE '^#{1,4} ' .ai/brief.md)
rn=$(printf '%s\n' "$rows" | grep -c .)
[ "$hn" -eq "$rn" ] || { echo "brief-map: 見出し $hn 個に対し表の行が $rn 行" >&2; exit 1; }
grep -E '^#{1,4} ' .ai/brief.md | sed -E 's/^#{1,4} //' | while IFS= read -r h; do
    n=$(printf '%s\n' "$rows" | awk -F'\t' -v h="$h" '$1 == h' | wc -l | tr -d ' ')
    [ "$n" -eq 1 ] || { echo "brief-map: 見出し「$h」の行が $n 行" >&2; exit 1; }
done
printf '%s\n' "$rows" | while IFS="$(printf '\t')" read -r h v r; do
    if [ "$v" = "入れない" ]; then
        [ -n "$r" ] || { echo "brief-map: 「$h」の入れない理由が空" >&2; exit 1; }
    else
        printf '%s\n' "$fids" | grep -qx -- "$v" || { echo "brief-map: 「$h」の 2 列目「$v」が mvp.md にない" >&2; exit 1; }
    fi
done
for f in $fids; do
    printf '%s\n' "$rows" | awk -F'\t' -v f="$f" '$2 == f' | grep -q . || { echo "brief-map: $f が 2 列目にない" >&2; exit 1; }
done
for p in .ai/brief-map.md .ai/tickets/MES-008-brief-map.md .ai/tickets/MES-026-brief-map-subsections.md .ai/tickets/MES-027-brief-map-align.md; do
    grep -qF "\`$p\`" .ai/INDEX.md || { echo "INDEX に $p の行がない" >&2; exit 1; }
done
# gaps の G の番号が重ならない（MES-027）
dup=$(grep -oE '^\| G-[0-9]+' .ai/gaps.md | sort | uniq -d)
[ -z "$dup" ] || { echo "gaps: G の番号が重なる: $dup" >&2; exit 1; }
# ユースケース図（MES-029）
uc=.ai/diagrams/usecase.md
test -s "$uc" || { echo "図がない: $uc" >&2; exit 1; }
n=$(grep -c '^```mermaid' "$uc" || true)
[ "$n" -eq 1 ] || { echo "usecase: mermaid のブロックが $n 個" >&2; exit 1; }
for l in '^- FR: F-' '^- ADR: ' '^- 確かめた M: M1$'; do
    grep -q -- "$l" "$uc" || { echo "usecase: 「$l」の行がない" >&2; exit 1; }
done
body=$(awk '/^```mermaid/ {f=1; next} f && /^```/ {f=0} f' "$uc")
for f in $fids; do
    printf '%s\n' "$body" | grep -qF -- "$f" || { echo "usecase: $f が図にない" >&2; exit 1; }
done
for p in .ai/diagrams/usecase.md .ai/tickets/MES-029-usecase-diagram.md; do
    grep -qF "\`$p\`" .ai/INDEX.md || { echo "INDEX に $p の行がない" >&2; exit 1; }
done
echo "check: ok"
