# 🗂️ claude-workspace

김상태(물류·SCM 전략/기획)의 **Claude Code 작업 공간**입니다.

- 실제 위치: `C:\Users\my_be\Downloads\AI 교육\claude-workspace`
- CLAUDE.md에 적힌 위치: `~/claude-workspace` (나중에 하나로 맞출 예정)

---

## 📁 폴더 구조

```
claude-workspace/
├── CLAUDE.md              # Claude Code 지침서 (규칙·소통 방식) — 자동으로 읽힘
├── README.md              # 지금 보는 파일 — 폴더 안내
├── SECURITY.md            # 🚨 키 노출 비상 매뉴얼
├── .gitignore             # 🔒 비밀·개인정보 파일이 GitHub에 올라가지 않게 차단
│
├── tasks/                 # 📝 작업 기록
│   ├── todo.md            #   할 일 체크리스트 (작업 시작 시 확인)
│   └── progress.md        #   한 일 기록 (작업 끝날 때 추가, 지우지 않음)
│
├── portfolio/             # 🌐 포트폴리오 웹페이지
│   └── index.html         #   더블클릭하면 브라우저에서 열림 (반응형)
│
├── weather/               # 🌤️ 날씨·미세먼지 자동 저장
│   ├── get-weather.ps1    #   Open-Meteo에서 인천 서해구·서울 강서구 정보 조회
│   └── weather.txt        #   실행 결과가 쌓이는 파일
│
└── sales.csv              # 📊 매출 연습용 샘플 데이터
```

### 🔒 GitHub에 올리지 않는 파일 (로컬에만 보관)

`.gitignore`로 막아 둔 파일이에요. 내 PC에는 그대로 있어요.

| 종류 | 예시 |
|---|---|
| 비밀 정보 | `.env`, `*.key`, `*.pem`, `id_rsa*`, `credentials*` |
| 개인정보 문서 | `이력서_*.pdf`, `자기소개서*` |
| 백업·임시 파일 | `*.bak`, `~$*`, `desktop.ini` |

### 예정 (아직 없음)

```
├── .env                   # 🔒 API 키 보관 — 절대 공유·업로드 금지
~/.ssh/
├── config                 # oracle-server 별칭
└── oracle-server.key      # 🔒 오라클 서버 SSH 키
```

---

## 📄 파일별 역할

| 파일 | 언제 보나 | 누가 쓰나 |
|---|---|---|
| `CLAUDE.md` | Claude가 매 작업 시작 때 자동으로 | 내가 규칙을 고칠 때 |
| `tasks/todo.md` | 작업 **시작** 전 | Claude가 계획을 쓰고, 내가 OK |
| `tasks/progress.md` | 작업 **끝난** 뒤 | Claude가 요약을 추가 |
| `SECURITY.md` | 🚨 키 노출이 의심될 때 | 평소에는 읽기만 |
| `portfolio/index.html` | 포트폴리오를 보여줄 때 | 이력이 바뀌면 Claude와 수정 |
| `weather/get-weather.ps1` | 날씨 정보가 필요할 때 실행 | Claude가 작성, 결과는 `weather.txt`에 추가 |
| `.gitignore` | GitHub에 올리기 전 | 새 민감 파일 종류가 생기면 추가 |

---

## 🔁 하루 작업 흐름

1. **시작:** Claude에게 "todo 확인해줘"
2. **계획:** 큰 작업은 Claude가 `todo.md`에 계획을 쓰면 → 내가 OK
3. **실행:** 한 단계씩 진행하고 결과 확인
4. **마무리:** Claude가 `progress.md`에 한 일을 기록

---

## 🔒 보안 한 줄 요약

키는 `.env`에만 저장합니다. 화면에는 마스킹(`sk-or-v1-***`)해서만 보여주고, git에는 절대 올리지 않습니다.
노출이 의심되면 → [SECURITY.md](SECURITY.md)
