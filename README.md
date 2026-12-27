# 내 Claude Code 스킬·플러그인 설치

새 컴퓨터에서 PowerShell을 열고 아래 한 줄을 붙여넣으면 전부 설치됩니다.

```powershell
irm https://raw.githubusercontent.com/huhonduk-glitch/my-claude-setup/main/setup.ps1 | iex
```

먼저 있어야 하는 것: **git**, **Claude Code**(`claude` 명령), **winget**(윈도우 10·11에 기본으로 있음).
끝나면 터미널과 Claude Code를 새로 켭니다.

## 설치되는 것

| 종류 | 이름 | 하는 일 | 내 포크 |
|---|---|---|---|
| 스킬 | prompt-master | AI 도구별 프롬프트 만들기 | [prompt-master](https://github.com/huhonduk-glitch/prompt-master) |
| 스킬 | hwpx | 한글(HWPX) 문서 만들기·읽기·고치기 | [hwpxskill](https://github.com/huhonduk-glitch/hwpxskill) |
| 스킬 | grilling | 계획을 질문으로 꼼꼼히 따지기 | [mattpocock-skills](https://github.com/huhonduk-glitch/mattpocock-skills) |
| 스킬 | guideline-check · find-topics-lite · shorts-script · first-short-by-hand | 지침 점검 · 쇼츠 소재·대본·첫 편 (시스메이커) | 비공개 저장소 — `gh auth login` 해 둬야 받음 |
| 스킬 | smartdaddy-video-edit | 녹화본 → 컷·자막·효과음·모션 카드 넣은 CapCut 초안 (스마트대디) | 비공개 저장소 smartdaddy-video-edit — `gh auth login` 필요 |
| 스킬 | reverse-engineer-anything | 프로그램·앱 뜯어보기 (REA MCP 서버 포함) | npm `rea-agents` |
| 스킬 | design-pick | AI가 만든 PPT·웹·발표가 다 비슷해 보이지 않게 고르는 디자인 팩 100종 | [design-diversity](https://github.com/huhonduk-glitch/design-diversity) |
| 플러그인 | superpowers | 질문 → 계획 → 테스트 순서로 개발 | 공식 장터 (예전 포크 [superpowers](https://github.com/huhonduk-glitch/superpowers)) |
| 플러그인 | claude-code-setup | 내 코드를 보고 쓸 만한 훅 · 스킬 · MCP · 에이전트를 골라 줌 | 공식 장터(Anthropic) |
| 플러그인 | claude-security | 공개 전에 보안 구멍 찾기 · 고치기(여러 에이전트가 코드 지도 → 공격 경로 확인) | 공식 장터(Anthropic) |
| 플러그인 | document-skills | 엑셀·워드·PPT·PDF | [anthropic-skills](https://github.com/huhonduk-glitch/anthropic-skills) |
| 플러그인 | ui-ux-pro-max | 화면 스타일·색·글꼴 자료 | [ui-ux-pro-max-skill](https://github.com/huhonduk-glitch/ui-ux-pro-max-skill) |
| 플러그인 | caveman | 답을 짧게 해서 사용량 아끼기 (`/caveman` 칠 때만 켜짐) | [caveman](https://github.com/huhonduk-glitch/caveman) |
| 플러그인 | taste-skill | AI 티 안 나는 디자인 규칙 | [taste-skill](https://github.com/huhonduk-glitch/taste-skill) |
| 플러그인 | claude-hud | 아래 상태줄에 사용량·진행 상황 | [claude-hud](https://github.com/huhonduk-glitch/claude-hud) |
| 플러그인 | youtube-agent | 유튜브 대본(`/yt-script`)·제목·쇼츠 등 11개 | [youtube-agent-skill](https://github.com/huhonduk-glitch/youtube-agent-skill) |
| 플러그인 | instagram-agent | 인스타 릴스 대본(`/ig-reel`)·캡션·캐러셀·프로필 점검 등 13개 | [instagram-agent-skill](https://github.com/huhonduk-glitch/instagram-agent-skill) |
| 플러그인 | andrej-karpathy-skills | 시킨 곳만 · 필요한 만큼만 고치는 코딩 규칙 | [andrej-karpathy-skills](https://github.com/huhonduk-glitch/andrej-karpathy-skills) |
| 플러그인 | i-have-adhd | 할 일을 짧게 나눠 하나씩 | [i-have-adhd](https://github.com/huhonduk-glitch/i-have-adhd) |
| 플러그인 | lemo-opuscar | 코드로 그리는 그림 · 지도 · 모션그래픽 영상 | [lemo-opuscar](https://github.com/huhonduk-glitch/lemo-opuscar) |
| 플러그인 | ponytail | 가장 단순한 해법으로 짧게 쓰게 하기 | [ponytail](https://github.com/huhonduk-glitch/ponytail) |
| 플러그인 | hwpx-docs · hwpx-docs-forms | 한글(.hwpx · .hwp) 문서 만들기 · 읽기 · 양식 채우기 · 공문 · 미리보기 | [hwpx-docs](https://github.com/huhonduk-glitch/hwpx-docs) |
| 플러그인 | hwpx-docs-privacy | 문서 속 이름 · 연락처를 꼬리표로 가려 AI에 보여 주기 — **설치 뒤 꺼 둠**, 학교 문서 다룰 때만 `pv.py enable` + `claude plugin enable hwpx-docs-privacy@blackbuddle` | [hwpx-docs](https://github.com/huhonduk-glitch/hwpx-docs) |
| 플러그인 | earshot | 말로 효과음 만들기 · 영상 속 소리 듣고 설명(듣기 기능 포함, PyTorch 약 1GB) | [earshot](https://github.com/huhonduk-glitch/earshot) |
| 앱 · 스킬 | VoiceStudio | 내 컴퓨터 안에서 글을 목소리로 읽기 · 목소리 복제 · 받아쓰기(앱을 켜 둔 동안 사용, 모델 약 5~10GB는 처음 켤 때 선택, 기본 목소리 모델은 비상업용) | [VoiceStudio](https://github.com/debpalash/VoiceStudio) |
| 플러그인 | watch | 영상 장면 사진 + 자막을 시간표로 맞춰 클로드가 직접 봄(`/watch`) | [bradautomates/claude-video](https://github.com/bradautomates/claude-video) |
| 플러그인 | frontend-design | 개성 있는 화면 디자인 | 공식 장터 |
| 플러그인 | context7 | 최신 공식 문서 찾아오기 (라이브러리 이름을 context7 서버로 보냄) | 공식 장터 |
| 플러그인 | playwright | 진짜 브라우저를 열어 눌러 보며 확인 | 공식 장터 |
| 플러그인 | vercel | Vercel 배포 · 환경변수 · 문서 | 공식 장터 |

hwpx 스킬용으로 **파이썬 3.12 + lxml + python-hwpx**, 영상 편집 스킬용으로 **faster-whisper 등 패키지·크로미움·ffmpeg**도 함께 설치합니다.

### 영상 분석 도구 (2026-12-14)

찾기 **Agent Reach** → 받기 **yt-dlp**(winget, 유튜브용 Deno 함께) → 보기 **watch** → 듣기 **earshot** → 만들기 **[OpenMontage](https://github.com/OpenMontageInc/OpenMontage)**(AGPL, `문서\OpenMontage`에 받아 가상환경 · Remotion까지 설치, 유료 API 키는 `.env`에 직접 넣을 때만 씀). 받은 영상은 분석 · 참고용으로만 쓰고 남의 영상을 그대로 다시 올리지 않습니다(저작권). OpenMontage는 클로드 코드를 그 폴더에서 열고 시킵니다.

파이썬 도구는 **uv**로 설치합니다: **SkillSpector**(스킬 · 플러그인 보안 검사, NVIDIA 공식 저장소) · **Agent Reach**(유튜브 · 깃허브 · 웹 읽기, 공식 배포 zip — 로그인 채널은 켜지 않음) · **EarShot**(효과음, 내 포크). 이름이 같은 PyPI 패키지는 다른 프로젝트라 저장소 주소로만 설치합니다.

## MCP 서버

모든 폴더에서 쓰도록 사용자 범위(`--scope user`)로 등록합니다. 주소만 등록하고 **로그인은 설치 뒤 Claude Code에서 `/mcp`로 하나씩** 합니다(로그인 정보는 어디에도 백업하지 않음).

| 이름 | 하는 일 |
|---|---|
| google-drive · google-docs · google-sheets · google-slides | 구글 드라이브 · 문서 · 시트 · 슬라이드 |
| notion | 노션 |
| canva | 캔바(카드뉴스 · 썸네일) |
| gamma | 감마(발표 자료) |
| higgsfield · higgsfield-studio | 힉스필드(영상 · 그림) |
| rea | 프로그램 뜯어보기 (REA 단계에서 함께 설치) |
| school-vibe-guard | 학교 앱 보안 · 개인정보 검사 ([BRT-cloud/school-vibe-guard-mcp](https://github.com/BRT-cloud/school-vibe-guard-mcp), 코드 검토한 커밋 `7098813`으로 고정, Python 3.11+) |

### 제미나이 · Claude 데스크탑에도 같은 MCP

`setup.ps1` 마지막에 `sync-mcp.ps1`이 Claude Code의 MCP 목록(+ Playwright)을 그대로 옮겨 넣습니다. 있는 설정은 지우지 않고, 바꾸기 전 파일은 `.bak-날짜`로 남깁니다. MCP를 새로 깔았으면 `powershell -ExecutionPolicy Bypass -File sync-mcp.ps1`을 다시 돌리면 됩니다.

| 도구 | 설정 파일 | 들어가는 것 |
|---|---|---|
| 제미나이 안티그래비티 공통(`agy` CLI · IDE · 2.0) | `~\.gemini\config\mcp_config.json` | 전부 (원격은 `serverUrl`) |
| 제미나이 안티그래비티 앱 | `~\.gemini\antigravity\mcp_config.json` | 전부 (원격은 `serverUrl`) |
| 제미나이 CLI | `~\.gemini\settings.json` | 전부 (원격은 `httpUrl`) |
| Claude 데스크탑 | `%APPDATA%\Claude\claude_desktop_config.json` | 전부 (원격은 `mcp-remote` 중계) |

Claude 데스크탑의 원격 MCP(노션 · 캔바 · 감마 · 힉스필드 등)는 커넥터 설정 없이 [`mcp-remote`](https://github.com/punkpeye/mcp-remote) 중계(판 `0.18.1`로 고정 — 새 판은 확인 뒤 바꿈)로 MCP처럼 넣습니다. 처음 쓸 때 브라우저 로그인 창이 한 번 뜹니다. 구글 드라이브 · 문서 · 시트 · 슬라이드 주소는 자동 앱 등록(동적 클라이언트 등록)을 받지 않아 로그인이 안 될 수 있습니다 — 그때는 claude.ai의 공식 구글 드라이브 커넥터를 씁니다. claude.ai 설정 → 스킬에 올린 스킬은 계정을 따라 모든 기기로 옵니다.

## 개인 설정 · 다중 기기 동기화 (비공개 저장소)

CLAUDE.md · GEMINI.md · settings.json(훅 · 상태줄) · 잠자기 막기 훅 · 폴더별 기억은 **비공개 저장소 `my-claude-config`**에 따로 둡니다. `setup.ps1`이 맨 처음에 `gh` 로그인으로 그 저장소를 `~\my-claude-config`에 받아 `restore.ps1`을 돌립니다.
- 다른 기기나 다른 계정에서 작업한 최신 지침 · 기억 · `my-apps` 앱 저장소를 이어받으려면: `powershell -ExecutionPolicy Bypass -File "$HOME\my-claude-config\sync.ps1"`
- 작업을 마치고 설정 · 기억을 백업하며 미푸시 저장소가 없는지 점검하려면: `powershell -ExecutionPolicy Bypass -File "$HOME\my-claude-config\sync.ps1" -Push` (또는 `backup.ps1`)

## 저장소를 열면 자동 설치

내 저장소에는 `.claude/settings.json`에 SessionStart 훅이 들어 있습니다. 새 컴퓨터에서 내 저장소를 받아 Claude Code로 열면, 이 컴퓨터에 아직 설치가 안 됐을 때 `bootstrap.ps1`이 `setup.ps1`을 새 창에서 돌립니다.

- 한 번 끝나면 `~/.claude/.my-claude-setup-done` 파일이 생겨 다시 돌지 않습니다. 다시 설치하려면 이 파일을 지우세요.
- GitHub 로그인(`gh auth login`)이 `huhonduk-glitch`일 때만 설치합니다. 다른 사람이 공개 저장소를 받아도 설치되지 않습니다.
- 새 컴퓨터에서 먼저 할 일: git, Claude Code 설치 → `winget install GitHub.cli` → `gh auth login`.

## 영상 편집 스킬의 '내 규칙' 맞추기

`~/.claude/skills/smartdaddy-video-edit`는 git 폴더입니다. "오늘 고친 거 스킬에 저장해 줘" 다음에 "영상 편집 스킬 깃에 올려 줘"라고 하면 다른 컴퓨터에서도 같은 규칙을 씁니다. 다른 컴퓨터는 `setup.ps1`을 다시 돌리거나 그 폴더에서 `git pull`.

## 새 스킬을 더하면

1. 원본 저장소를 내 GitHub에 포크
2. `setup.ps1`에 한 줄 추가
3. 새 MCP는 `setup.ps1`의 `$mcps` 목록에 이름과 주소 한 줄
