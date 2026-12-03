# 작업 기록 (progress)

> 한 일을 날짜별로 **아래에 계속 추가**합니다. 지난 기록은 지우거나 고치지 않습니다 (append-only).

---

## 2026-12-02 — 작업 환경 구축

1. `tasks/` 폴더 생성 + `todo.md`(할 일), `progress.md`(작업 기록) 작성
2. `SECURITY.md` 작성 — 키 노출 비상 매뉴얼 (공통 4단계 + OpenRouter / Oracle SSH / WordPress별 절차, GitHub 노출 대응, 처리 기록표)
3. `README.md` 작성 — 폴더 구조, 파일별 역할, 하루 작업 흐름
4. 확인: 파일 5개 존재, 실제 키 값 포함 없음

**보류:** `.env`·`.gitignore`, SSH config(oracle-server), 폴더 위치 정리, git init

## 2026-12-02 — 다운로드 폴더 정리 (1단계)
- 다운로드 파일 40개를 종류별 폴더 5개로 옮김 (설치파일 30 / 전산회계 6 / 문서 2 / 개인정보 1 / 사진 1)
- 삭제한 파일 없음. `AI 교육` 폴더, `desktop.ini`는 그대로 둠
- 남은 일: 설치파일(약 1.4GB) 삭제 여부 결정

## 2026-12-02 — 다운로드 폴더 정리 (2단계)
- 01_설치파일 중 이미 설치된 프로그램의 설치파일 21개(약 707MB)를 휴지통으로 보냄 (휴지통 비우기 전까지 복구 가능)
- 남긴 파일 9개: 미설치 4개(Discord, NexonPlug, STOVE, Zoom), 확인 불가 5개(setup.exe, KOS, nxtspki, sCourtScan, KollusAgent)

## 2026-12-02 — 바탕화면 정리
- 위치: C:\Users\my_be\OneDrive\바탕 화면 (OneDrive 동기화 폴더)
- 파일 57개를 images 12 / docs 41 / misc 4로 옮김. 삭제한 파일 없음
- desktop.ini, 기존 폴더 18개는 그대로 둠

- 2026-12-02: 이력서_20261202.pdf 기반 SCM·물류 자기소개서 초안 작성 (자기소개서_SCM물류_초안.md, 공백 포함 776자, 성장과정/지원동기/입사후포부)

## 2026-12-02 — sales.csv 분석
- 66건(2026-01-03~03-31) 매출 분석, 파일 수정 없음
- 이상치 발견: 2026-03-15 블루투스 스피커 1개 매출 5,000,000원 (정상가 129,000원) → 확인 필요
- 추가: 월별 트렌드/상품 TOP5/이상치 점검. 이상치 2건 확인 필요(ORD-2026-0059 매출 오류, ORD-2026-0054 누락)

## 2026-12-02 — 포트폴리오 웹페이지
- `portfolio/index.html` 생성 (이력서_20261202.pdf 기반, 파일 1개, 반응형)
- 구성: 소개 + 핵심 성과 3개 / 경력 3개(넥센타이어·금호타이어·KEC) / 자격증·어학 / 연락처(이메일+휴대폰)
- 제외: 연봉, 상세 주소, 생년, 병역, 희망연봉
- 확인: Edge 헤드리스 스크린샷으로 PC(1280px)와 모바일(375px) 레이아웃 정상 확인
- 외부 업로드 안 함 (로컬 파일만)

- 2026-12-03: GitHub CLI(gh) v2.106.0 설치 (winget, C:\Program Files\GitHub CLI\gh.exe)
- 2026-12-03: gh auth login 완료 (github.com, HTTPS, 토큰은 Windows 자격 증명 관리자에 저장)

## 2026-12-03 — 포트폴리오 Vercel 배포 준비
- `portfolio/vercel.json` 생성 (cleanUrls, 기본 보안 헤더 4종)
- `portfolio/index.html`: 설명·Open Graph 메타태그, 파비콘 추가 / 휴대폰 번호 버튼 제거 (이메일만 공개). 백업: index.html.bak (git 제외)
- `portfolio/DEPLOY.md` 생성 (Vercel 배포 순서, Root Directory = portfolio 강조)
- 확인: vercel.json 문법 OK, '010-' 0건, Edge 헤드리스로 PC 1280px + 실제 375px(iframe) 레이아웃 정상
- 참고: Edge --window-size 375 캡처는 최소 창 폭 때문에 잘려 보임 → iframe 방식으로 확인해야 정확
- 참고: GitHub 저장소는 PUBLIC. 과거 커밋 기록에는 휴대폰 번호가 남아 있음
- Vercel 배포 자체는 사용자가 직접 진행

## 2026-12-03 — 포트폴리오 배포 준비 상태 점검
- 배포 파일(vercel.json, DEPLOY.md) 이미 준비·push 완료 확인 (main = origin/main)
- 공개 저장소 민감정보 검사: 키·비밀번호·전화번호·IP 없음
- vercel.json 문법 OK, index.html 구조 OK, 외부 파일 의존 없음
- 남은 일: 사용자가 Vercel에서 직접 Import (Root Directory = portfolio)
