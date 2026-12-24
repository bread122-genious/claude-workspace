# 🏠 claude-workplace

Claude Code와 함께 일하는 개인 작업 폴더입니다.

## 📁 폴더 구조

```text
claude-workplace/
│
├── 📘 안내와 규칙
│   ├── README.md              지금 보고 있는 안내문
│   ├── CLAUDE.md              Claude Code가 따르는 규칙
│   ├── SECURITY.md            키·자료 유출 시 비상 매뉴얼
│   └── .gitignore             GitHub에 올리지 않을 파일 목록
│
├── 📋 tasks/                  작업 관리
│   ├── todo.md                할 일과 작업 계획
│   └── progress.md            한 일 기록
│
├── 🌤️ weather/                강남구 날씨 알림
│   ├── get-weather.ps1        날씨를 받아와 저장
│   ├── send-telegram.ps1      날씨를 텔레그램으로 보냄
│   ├── setup-telegram.ps1     텔레그램 봇 연결 (처음 한 번)
│   ├── setup-schedule.ps1     매일 9시 자동 실행 등록·해제
│   └── weather.txt            받아온 날씨 기록
│
├── 🗄️ supabase/               방명록 데이터베이스
│   └── messages.sql           방명록 테이블 만들기 (SQL Editor에서 한 번 실행)
│
├── 🎨 portfolio/              포트폴리오 웹페이지 (⚠️ 이 폴더의 파일은 푸시하면 인터넷에 공개됨)
│   ├── portfolio.html         resume.pdf 기준 디자인 (라이트/다크 전환 버튼, 방명록)
│   └── build.mjs              방명록 연결 정보 파일(config.js)을 만듦
│
└── 🔐 portfolio-private/      사이트에 올리지 않는 페이지
    └── index.html             밝은 디자인 (라이트/다크 전환 버튼)
```

> "📘 안내와 규칙"은 보기 쉽게 묶은 이름이고, 실제 파일은 맨 위 폴더에 있습니다.

### 🚫 GitHub에 올리지 않는 항목

아래 항목은 내 컴퓨터에만 있고, `.gitignore` 로 제외했습니다.

| 항목 | 내용 |
|---|---|
| `.env` | 비밀 정보 (텔레그램 봇 토큰) |
| `.env.local` | 방명록 연결 정보 (Supabase 주소, 공개용 키) |
| `portfolio/config.js` | `build.mjs` 가 자동으로 만드는 파일 |
| `docs/` | 이력서, 매출 파일 등 문서 |
| `클로드분류/` | 종류별로 나눈 개인 파일 (images, docs, misc) |
| `*.bak` | 백업 파일 |

## 📄 파일 설명

| 파일 | 언제 보나요? | 누가 고치나요? |
|---|---|---|
| [CLAUDE.md](CLAUDE.md) | 규칙을 바꾸고 싶을 때 | 나 |
| [SECURITY.md](SECURITY.md) | 🚨 키나 자료가 샌 것 같을 때 | 나 + Claude |
| [tasks/todo.md](tasks/todo.md) | 작업을 시작할 때 | 나 + Claude |
| [tasks/progress.md](tasks/progress.md) | 지난 작업을 찾아볼 때 | Claude (아래에 덧붙이기만) |

## 🔄 작업 흐름

1. 이 폴더에서 Claude Code를 켜고 할 일을 말합니다.
2. 3단계 이상 걸리는 일이면 Claude가 `tasks/todo.md`에 계획을 씁니다.
3. 계획을 보고 OK 하면 한 단계씩 진행합니다.
4. 결과를 확인하고 `tasks/progress.md`에 기록합니다.

## 🔒 꼭 지킬 것

- 키와 비밀번호는 `.env` 파일에만 넣고, 누구와도 공유하지 않습니다.
- 고객 정보가 담긴 자료는 외부에 올리기 전에 꼭 확인합니다.
- 문제가 의심되면 Claude Code에 **"키 노출 의심"** 이라고 말하고 [SECURITY.md](SECURITY.md)를 엽니다.

## 🕘 변경 이력

자세한 내용은 [tasks/progress.md](tasks/progress.md)에 있습니다.

### 2026-12-25

