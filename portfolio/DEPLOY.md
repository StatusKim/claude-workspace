# 포트폴리오 Vercel 배포 안내

이 폴더(`portfolio/`)만 웹사이트로 올라가도록 세팅되어 있어요.
빌드 과정이 없는 정적 페이지(HTML 1개)라서 설정이 간단해요.

## 처음 배포 (한 번만)

1. https://vercel.com 접속 → **GitHub 계정으로 로그인**
2. **Add New… → Project** 클릭
3. 저장소 목록에서 **`claude-workspace`** 옆 **Import** 클릭
   (안 보이면 "Adjust GitHub App Permissions"에서 저장소 접근 허용)
4. 설정 화면에서 아래만 확인:

   | 항목 | 값 |
   |---|---|
   | Project Name | 원하는 이름 (예: `kim-scm-portfolio`) → 주소가 `이름.vercel.app`이 됨 |
   | Framework Preset | **Other** |
   | **Root Directory** | **Edit → `portfolio` 선택** ← ⚠️ 가장 중요 |
   | Build Command / Output Directory | 비워두기 (기본값) |

5. **Deploy** 클릭 → 1분 이내 완료 → 나오는 주소로 접속해서 확인

> ⚠️ **Root Directory를 `portfolio`로 꼭 바꾸세요.**
> 안 바꾸면 저장소 전체(`sales.csv`, `CLAUDE.md` 등)가 웹에 같이 올라갈 수 있어요.

## 수정 후 다시 배포

`portfolio/index.html`을 고치고 GitHub에 push하면 **Vercel이 자동으로 다시 배포**해요.
따로 버튼 누를 필요 없어요.

## 파일 설명

| 파일 | 역할 |
|---|---|
| `index.html` | 포트폴리오 페이지 본체 |
| `vercel.json` | Vercel 설정 (주소 정리 + 기본 보안 헤더) |
| `DEPLOY.md` | 이 안내서 (웹에서도 `/DEPLOY.md`로 보이지만 민감정보 없음) |
