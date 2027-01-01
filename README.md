# 대구 시범 가게 3곳 — 독립 웹(QR 안내) 페이지

카톡·SNS에 링크를 붙여도 **`Pickle`** 대신 **가게 이름 + 대표 실사 사진 + 한 줄 설명**이 뜨도록 만든
정적(GitHub Pages) 웹 페이지 폴더입니다. 별도 서버·프로그램 없이 HTML/이미지/음성 파일만으로 동작합니다.

## ✅ 배포 현황 (2026-12-26 1·2호 배포 · 2026-12-28 3호 배포)

| 항목 | 값 |
|---|---|
| GitHub 저장소 | `ch8563kces-art/-` (공개) — https://github.com/ch8563kces-art/- |
| 배포 기준 주소 | `https://ch8563kces-art.github.io/-/` |
| 허브 | https://ch8563kces-art.github.io/-/ |
| 남지향어횟집 | https://ch8563kces-art.github.io/-/namji/ |
| 여기가 참 뒷고기 | https://ch8563kces-art.github.io/-/dwitgogi/ |
| 원조 고향맛 뚝배기 (3호 · 태전동) | https://ch8563kces-art.github.io/-/gohyang/ |

- GitHub Pages: **`gh-pages` 브랜치 `/ (root)`** 에서 배포 중(같은 내용이 `main` 에도 있음), `.nojekyll` 포함.
  연결된 GitHub 토큰이 Pages API 활성화(`POST .../pages`)는 403 으로 거부해, `gh-pages` 브랜치를 올리는 방식으로 자동 활성화했습니다.
- HTML 안의 `og:url` · `og:image` · `canonical` 은 이미 위 실제 주소로 치환되어 있습니다(`__PAGES_BASE__` 남은 것 0건).
- 저장소 이름은 계정에 이미 있던 빈 공개 저장소 `-` 를 그대로 사용했습니다(연결된 토큰에 저장소 이름 변경 권한이 없어 `gwaneum-qr` 로 바꾸지 못함).
  나중에 새 저장소(예: `gwaneum-qr`)로 옮기면 주소가 `https://<아이디>.github.io/<저장소>/` 로 바뀌므로,
  아래 "옮길 때" 명령으로 주소만 한 번에 바꾸면 됩니다.

## 폴더 구조

```
web_qr_pages/
├── index.html                 # 대구 관음동 동네 맛집 안내 (허브, og:title: 대구 관음동 동네 맛집 안내)
├── namji/                     # 2호 남지향어횟집 — 대구 북구 관음동로 39 · 053-326-3700
│   ├── index.html             # <title> 남지향어횟집 — 대구 관음동 문화의 거리
│   ├── og_namji.jpg           # 1200×630 대표 실사 사진 (exterior.jpg 간판 부분에서 만든 것)
│   └── (실사 사진 · intro_voice.mp3 · calligraphy_jeongseong.png · seal.png)
├── dwitgogi/                  # 1호 여기가 참 뒷고기 — 대구 북구 관음동로 73 · 010-3444-8537
│   ├── index.html             # <title> 여기가 참 뒷고기 — 대구 관음동
│   ├── og_dwitgogi.jpg        # 1200×630 대표 실사 사진 (sign.jpg 노란 간판에서 만든 것)
│   └── (실사 사진 · intro.mp3 · hangyeol.png · seal.png)
├── gohyang/                   # 3호 원조 고향맛 뚝배기 — 대구 북구 칠곡중앙대로77길 6-11, 1층 · 010-3353-7774
│   ├── index.html             # <title> 원조 고향맛 뚝배기 — 대구 태전동
│   ├── og_gohyang.jpg         # 1200×630 대표 실사 사진 (우거지뼈찜 사진 크롭)
│   ├── food_urgeoji.jpg / food_osam.jpg / food_dubu.jpg   # 대표 음식 3선 실사 사진
│   ├── intro_gohyang.mp3      # 1분 가게 소개 음성 (ko-KR-SunHiNeural, 44초, 80kbps, -14 LUFS)
│   ├── gohyang_shorts.mp4     # 15초 음식 영상 웹용 (720×1280 · H.264 CRF25 · AAC 96k · 15.5초 · 2.67MiB · faststart)
│   ├── gohyang_shorts_poster.jpg  # 영상 포스터 썸네일 (720×1280 · 123KB)
│   └── (간판·외관·홀·메뉴판 실사 사진 · calligraphy_on.png · seal.png)
├── apply_base.sh              # (참고) 플레이스홀더 https://__PAGES_BASE__/ 일괄 치환 스크립트
├── .nojekyll                  # GitHub Pages에서 Jekyll 처리 건너뛰기
└── README.md
```

