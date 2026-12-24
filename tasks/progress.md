# 📒 작업 기록 (progress)

> 한 일을 날짜별로 적습니다.
> **기존 내용은 고치거나 지우지 않고, 맨 아래에 계속 덧붙입니다.** (append-only)

---

## 2026-12-23: 작업 환경 구축

1. `CLAUDE.md.md` → `CLAUDE.md` 이름 변경 (내용 동일함을 확인)
2. `tasks/todo.md`, `tasks/progress.md` 생성
3. `SECURITY.md` 비상 매뉴얼 작성 (신고 기한과 키 폐기 방법은 웹 검색으로 확인)
4. `README.md` 폴더 안내문 작성
5. 점검: 파일 5개 존재, README 링크와 SECURITY 외부 링크 정상, 실제 키 없음
   - SECURITY.md 의 키 교체 절차는 실제 서버나 계정에서 실행해 보지 않음

## 2026-12-23: 클로드분류 폴더 정리

1. `images` 1개, `docs` 6개, `misc` 2개로 파일 9개 이동 (이름 변경, 삭제, 덮어쓰기 없음)
2. 요청에 따라 백업 없이 진행
3. 점검: 옮기기 전후의 파일 개수와 내용이 같음을 확인

## 2026-12-23: 메일 초안 작성, CLAUDE.md 수정

1. 거래처 일정 변경 안내 메일 초안 작성 (대화창에 제공, 발송하지 않음)
2. `CLAUDE.md` "나에 대해"에 회사명과 업무용 연락처 추가

## 2026-12-23: 자기소개서 초안 작성

1. `docs/resume.pdf` 를 바탕으로 `docs/자기소개서_IT마케팅_초안.md` 작성 (성장 과정, 지원 동기, 입사 후 포부)
2. 이력서의 이름이 김수민으로 되어 있어 본인 이력서인지 확인 필요

## 2026-12-23: 매출 데이터 분석

1. `docs/sample_sales.csv` (66건, 2026년 1~3월) 월별 매출, 상품 TOP 5, 이상치 분석 (결과는 대화창에 제공, 원본 수정 없음)
2. 확인 필요: ORD-2026-0059 매출 5,000,000원 (수량 1 x 단가 129,000원과 불일치), ORD-2026-0054 번호 없음

## 2026-12-23: 강남구 날씨 스크립트

1. `weather/get-weather.ps1` 작성 (Open-Meteo 사용, API 키 없음, 결과는 `weather/weather.txt` 에 덧붙임)
2. 점검: 정상 실행과 인터넷 차단 상황 모두 확인 (실패해도 기존 기록 유지)
3. 요청에 따라 매일 9시 자동 예약은 등록하지 않음
4. `README.md` 폴더 구조 갱신

## 2026-12-23: 날씨 결과 모양 개선

1. `weather/get-weather.ps1` 출력을 항목별로 줄 맞춤, 강수량·단위·등급 색 표시 추가

## 2026-12-23: 날씨 예약 등록 파일

1. `weather/setup-schedule.ps1` 작성 (매일 09:00 등록/해제 메뉴)
2. 점검: 미리보기, 취소 메뉴, 예약에 쓰일 명령의 직접 실행까지 확인. 실제 등록과 해제는 하지 않음
3. `README.md` 폴더 구조 갱신

## 2026-12-23: 날씨 디스코드 전송

1. `weather/send-discord.ps1` 작성, `get-weather.ps1` 이 저장 후 자동으로 부르도록 연결
2. `.env` 생성 (`DISCORD_WEBHOOK_URL` 은 빈칸, 사용자가 직접 입력)
3. 점검은 임시 복사본에서 함 (주소 없음, 잘못된 주소, 가짜 주소). 실제 채널 전송은 주소 입력 후 확인 필요

## 2026-12-23: 날씨 전송을 디스코드에서 텔레그램으로 변경

1. `weather/send-telegram.ps1`, `weather/setup-telegram.ps1` 작성, `get-weather.ps1` 을 텔레그램으로 연결
2. `send-discord.ps1` 은 더 이상 쓰지 않음 (삭제 여부는 사용자 확인 필요)
3. 점검은 임시 복사본과 가짜 토큰으로 함. 실제 전송은 봇 연결 후 확인 필요

## 2026-12-23: 텔레그램 연결 완료

1. 사용자가 봇을 연결함 (토큰은 `.env` 에만 저장)
2. 실제 날씨 메시지 전송 성공 (18:09)
3. 남은 일: 매일 9시 예약 등록 (`setup-schedule.ps1`), `send-discord.ps1` 삭제 여부 결정

## 2026-12-23: 디스코드 파일 삭제

1. `weather/send-discord.ps1` 삭제 (백업: `weather/send-discord.ps1.bak`), `README.md` 에서도 제거

## 2026-12-23: 포트폴리오 웹페이지

1. `portfolio/index.html` 작성 (이름, 직업, 회사, 연락처는 `CLAUDE.md` 기준)
2. PC(1280px)와 휴대폰(375px) 크기 화면을 캡처해 확인, 브라우저에서 열기
3. 경력 3개는 예시이므로 실제 내용으로 바꿔야 함. 인터넷에는 올리지 않음

## 2026-12-23: 포트폴리오 경력 변경

1. `portfolio/index.html` 의 경력 3개를 `docs/resume.pdf` 내용으로 교체 (다른 사람의 이력서이므로 `예시` 표시 유지)
2. 이전 버전은 `portfolio/index.html.bak` 에 백업

## 2026-12-23: 포트폴리오 새 디자인, 작업 방식 규칙 추가

