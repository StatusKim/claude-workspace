# 할 일 (todo)

## 2026-12-02 — 작업 환경 구축

- [x] 1. `tasks/` 폴더 + `todo.md`, `progress.md` 만들기
- [x] 2. `SECURITY.md` 비상 매뉴얼 작성
- [x] 3. 폴더 구조를 `README.md`로 정리
- [x] 4. 확인: 파일이 모두 생겼는지 목록으로 보여주기
- [x] 5. `progress.md`에 오늘 한 일 기록

## 2026-12-02 — 다운로드 폴더 정리 (1단계: 옮기기만, 삭제 없음)

- [x] 1. 폴더 5개 만들기 (01_설치파일 / 02_전산회계_자료 / 03_문서 / 04_개인정보 / 05_사진)
- [x] 2. .exe 30개 → 01_설치파일
- [x] 3. 전산회계 hwp 4개 + zip 2개 → 02_전산회계_자료
- [x] 4. 제공계획서.pdf, pptx → 03_문서 / 급여명세서.html → 04_개인정보 / Onul_pic.zip → 05_사진
- [x] 5. 확인: 남은 파일이 `AI 교육`, `desktop.ini`뿐인지 + 각 폴더 개수 확인
- [x] 6. progress.md 기록
- [x] 2단계: 설치 확인된 설치파일 21개(약 707MB) 휴지통으로 보냄
- [ ] (보류) 남은 설치파일 9개 처리 결정 (미설치 4개 + 확인 불가 5개)
- 제외: `AI 교육` 폴더, `desktop.ini`
- 2단계(설치파일 삭제, 약 1.4GB)는 별도로 다시 물어보기

## 2026-12-02 — 바탕화면 정리 (옮기기만, 삭제 없음)
위치: `C:\Users\my_be\OneDrive\바탕 화면`

- [x] 1. 폴더 3개 만들기 (images / docs / misc)
- [x] 2. jpg·jpeg·png 12개 → images
- [x] 3. pdf·pptx·xlsx 41개 → docs
- [x] 4. 나머지 파일 4개(.lnk, .zip, ~$ 임시파일 2개) → misc
- [x] 5. 확인: 바탕화면에 남은 파일이 desktop.ini뿐인지 + 폴더별 개수 확인
- [x] 6. progress.md 기록
- [ ] (보류) 기존 폴더 18개를 misc로 옮길지 결정
- 제외: desktop.ini, 기존 폴더 18개

## 나중에 (보류)
- [ ] `.env` 빈 양식 + `.gitignore` 만들기
- [ ] `~/.ssh/config`에 `oracle-server` 별칭 등록 (서버 IP·사용자 이름 필요)
- [ ] 메인 폴더 위치 정리 (CLAUDE.md: `~/claude-workspace` ↔ 실제: `Downloads\AI 교육\claude-workspace`)
- [ ] git init 여부 결정

## 2026-12-02 — 매일 아침 9시 날씨·미세먼지 자동 저장
데이터: Open-Meteo (무료, API 키 불필요) — 날씨 API + 대기질 API
지역: 인천 서해구(옛 서구, 서해구청 부근 좌표) / 서울 강서구(강서구청 부근 좌표)

- [x] 1. `weather/get-weather.ps1` 스크립트 작성 (기온·체감·하늘상태·강수확률·바람 + PM10·PM2.5 + 등급)
- [x] 2. 직접 한 번 실행 → `weather/weather.txt` 결과 확인
- [ ] 3. Windows 작업 스케줄러에 "매일 09:00 실행" 등록 (등록 전 다시 물어보기)
- [ ] 4. 확인: 스케줄러 등록 상태 조회 + 즉시 1회 실행 테스트
- [ ] 5. progress.md 기록
- 참고: PC가 꺼져 있거나 절전이면 9시에 실행 안 됨 → "놓친 작업은 켜질 때 실행" 옵션 켜기

## 2026-12-02 — 포트폴리오 웹페이지 만들기
출처: `이력서_20261202.pdf` / 결과물: `portfolio/index.html` (파일 1개라 더블클릭하면 브라우저에서 바로 열림)

- [x] 1. `portfolio/` 폴더 만들기 (새 폴더, 기존 파일은 건드리지 않음)
- [x] 2. `index.html` 작성. HTML과 CSS를 한 파일에 넣고, 화면 크기에 맞춰 바뀌는 반응형으로 만들기
  - 소개(Hero): 이름, "경력 8년차 물류·SCM 전략기획자", 핵심 숫자 3개 (반덤핑 리스크 회피 약 600억 / 김해CDC 연 14억 절감 / 물류비 비중 11.7%→9.0%)
  - 경력 3개: 넥센타이어(과장) · 금호타이어(대리) · KEC(사원). 대표 성과 위주로 정리
  - 자격증·어학 요약: CPIM, 물류관리사, TOEIC 865, HSK 6급 등
  - 연락처: 이메일 + 휴대폰 (사용자 결정)
- [x] 3. 개인정보 제외: 연봉, 상세 주소, 생년, 병역, 희망연봉은 넣지 않음
- [x] 4. 확인: 브라우저로 열어서 PC 화면과 모바일 화면 모두 확인
- [x] 5. progress.md 기록
- 참고: 외부 사이트에 올리지 않음 (로컬 파일만). 공개 여부는 나중에 따로 결정

## 2026-12-03 — claude-workspace를 GitHub private 레포로 올리기
계정: StatusKim (gh 로그인 완료) / 공개 범위: **private**

- [ ] 1. `.gitignore` 만들기: `.env`·`*.key`·`*.pem`·`id_rsa*`·`credentials*`·`*.bak`·OS 임시파일 + (사용자 결정에 따라) 개인정보 파일
- [ ] 2. `README.md` 폴더 구조 최신화 (portfolio/, weather/, sales.csv 등 반영) — 기존 내용 유지하며 수정
- [ ] 3. `git init` → `git add` → **올라갈 파일 목록을 보여주고 민감 파일이 없는지 확인**
- [ ] 4. 첫 커밋 (메시지는 사용자 확인 후 확정)
- [ ] 5. `gh repo create --private`로 레포 만들고 push
- [ ] 6. 확인: `gh repo view`로 private인지 + 올라간 파일 목록 확인
- [ ] 7. progress.md 기록

## 2026-12-03 — 포트폴리오 Vercel 배포 준비 (배포 버튼은 사용자가 직접)

- [x] 1. `portfolio/vercel.json` 새로 만들기 (깔끔한 주소 + 기본 보안 헤더)
- [x] 2. `index.html` `<head>`에 검색·공유용 정보 추가 (설명문, 카톡/링크 미리보기용 Open Graph, 파비콘)
- [x] 3. `portfolio/DEPLOY.md` 새로 만들기 (Vercel 화면에서 누를 순서, Root Directory = `portfolio`)
- [x] 4. 확인: 로컬 서버로 실제 띄워서 페이지·설정 파일 정상 동작 확인
- [x] 5. (승인 시) git commit + GitHub push → Vercel이 가져갈 수 있게
- [x] 6. progress.md 기록
- 결정: 휴대폰 번호는 페이지에서 제거, 이메일만 공개
- [ ] (사용자) Vercel에서 Import → Root Directory = `portfolio` → Deploy (안내: `portfolio/DEPLOY.md`)