## 페이지별 제목 · 미리보기 문구 (실제 적용값)

| 페이지 | `<title>` | `og:title` | `og:description` | `og:image` |
|---|---|---|---|---|
| 허브 | 대구 동네 맛집 안내 — 관음동 · 태전동 | 대구 동네 맛집 안내 — 관음동 · 태전동 | 관음동·태전동 시범 가게 3곳 — 여기가 참 뒷고기 · 남지향어횟집 · 원조 고향맛 뚝배기 | `namji/street_photo.jpg` (1400×788 실사) |
| 남지 | 남지향어횟집 — 대구 관음동 문화의 거리 | 남지향어횟집 (대구 관음동) | 향어회·얼큰한 메기매운탕 전문 · 대구 북구 관음동로 39 · 053-326-3700 | `namji/og_namji.jpg` (1200×630 실사) |
| 뒷고기 | 여기가 참 뒷고기 — 대구 관음동 | 여기가 참 뒷고기 (대구 관음동) | 대구 북구 관음동로 73 · 1분 소개, 메뉴, 10초 설문과 리뷰 | `dwitgogi/og_dwitgogi.jpg` (1200×630 실사) |
| 뚝배기 | 원조 고향맛 뚝배기 — 대구 태전동 | 원조 고향맛 뚝배기 \| 대구 태전동 | 우거지뼈찜·오삼불고기·두부조림, 2019년부터 한자리 지킨 집밥 같은 뚝배기 한 상 · 대구 북구 칠곡중앙대로77길 6-11, 1층 · 010-3353-7774 · 오전 10시~오후 10시 | `gohyang/og_gohyang.jpg` (1200×630 실사) |

(`og:image` 는 모두 `https://ch8563kces-art.github.io/-/...` 절대 주소로 들어가 있습니다.)

## 옮길 때 — 주소 한 번에 바꾸기

다른 저장소(예: `gwaneum-qr`)로 옮기면 HTML 3개 안의 주소를 한 줄로 바꿉니다.

```bash
sed -i.bak 's#https://ch8563kces-art\.github\.io/-/#https://<새아이디>.github.io/<새저장소>/#g' web_qr_pages/index.html web_qr_pages/namji/index.html web_qr_pages/dwitgogi/index.html && find web_qr_pages -name '*.bak' -delete
```

처음부터 플레이스홀더(`https://__PAGES_BASE__/`) 상태로 되돌려 쓰려면 아래 스크립트를 씁니다.

```bash
bash web_qr_pages/apply_base.sh <깃허브아이디> <저장소이름>
# 예: bash web_qr_pages/apply_base.sh ch8563kces-art gwaneum-qr
```

치환 후 남은 주소가 없는지 확인:

```bash
grep -rn 'https://__PAGES_BASE__/' web_qr_pages --include='*.html' || echo "남은 플레이스홀더 0건"
```