| 작업 | 바뀐 내용 |
|---|---|
| 포트폴리오 방명록 | `portfolio.html` 맨 아래에 방명록 추가, `messages.sql`과 `build.mjs` 작성, Vercel 빌드 명령 추가 |
| `index.html` 비공개 | 이름과 연락처가 있는 `index.html`을 `portfolio-private/`로 옮겨 사이트에서 제외 |

### 2026-12-24

| 작업 | 바뀐 내용 |
|---|---|
| GitHub 준비 | GitHub CLI(`gh`) 설치, 로그인 |
| GitHub에 올리기 | `.gitignore` 작성, README 폴더 구조 정리, 비공개 저장소 `claude-workspace`에 파일 13개를 처음 올림 |
| 폴더 이름 변경 | `claude-workpalce`(오타) → `claude-workplace`, 문서 속 이름도 통일 (저장소 이름은 `claude-workspace` 그대로) |
| 포트폴리오 다크모드 | `index.html`을 어두운 색으로 변경, 인쇄할 때는 밝은 색 유지 |
| 라이트/다크 전환 버튼 | `index.html` 기본을 라이트모드로 되돌리고 전환 버튼 추가, 고른 모드 저장 |
| README 변경 이력 | 지금 보고 있는 이력 추가 |
| `portfolio.html` 라이트모드 | 라이트모드를 기본으로 추가, 원래 어두운 디자인은 전환 버튼으로 보기, 고른 모드 저장 |

### 2026-12-23

이날 작업은 GitHub에 올리기 전이라 커밋이 따로 없고, 첫 커밋에 한꺼번에 들어 있습니다.

| 작업 | 바뀐 내용 |
|---|---|
| 작업 환경 구축 | `CLAUDE.md.md` → `CLAUDE.md` 이름 변경, `tasks/`, `SECURITY.md`, `README.md` 작성 |
| 클로드분류 폴더 정리 | 파일 9개를 `images`, `docs`, `misc`로 나눔 |
| 메일 초안, 규칙 수정 | 일정 변경 안내 메일 초안 작성(발송 안 함), `CLAUDE.md`에 회사명과 연락처 추가 |
| 자기소개서 초안 | 이력서를 바탕으로 초안 작성 (GitHub에는 없음) |
| 매출 데이터 분석 | 예제 매출 66건의 월별 매출, 상품 TOP 5, 이상치 분석 |
| 날씨 스크립트 | `get-weather.ps1` 작성, 결과를 `weather.txt`에 저장 |
| 날씨 결과 모양 개선 | 줄 맞춤, 강수량·단위·등급 색 표시 추가 |
| 날씨 예약 파일 | `setup-schedule.ps1` 작성 (매일 9시 등록·해제 메뉴) |
| 디스코드 전송 | `send-discord.ps1`과 `.env` 작성 |
| 텔레그램으로 변경 | `send-telegram.ps1`, `setup-telegram.ps1` 작성 |
| 텔레그램 연결 완료 | 봇 연결, 실제 날씨 메시지 전송 성공 |
| 디스코드 파일 삭제 | 쓰지 않는 `send-discord.ps1` 삭제 |
| 포트폴리오 웹페이지 | `index.html` 작성 |
| 포트폴리오 경력 변경 | 경력 3개를 참고용 이력서 내용으로 교체 (`예시` 표시) |
| 포트폴리오 새 디자인 | 다크 디자인 `portfolio.html` 작성, `CLAUDE.md` 소통 방식에 5줄 추가 |

### 커밋 목록

| 커밋 | 날짜 | 내용 |
|---|---|---|
| `98f9da9` | 2026-12-24 17:12 | portfolio.html에 라이트모드와 전환 버튼 추가 |
| `fdaaaa6` | 2026-12-24 17:06 | README에 전체 변경 이력 추가 |
| `823c7a0` | 2026-12-24 17:06 | 포트폴리오에 라이트/다크 전환 버튼 추가 |
| `2a61945` | 2026-12-24 17:02 | 포트폴리오 배경을 다크모드로 변경 |
| `b7992e1` | 2026-12-24 16:51 | 폴더 이름을 claude-workplace로 통일 |
| `979885e` | 2026-12-24 16:43 | 작업 기록 업데이트 |
| `8807691` | 2026-12-24 16:38 | Initial setup (첫 커밋) |

이후 커밋은 GitHub의 [Commits](https://github.com/bread122-genious/claude-workspace/commits/main) 화면에서 볼 수 있습니다.