1. `portfolio/portfolio.html` 작성 (모든 내용을 `docs/resume.pdf` 기준으로 통일, 다크 디자인)
2. `CLAUDE.md` 소통 방식에 5줄 추가 (의도 파악, 심플한 과정, 스킬 표시, 파일 표, 디자인 완성도)

## 2026-12-24
- GitHub CLI(gh) 2.108.0 설치 (winget, GitHub.cli), 실행 확인 완료. GitHub 로그인은 아직 안 함.

## 2026-12-24: GitHub 로그인

1. GitHub CLI(`gh` 2.108.0) 설치 확인, 사용자가 직접 로그인 완료
2. 아직 올린 파일 없음. 올리기 전에 `.env`, 이력서 등 제외 파일 정리 필요

## 2026-12-24: GitHub 비공개 저장소에 올리기

1. `.gitignore` 작성 (`.env`, 키 파일, `docs/`, `클로드분류/`, `*.bak` 제외)
2. `README.md` 폴더 구조 정리 (백업: `README.md.bak`)
3. private 저장소 `bread122-genious/claude-workspace` 에 첫 커밋 `Initial setup` 으로 파일 13개 올림
4. 점검: 비공개 상태, 파일 목록, `.env` 값이 포함되지 않았음을 확인


## 2026-12-24: 포트폴리오 다크모드

1. `portfolio-dark-mode` 브랜치에서 `portfolio/index.html` 색상을 다크모드로 변경 (인쇄할 때는 밝은 색 유지)
2. PC·좁은 화면·인쇄 화면을 확인한 뒤 `main` 에 합치고 GitHub에 올림

## 2026-12-24: 폴더 이름 변경

1. 폴더 이름을 `claude-workpalce` (오타) → `claude-workplace` 로 변경 (사용자가 직접)
2. `CLAUDE.md`, `README.md`, `tasks/todo.md` 의 폴더 이름을 맞춤. GitHub 저장소 이름은 `claude-workspace` 그대로

## 2026-12-24: 포트폴리오 라이트/다크 전환 버튼

1. `portfolio-theme-toggle` 브랜치에서 `portfolio/index.html` 기본을 라이트모드로 되돌리고 전환 버튼 추가 (고른 모드는 브라우저에 저장)
2. 점검: 버튼 전환과 저장, PC·휴대폰(320px) 화면, 다크모드에서 인쇄할 때 흰 바탕인지 확인

## 2026-12-24: README 변경 이력 추가

1. `README.md` 에 지금까지의 변경 이력과 커밋 목록 추가, `portfolio/index.html` 설명을 현재 상태로 수정

## 2026-12-24: portfolio.html 라이트모드

1. `portfolio-html-theme` 브랜치에서 `portfolio/portfolio.html` 에 라이트모드(기본)와 전환 버튼 추가 (앞서 `index.html` 에만 적용했던 것을 바로잡음)
2. 점검: 버튼 전환과 저장, PC·휴대폰(320px) 화면을 두 모드 모두 확인
3. `README.md` 변경 이력과 파일 설명 갱신

## 2026-12-24: Vercel 배포 준비

1. `portfolio/vercel.json` 추가 (첫 화면을 `portfolio.html` 로 연결). Vercel의 Root Directory 는 `portfolio` 로 지정해야 함
2. 배포는 사용자가 직접 진행. 실제 Vercel 동작은 배포 후 확인 필요

## 2026-12-24: Vercel 첫 화면 설정

1. 저장소 맨 위에 `vercel.json` 추가 (첫 주소 `/` → `portfolio.html`, 사이트에는 `portfolio` 폴더만 올라가도록 설정)

## 2026-12-24: 포트폴리오 다크모드 배경을 남색으로 변경

1. `portfolio-navy` 브랜치에서 `portfolio/portfolio.html` 다크모드 배경을 검정 → 남색으로 변경 (카드, 구분선, 상단 메뉴 색도 맞춤)
2. 점검: PC·휴대폰(320px) 화면 확인

## 2026-12-25: 포트폴리오 방명록

1. `supabase/messages.sql` 작성 (누구나 읽기·등록만 가능, 수정·삭제 불가, 이름 30자·내용 500자). 실행은 사용자가 직접
2. `.env.local` 과 `portfolio/build.mjs` 로 `config.js` 를 만드는 방식 추가, `vercel.json` 2개에 빌드 명령 추가
3. `portfolio/portfolio.html` 맨 아래에 방명록 폼과 목록 추가
4. 점검: 임시 Postgres와 브라우저로 권한, 글자 수, HTML 실행 차단, 등록·조회, PC·휴대폰(320px) 화면을 두 모드 모두 확인
5. 남은 일: 실제 Supabase 글 등록 확인, Vercel 환경변수 등록과 배포 확인
6. 상단 메뉴의 스킬과 연락처 사이에 방명록 항목 추가, 좁은 휴대폰에서는 메뉴 글자와 간격을 줄임

## 2026-12-25: 방명록 배포와 index.html 비공개

1. 첫 배포는 Vercel 환경변수가 없어 실패, 사용자가 등록하고 재배포해 성공. 공개 주소에서 방명록 표시 확인
2. 공개 주소는 https://claude-workspace-seven-dusky.vercel.app (`genious8` 이 들어간 주소는 로그인 필요, 잠금은 켜 둠)
3. 이름과 연락처가 있는 `index.html` 을 `portfolio-private/` 로 옮겨 사이트에서 제외. `portfolio` 폴더의 파일은 푸시하면 모두 공개됨