> `og:image` 는 카카오·페이스북 등이 상대경로를 읽지 못하므로 **반드시 절대 주소**여야 합니다.
> 배포 후 페이지의 "카톡·SNS에 가게 공유하기" 버튼은 지금 열린 실제 주소를 자동으로 쓰므로 주소가 바뀌어도 올바른 주소가 복사됩니다.
> 예전 카톡 미리보기가 남아 있으면 [Kakao 공유 디버거](https://developers.kakao.com/tool/debugger/sharing)에 주소를 넣어 캐시를 다시 읽게 하거나 주소 끝에 `?v=2` 를 붙여 새로 공유해 보세요.

## 이번에 바꾼 것 / 점검한 것

- **2027-01-02 원조 고향맛 뚝배기 「이중 도장판」(상인회 시연 탭) 추가**: 첫 화면 세 번째 버튼을 **`이중 도장판`**(부제 `가게 단골 · 골목 통합 (시연용)`)으로 바꾸고, 열면 위에 탭 2개 — **`가게 단골 10칸`**(기존 도장판·임시 PIN·localStorage `gohyang.stamp.v1` 그대로)과 **`골목 통합 10칸 (상인회)`**(시연용 견본). 골목 통합 탭은 `시연용 견본 · 실제 다점포 운영 시 공용 서버 장부로 연동됩니다` 배지를 달고, 예시 가게 5곳(원조 고향맛 뚝배기·드림당·정곰탕·건강보리밥·몬스터커피 — 실제 가맹 아님 표시)을 누르면 청록 `印` 시연 도장이 1칸씩 찍히며 별도 키 `gohyang.alley.stamp.v1`에 저장되고 초기화 버튼이 있습니다. 10/10 달성 시 `상인회 경품 응모 열림!` 배지와 함께 경품 응모 미리보기 카드(① 성함/별명 ② 전화번호 ③ 개인정보 수집·이용 동의 — 주소는 받지 않음)가 열리고, 제출하면 서버 전송 없이 가린 번호표 예시(`1번 김○수 / 3466`)를 보여 주며 `※ 경품 전달 후 즉시 삭제 원칙 · 시연용이라 실제 저장·전송되지 않습니다`를 표시합니다. 상인회 월간 보고서 요약 미리보기(빈칸/예시 서식 — QR 스캔·설문 응답·도장 적립·교차 방문, 집계 예정) 카드도 넣었습니다. 탭 전환도 `history.pushState`로 쌓여 뒤로 가기(`<`) 시 직전 탭/화면으로 복귀하고, 나머지 기능(1분 소개·15초 영상·설문·리뷰·공유·해시태그)과 다른 가게 폴더는 그대로입니다.

- **2027-01-01 원조 고향맛 뚝배기 「상권이」 간소화 3버튼 + 10칸 도장판**: `gohyang/index.html`을 첫 화면 **큰 버튼 3개**(🍲 가게 이야기 · 📝 10초 설문·리뷰 · 🎟️ 10칸 도장판) + 하단 보조 2개(`친구에게 공유` · `#해시태그 복사`)로 개편. 각 버튼은 페이지 안의 내부 화면으로 열리고 `history.pushState`/`popstate`로 쌓아서 폰 뒤로 가기(`<`)를 눌러도 페이지 밖으로 나가지 않고 직전 화면·탭(설문 ↔ 리뷰 탭, 도장판 ↔ 사장님 번호 시트)으로 돌아옵니다. 가게 이야기에는 기존 1분 소개 음성(`intro_gohyang.mp3`)·15초 인페이지 영상(`gohyang_shorts.mp4`)·대표 메뉴·전체 메뉴·가게 정보·실사 사진을 그대로 보존했고, 10초 설문은 Google Form을 `?embedded=true` iframe으로 페이지 안에서 열며(안 보이면 새 창 링크), 네이버·구글 리뷰는 `target="_blank" rel="noopener"` 새 창으로 엽니다. 10칸 도장판은 시연용(`사장님 서비스 제공 (시범 운영)`, 손님 폰 localStorage 저장)이며 사장님 4자리 번호로 1칸 적립, 10칸 완성 시 `[사용 완료]` 표시 후 같은 번호로 0칸 리셋(임시 시연 번호는 보고서에만 기재, 화면에 표시 안 함). 기존 실사 사진·음성·영상·OG 태그·지도/리뷰 링크는 그대로이고 `namji/`·`dwitgogi/`·`ddugbaegi/`·`d/`·허브는 손대지 않았습니다.

- **2026-12-29 원조 고향맛 뚝배기 15초 음식 영상 추가**: 간판 아래 `🔊 1분 가게 소개` 음성 카드 바로 아래(`대표 음식 3선` 위)에 `🎬 15초 음식 영상 보기` 카드 추가. `gohyang_shorts.mp4`(720×1280 · H.264 High · 15.5초 · 2,799,423바이트 = 2.67MiB · `-movflags +faststart`)와 포스터 `gohyang_shorts_poster.jpg`(720×1280 · 125,667바이트)를 `gohyang/` 안에 넣고 `<video controls playsinline preload="metadata">` 로 **페이지 안에서 바로 재생**(유튜브 앱으로 이탈 없음). 영상을 재생하면 1분 소개 음성이 멈추고, 반대도 마찬가지. 영상 아래 *"이 화면에서 바로 재생됩니다 · 끝나면 아래 설문·리뷰도 바로 눌러 주세요"* 한 줄, 푸터 맨 아래 작게 `유튜브에서도 보기 ↗`(`https://youtube.com/shorts/5C2becU-Uqs`) 링크 한 줄. `namji/`·`dwitgogi/` 는 그대로 두었습니다.

- **2026-12-28 원조 고향맛 뚝배기 1분 가게 소개 음성 추가**: 간판 사진·주소/영업시간 줄 바로 아래(`대표 음식 3선` 위)에 `🔊 1분 가게 소개` 재생 카드(재생/일시정지 버튼·진행 바·재생 시간·접이식 대본)와 `gohyang/intro_gohyang.mp3`(44초) 추가. `namji/`·`dwitgogi/`·`ddugbaegi/` 는 그대로 두었습니다.

- **OG·트위터 카드 태그 추가**: `og:title`, `og:description`, `og:image`(1200×630, `og:image:width/height`), `og:url`, `og:type`, `og:site_name`, `og:locale`, `twitter:card=summary_large_image` 등. `<title>`·`<link rel="canonical">` 도 새 주소 기준으로 정리.
- **대표 사진 2장 직접 생성 (실사만 사용, AI 이미지 없음)**
  - `namji/og_namji.jpg` ← `mini-apps/namji-bbq/exterior.jpg` (960×1705)의 간판 부분을 1200×630 으로 잘라 만듦
  - `dwitgogi/og_dwitgogi.jpg` ← `mini-apps/dwitgogi-bbq/sign.jpg` (1500×849)를 1200×630 으로 잘라 만듦
  - 허브의 `og:image` 는 이미 있는 실사 `namji/street_photo.jpg` (관음동 문화의 거리 포토존) 를 그대로 씀
- **독립 브라우저용 정리**: Pickle 전용 속성(`data-wide`) 제거, Pickle 공유 주소(`pickle.com/m/...`) 제거,
  제목 글꼴 `Jua` 를 Google Fonts 에서 불러오도록 추가(못 불러오면 시스템 글꼴로 자동 대체), 이모지 파비콘 추가,
  푸터에 "← 대구 관음동 동네 맛집 안내" 링크 추가.
- **개인 홍보·개인 전화번호 0건**: `010-2743-3466` 없음. (뒷고기 페이지의 `010-3444-8537` 은 가게 대표번호)
- **파일명 대소문자 대조**: HTML이 참조하는 모든 이미지·음성 파일이 폴더 안에 정확한 이름으로 있음(깨진 경로 0건).
- 모든 외부 링크(지도·설문·리뷰)는 표준 `https://` 주소만 사용하며 `pickle://`·앱 전용 스킴은 없음.

## 원본

- `mini-apps/namji-bbq/` (남지향어횟집), `mini-apps/dwitgogi-bbq/` (여기가 참 뒷고기)
- 이 폴더의 HTML·사진·음성은 위 원본에서 복사하고 위 항목만 수정한 것입니다. 원본은 그대로 유지했습니다.
