#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────────────
#  플레이스홀더(https://__PAGES_BASE__/)를 GitHub Pages 주소로 한 번에 바꾸는 스크립트
#
#  사용법:
#    bash apply_base.sh <깃허브아이디> <저장소이름>
#  예:
#    bash apply_base.sh choieunseog10 gwaneum-qr-pages
#  → https://__PAGES_BASE__/  가  https://choieunseog10.github.io/gwaneum-qr-pages/  로 바뀝니다.
# ─────────────────────────────────────────────────────────────────────────────
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "사용법: bash $0 <깃허브아이디> <저장소이름>" >&2
  exit 1
fi

GH_USER="$1"
GH_REPO="$2"
DIR="$(cd "$(dirname "$0")" && pwd)"
BASE="https://${GH_USER}.github.io/${GH_REPO}/"

# 아이디·저장소 이름에 쓸 수 없는 문자(공백·/ 등)가 들어 있으면 멈춤
case "$GH_USER$GH_REPO" in
  *[[:space:]/]*|*__*) echo "아이디/저장소 이름에 공백이나 '/' 는 넣을 수 없습니다: $GH_USER / $GH_REPO" >&2; exit 1;;
esac

count=0
while IFS= read -r -d '' f; do
  if grep -q 'https://__PAGES_BASE__/' "$f"; then
    sed -i.bak "s#https://__PAGES_BASE__/#${BASE}#g" "$f"
    rm -f "$f.bak"
    count=$((count + 1))
    echo "치환: $f"
  fi
done < <(find "$DIR" -name '*.html' -type f -print0)

echo "──────────────────────────────────────────────"
echo "바꾼 주소: https://__PAGES_BASE__/  →  ${BASE}"
echo "치환한 HTML 파일: ${count}개"

if grep -rn '__PAGES_BASE__' "$DIR" --include='*.html' >/dev/null 2>&1; then
  echo "⚠ 아직 남은 플레이스홀더가 있습니다:"
  grep -rn '__PAGES_BASE__' "$DIR" --include='*.html'
  exit 1
else
  echo "남은 플레이스홀더: 0건 (확인 완료)"
fi
