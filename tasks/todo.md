# 📋 할 일 (todo)

> 작업을 시작할 때 이 파일을 먼저 확인합니다.
> `[ ]` = 아직 안 함, `[x]` = 완료

---

## 2026-12-23: 작업 환경 구축

**상태:** 완료

- [x] 0. CLAUDE.md 규칙 읽기, 이 계획 작성
- [x] 1. `CLAUDE.md.md` → `CLAUDE.md` 로 이름 바꾸기 (내용은 그대로)
- [x] 2. `tasks/progress.md` 만들기 (한 일 기록장, 아래에 계속 덧붙이는 방식)
- [x] 3. `SECURITY.md` 만들기 (비상 매뉴얼)
  - 키 노출 시 순서: 폐기 → 재발급 → 환경변수 교체 → 사용 이력 확인
  - OpenRouter / Oracle SSH / WordPress 별 대응 방법
  - 회계·세무 자료(고객 정보 등)가 유출됐을 때 할 일
  - 평소 예방 점검표
- [x] 4. `README.md` 만들기 (폴더 구조와 각 파일 설명)
- [x] 5. 확인: 파일이 모두 있는지, 내용과 링크가 맞는지 점검
- [x] 6. `tasks/progress.md` 에 결과 기록

### 확인이 필요한 것

- 폴더 이름이 `claude-workpalce` 로 되어 있음 (CLAUDE.md 에는 `claude-workspace`)

### 직접 하실 일

- [x] 폴더 이름을 `claude-workplace` 로 변경 완료 (2026-12-24)
- [ ] SECURITY.md 4번에 회사 개인정보 보호책임자 연락처 적기

---

## 2026-12-23: 클로드분류 폴더 정리

**상태:** 완료 (파일 9개: images 1, docs 6, misc 2)

- [x] 1. ~~백업~~ → 요청에 따라 백업 없이 진행
- [x] 2. `클로드분류` 안에 `images`, `docs`, `misc` 폴더 만들기
- [x] 3. 파일 옮기기 (같은 이름이 있으면 덮어쓰지 않고 멈춤)
- [x] 4. 옮기기 전후의 파일 개수와 내용이 같은지 확인
- [x] 5. `tasks/progress.md` 에 기록

---

## 2026-12-23: 매일 아침 9시 강남구 날씨 저장

**상태:** 완료 (예약 없이 스크립트만 만들기로 변경)

- [x] 0. Open-Meteo(무료, API 키 없음) 접속 시험
- [x] 1. `weather/get-weather.ps1` 스크립트 만들기 (결과는 `weather/weather.txt` 에 날짜별로 덧붙이기)
- [x] 2. 직접 실행해서 weather.txt 확인, 인터넷이 안 될 때의 동작도 확인
- 3. ~~Windows 작업 스케줄러에 매일 09:00 예약 등록 (이름: `GangnamWeather`)~~ → 요청에 따라 하지 않음
- 4. ~~예약된 작업을 한 번 실행해서 확인~~ → 요청에 따라 하지 않음
- [x] 5. README.md 폴더 구조 갱신, progress.md 에 기록

---

## 2026-12-24: GitHub 비공개 저장소에 올리기

**상태:** 완료

- [x] 0. 민감한 파일 점검 (읽기만)
- [x] 1. `.gitignore` 만들기
  - 제외: `.env`, 키 파일, `*.bak`, `docs/`, `클로드분류/`
- [x] 2. `README.md` 폴더 구조 정리 (원본은 `README.md.bak` 으로 백업, 올라가지 않는 항목 표시)
- [x] 3. Git 저장소 만들기, 올라갈 파일 목록에 민감한 파일이 없는지 확인
- [x] 4. 첫 커밋 `Initial setup` (작성자 이메일은 GitHub 비공개용 주소 사용)
- [x] 5. private 저장소 `claude-workspace` 를 만들어 올리기
- [x] 6. GitHub에서 비공개 여부와 파일 목록 확인, `tasks/progress.md` 에 기록

---

## 2026-12-25: 포트폴리오 방명록

**상태:** 완료

방식: 순수 HTML은 `.env.local` 을 읽을 수 없으므로, 작은 빌드 스크립트가 환경변수를 읽어 `config.js` 를 만듦

- [x] 0. 프로젝트 구조 확인 (순수 HTML, 빌드 도구 없음)
- [x] 1. `supabase/messages.sql` 저장 (실행은 사용자가 SQL Editor에서 직접)
- [x] 2. `.env.local` 만들기, `.gitignore` 에 `.env.local` 과 `portfolio/config.js` 추가
- [x] 3. `portfolio/build.mjs` 만들기 (환경변수 → `portfolio/config.js`), `vercel.json` 2개에 빌드 명령 추가
- [x] 4. `portfolio/portfolio.html` 백업 후 맨 아래에 방명록 폼과 목록 추가
- [x] 5. 확인: 라이트/다크, PC·휴대폰(320px), 빈 값·글자 수 제한, HTML이 글자로만 보이는지, 등록·조회
- [x] 6. `README.md`, `tasks/progress.md` 기록 (푸시는 요청이 있을 때만)
- [x] 7. 사용자가 SQL을 실행한 뒤 실제 DB에서 등록·조회 확인
- [x] 8. Vercel 환경변수 2개 등록 (사용자), 요청이 있으면 커밋과 푸시
- [x] 9. `index.html` 을 `portfolio-private/` 로 옮겨 사이트에서 제외
