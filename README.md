# 🏠 claude-workspace

Claude Code와 함께 일하는 개인 작업 폴더입니다.

## 📁 폴더 구조

```text
claude-workspace/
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
└── 🎨 portfolio/              포트폴리오 웹페이지
    ├── portfolio.html         다크 디자인 (resume.pdf 기준)
    └── index.html             이전 버전 (밝은 디자인)
```

> "📘 안내와 규칙"은 보기 쉽게 묶은 이름이고, 실제 파일은 맨 위 폴더에 있습니다.

### 🚫 GitHub에 올리지 않는 항목

아래 항목은 내 컴퓨터에만 있고, `.gitignore` 로 제외했습니다.

| 항목 | 내용 |
|---|---|
| `.env` | 비밀 정보 (텔레그램 봇 토큰) |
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
