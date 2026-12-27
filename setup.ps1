# 내 Claude Code 스킬·플러그인 한 번에 설치 (Windows PowerShell)
# 쓰는 법: PowerShell에서
#   irm https://raw.githubusercontent.com/huhonduk-glitch/my-claude-setup/main/setup.ps1 | iex
# 먼저 필요한 것: git, Claude Code(claude 명령), winget

$ErrorActionPreference = 'Continue'
$me = 'huhonduk-glitch'
$skills = Join-Path $HOME '.claude\skills'
New-Item -ItemType Directory -Force $skills | Out-Null

function Step($t) { Write-Host "`n== $t" -ForegroundColor Cyan }

# 0. 개인 설정 (비공개 저장소 my-claude-config: CLAUDE.md · settings · 훅 · 폴더별 기억)
# 플러그인보다 먼저 되살려야 뒤에서 설치하는 플러그인이 settings.json 에 함께 적힌다.
# 처음 한 번만 되살린다. 다시 돌려도 새 컴퓨터에서 바꾼 설정을 예전 백업으로 덮지 않게
Step '개인 설정: my-claude-config (비공개)'
$cfg = Join-Path $HOME 'my-claude-config'
if (Test-Path (Join-Path $cfg '.git')) { git -C $cfg pull --ff-only }
elseif (Get-Command gh -ErrorAction SilentlyContinue) { gh repo clone "$me/my-claude-config" $cfg }
$restored = Join-Path $HOME '.claude\.my-claude-config-restored'
if (Test-Path $restored) {
  Write-Host '개인 설정은 이미 되살렸음(최신 지침·기억·앱 동기화는 powershell -ExecutionPolicy Bypass -File "$HOME\my-claude-config\sync.ps1")'
} elseif (Test-Path (Join-Path $cfg 'restore.ps1')) {
  powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $cfg 'restore.ps1')
} else {
  Write-Host '개인 설정은 건너뜀: gh auth login 후 다시 실행하세요.' -ForegroundColor Yellow
}

# 1. 스킬 (폴더째 넣는 것)
Step '스킬: prompt-master, hwpxskill, grilling, design-pick'
foreach ($name in 'prompt-master', 'hwpxskill') {
  $dir = Join-Path $skills $name
  if (Test-Path $dir) { git -C $dir pull --ff-only }
  else { git clone "https://github.com/$me/$name.git" $dir }
}
$grill = Join-Path $skills 'grilling'
if (-not (Test-Path $grill)) {
  $tmp = Join-Path $env:TEMP "mattpocock-skills-$(Get-Random)"
  git clone --depth 1 "https://github.com/$me/mattpocock-skills.git" $tmp
  Copy-Item -Recurse (Join-Path $tmp 'skills\productivity\grilling') $grill
  Remove-Item -Recurse -Force $tmp
}
# design-pick: AI가 만든 PPT · 웹 · 발표가 다 비슷해 보이지 않게 고르는 디자인 팩 100종(Design Diversity, MIT).
# 저장소가 커서 스킬 폴더만 받는다. 스킬 안에는 SKILL.md와 명세(마크다운)뿐, 실행 파일 없음(2026-11-30 확인)
$dp = Join-Path $skills 'design-pick'
if (-not (Test-Path $dp)) {
  $tmp = Join-Path $env:TEMP "design-diversity-$(Get-Random)"
  git clone --depth 1 --filter=blob:none --sparse "https://github.com/$me/design-diversity.git" $tmp
  git -C $tmp sparse-checkout set skills/design-pick
  Copy-Item -Recurse (Join-Path $tmp 'skills\design-pick') $dp
  Remove-Item -Recurse -Force $tmp
}

# 시스메이커 스킬 4개 (비공개 저장소라 gh 로그인이 필요)
$sm = Join-Path $env:TEMP "sysmaker-materials-$(Get-Random)"
if (Get-Command gh -ErrorAction SilentlyContinue) { gh repo clone "$me/sysmaker-materials" $sm -- --depth 1 }
if (Test-Path (Join-Path $sm 'sysmaker-shorts-starter')) {
  $map = @{
    'guideline-check'     = 'sysmaker-guideline-check\지침점검\.claude\skills\guideline-check'
    'find-topics-lite'    = 'sysmaker-shorts-starter\.claude\skills\find-topics-lite'
    'shorts-script'       = 'sysmaker-shorts-starter\.claude\skills\shorts-script'
    'first-short-by-hand' = 'sysmaker-shorts-starter\.claude\skills\first-short-by-hand'
  }
  foreach ($k in $map.Keys) {
    $dst = Join-Path $skills $k
    if (-not (Test-Path $dst)) { Copy-Item -Recurse (Join-Path $sm $map[$k]) $dst }
  }
  Remove-Item -Recurse -Force $sm
} else {
  Write-Host '시스메이커 스킬은 건너뜀: gh auth login 후 다시 실행하세요.' -ForegroundColor Yellow
}

# 스마트대디 영상 편집 스킬 (비공개 저장소). git 폴더째 받아서 '내 규칙'을 올리고 받을 수 있게
Step '스킬: smartdaddy-video-edit'
$vid = Join-Path $skills 'smartdaddy-video-edit'
if (Test-Path (Join-Path $vid '.git')) { git -C $vid pull --ff-only }
elseif (Get-Command gh -ErrorAction SilentlyContinue) { gh repo clone "$me/smartdaddy-video-edit" $vid }
else { Write-Host '영상 편집 스킬은 건너뜀: gh auth login 후 다시 실행하세요.' -ForegroundColor Yellow }

# REA (reverse-engineer-anything 스킬 + rea MCP 서버)
Step 'REA: reverse-engineer-anything'
if (Get-Command npx -ErrorAction SilentlyContinue) { npx -y rea-agents@6.7.0 setup --client claude_code --yes }
else { Write-Host 'Node.js가 없어 REA를 건너뜀: winget install OpenJS.NodeJS.LTS 후 다시 실행하세요.' -ForegroundColor Yellow }

# 2. 플러그인 (내 GitHub 포크에서)
Step '플러그인: document-skills, ui-ux-pro-max, caveman, taste-skill, claude-hud, youtube-agent, instagram-agent, karpathy, i-have-adhd, lemo-opuscar, ponytail, hwpx-docs, earshot'
$plugins = @(
  @{ repo = 'anthropic-skills';       id = 'document-skills@anthropic-agent-skills' },
  @{ repo = 'ui-ux-pro-max-skill';    id = 'ui-ux-pro-max@ui-ux-pro-max-skill' },
  @{ repo = 'caveman';                id = 'caveman@caveman' },
  @{ repo = 'taste-skill';            id = 'taste-skill@taste-skill' },
  @{ repo = 'claude-hud';             id = 'claude-hud@claude-hud' },
  @{ repo = 'youtube-agent-skill';    id = 'youtube-agent@youtube-agent-skill' },
  @{ repo = 'instagram-agent-skill';  id = 'instagram-agent@instagram-agent-skill' },
  @{ repo = 'andrej-karpathy-skills'; id = 'andrej-karpathy-skills@karpathy-skills' },
  @{ repo = 'i-have-adhd';            id = 'i-have-adhd@i-have-adhd' },
  @{ repo = 'lemo-opuscar';           id = 'lemo-opuscar@lemolab' },
  # ponytail: 가장 단순한 해법으로 짧게 쓰게 하는 플러그인. 매 턴 비용 기록을 내 컴퓨터에 남김(웹훅 주소를 넣지 않으면 밖으로 안 보냄)
  @{ repo = 'ponytail';               id = 'ponytail@ponytail' },
  # hwpx-docs: 한글(.hwpx · .hwp) 문서 만들기 · 읽기 · 양식 채우기 · 공문 · 미리보기(AGPL-3.0). 파이썬 3.10 이상(아래 3단계)
  @{ repo = 'hwpx-docs';              id = 'hwpx-docs@blackbuddle' },
  @{ repo = 'hwpx-docs';              id = 'hwpx-docs-forms@blackbuddle' },
  # 개인정보 보호(모든 창의 Read · Bash에 훅): 깔기만 하고 아래에서 끈다. 학교 문서 다룰 때만 pv.py enable + plugin enable
  @{ repo = 'hwpx-docs';              id = 'hwpx-docs-privacy@blackbuddle' },
  # earshot: 말로 효과음 만들기(MIT). earshot 명령이 PATH에 있어야 MCP가 뜸 → 아래 4단계 uv 도구에서 설치
  @{ repo = 'earshot';                id = 'earshot@earshot' }
)
foreach ($p in $plugins) {
  claude plugin marketplace add "$me/$($p.repo)"
  claude plugin install $p.id --scope user
}
# 개인정보 보호는 꺼 둔 채로 시작(2026-12-03 결정: 학교 문서 다룰 때만 켜기)
claude plugin disable hwpx-docs-privacy@blackbuddle

# 공식 장터 플러그인
Step '공식 플러그인: superpowers, frontend-design, context7, playwright, vercel, claude-code-setup, claude-security'
claude plugin marketplace add anthropics/claude-plugins-official
foreach ($id in 'superpowers', 'frontend-design', 'context7', 'playwright', 'vercel', 'claude-code-setup', 'claude-security') {
  claude plugin install "$id@claude-plugins-official" --scope user
}

# MCP 서버 (모든 폴더에서 쓰게 user 범위). 로그인은 설치 뒤 Claude Code에서 /mcp 로 하나씩
# 이미 있으면 "already exists"가 나오고 그대로 둔다. (rea 는 위 REA 단계에서 넣음)
Step 'MCP: 구글 드라이브 · 문서 · 시트 · 슬라이드, 노션, 캔바, 감마, 힉스필드'
$mcps = [ordered]@{
  'google-drive'      = 'https://drivemcp.googleapis.com/mcp/v1'
  'google-docs'       = 'https://docsmcp.googleapis.com/mcp/v1'
  'google-sheets'     = 'https://sheetsmcp.googleapis.com/mcp/v1'
  'google-slides'     = 'https://slidesmcp.googleapis.com/mcp/v1'
  'notion'            = 'https://mcp.notion.com/mcp'
  'canva'             = 'https://mcp.canva.com/mcp'
  'gamma'             = 'https://mcp.gamma.app/mcp'
  'higgsfield'        = 'https://claude-mcp.higgsfield.ai/mcp'
  'higgsfield-studio' = 'https://mcp.higgsfield.ai/mcp'
}
foreach ($n in $mcps.Keys) {
  claude mcp add --scope user --transport http $n $mcps[$n]
}

# 학교 앱 보안 · 개인정보 검사 MCP (2026-12-13 코드 검토한 커밋으로 고정 — 새 버전은 다시 검토한 뒤 바꾼다)
Step 'MCP: school-vibe-guard (학교 앱 보안 · 개인정보 검사)'
$svg = Join-Path $HOME '.claude\mcp-servers\school-vibe-guard-mcp'
if (-not (Test-Path (Join-Path $svg '.git'))) {
  git clone -q https://github.com/BRT-cloud/school-vibe-guard-mcp.git $svg
}
git -C $svg checkout -q 7098813bf1f8f077e03eabb89a6ee40fe2dfb912
$svgPy = Join-Path $svg '.venv\Scripts\python.exe'
if (-not (Test-Path $svgPy) -and (Get-Command python -ErrorAction SilentlyContinue)) {
  python -m venv (Join-Path $svg '.venv')
  & $svgPy -m pip install -q -r (Join-Path $svg 'requirements.txt')
}
if (Test-Path $svgPy) {
  claude mcp add -s user school-vibe-guard -e PYTHONIOENCODING=utf-8 -- $svgPy (Join-Path $svg 'server.py')
} else {
  Write-Host 'school-vibe-guard 건너뜀: Python 3.11+ 설치 후 다시 실행하세요.' -ForegroundColor Yellow
}

# claude-hud 상태줄 켜기 (/claude-hud:setup 과 같은 일)
Step 'claude-hud 상태줄'
$hud = Get-ChildItem (Join-Path $HOME '.claude\plugins\cache\claude-hud\claude-hud') -Directory -ErrorAction SilentlyContinue |
  Sort-Object Name | Select-Object -Last 1
if ($hud -and (Get-Command node -ErrorAction SilentlyContinue)) {
  $sh = if (Get-Command bash -ErrorAction SilentlyContinue) { 'gitbash' } else { 'powershell' }
  node (Join-Path $hud.FullName 'scripts\setup.mjs') install --shell $sh
} else {
  Write-Host 'Node.js가 없어 상태줄을 못 켰습니다. winget install OpenJS.NodeJS.LTS 후 Claude Code에서 /claude-hud:setup' -ForegroundColor Yellow
}

# Caveman은 /caveman 을 칠 때만 켜지게
$cave = Join-Path $env:APPDATA 'caveman'
New-Item -ItemType Directory -Force $cave | Out-Null
$caveCfg = Join-Path $cave 'config.json'
if (-not (Test-Path $caveCfg)) { '{ "defaultMode": "manual" }' | Set-Content -Encoding ascii $caveCfg }

# 3. hwpx 스킬에 필요한 파이썬
Step '파이썬 3.12 + lxml + python-hwpx'
$py = Join-Path $env:LOCALAPPDATA 'Programs\Python\Python312\python.exe'
if (-not (Test-Path $py)) {
  winget install --id Python.Python.3.12 -e --scope user --accept-package-agreements --accept-source-agreements --silent
}
if (Test-Path $py) {
  & $py -m pip install --user --quiet lxml python-hwpx
  # 스킬이 부르는 python3 가 마이크로소프트 스토어로 빠지지 않게
  $py3 = Join-Path (Split-Path $py) 'python3.exe'
  if (-not (Test-Path $py3)) { Copy-Item $py $py3 }
  [Environment]::SetEnvironmentVariable('PYTHONUTF8', '1', 'User')
  # 영상 편집 스킬용 패키지(받아쓰기·영상) + 모션 카드용 크로미움
  $vidReq = Join-Path $vid 'scripts\requirements.txt'
  if (Test-Path $vidReq) {
    & $py -m pip install --user --quiet -r $vidReq
    & $py -m playwright install chromium
  }
} else {
  Write-Host '파이썬 설치를 확인하지 못했습니다. 터미널을 새로 열고 다시 실행해 보세요.' -ForegroundColor Yellow
}

# 4. 파이썬 도구(uv): SkillSpector(스킬 · 플러그인 보안 검사, NVIDIA 공식) · Agent Reach(유튜브 · 깃허브 · 웹 읽기, 공식 배포 zip) · EarShot(효과음, 내 포크 · 12-14부터 듣기 기능까지 — 영상 분석용, PyTorch 약 1GB)
# 이름이 같은 PyPI 패키지는 다른 프로젝트라 꼭 아래 주소로. Agent Reach는 로그인 채널(X · 인스타 등)을 켜지 않는다(크롬 로그인 복사)
Step 'uv 도구: skillspector, agent-reach, earshot'
if (Test-Path $py) {
  & $py -m pip install --user --quiet uv
  $uvUser = Join-Path $env:APPDATA 'Python\Python312\Scripts\uv.exe'
  if (Test-Path $uvUser) { & $uvUser tool install uv }      # uv 를 ~\.local\bin 에 두어 PATH에서 찾게
  $bin = Join-Path $HOME '.local\bin'
  $uv = Join-Path $bin 'uv.exe'
  if (Test-Path $uv) {
    & $uv tool install --python 3.13 'git+https://github.com/NVIDIA/skillspector.git'
    & $uv tool install 'https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip'
    $ar = Join-Path $bin 'agent-reach.exe'
    if (Test-Path $ar) { & $ar setup | Out-Null }
    & $uv tool install "earshot[mcp,listen,measure,images] @ git+https://github.com/$me/earshot"
  } else {
    Write-Host 'uv 설치를 확인하지 못했습니다. 터미널을 새로 열고 다시 실행해 보세요.' -ForegroundColor Yellow
  }
}

# 영상 편집 스킬용 ffmpeg
if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) {
  Step 'ffmpeg'
  winget install --id Gyan.FFmpeg -e --silent --accept-package-agreements --accept-source-agreements
}

# 영상 분석 도구(12-14 사용자 「이거 깔자」 — 찾기 Agent Reach · 받기 yt-dlp · 보기 watch · 듣기 earshot · 만들기 OpenMontage)
# 받은 영상은 분석 · 참고용으로만(남의 영상을 그대로 다시 올리지 않기 — 저작권)
Step '영상 분석: yt-dlp · Deno · watch 플러그인 · OpenMontage'
foreach ($id in 'yt-dlp.yt-dlp', 'DenoLand.Deno') {
  winget install --id $id --exact --silent --accept-package-agreements --accept-source-agreements
}
claude plugin marketplace add bradautomates/claude-video
claude plugin install watch@claude-video --scope user
$om = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'OpenMontage'
if (-not (Test-Path $om)) {
  git clone -q https://github.com/OpenMontageInc/OpenMontage.git $om
  Push-Location $om
  py -3 -m venv .venv
  .\.venv\Scripts\python.exe -m pip install -q 'pip>=26.2.2'
  .\.venv\Scripts\python.exe -m pip install -q -r requirements.txt
  Push-Location remotion-composer; npm install --no-audit --no-fund; Pop-Location
  .\.venv\Scripts\python.exe -m pip install -q piper-tts
  if (-not (Test-Path .env)) { Copy-Item .env.example .env }
  Pop-Location
}

# VoiceStudio: 내 컴퓨터 안에서 목소리 만들기 · 받아쓰기(AGPL-3.0, 2026-12-27 사용자 「다른 기기 · 모든 터미널에서」)
# 공식 안내서의 스토어 판(마이크로소프트 서명). 스킬은 확인한 커밋(v0.6.3)으로 고정
# 기본 목소리 모델(OmniVoice)은 비상업용(CC-BY-NC). 모델은 앱을 처음 켤 때 직접 고른다(약 5~10GB)
Step 'VoiceStudio 앱 + 스킬'
winget install --id 9PDMFM4FG106 --source msstore --accept-package-agreements --accept-source-agreements --disable-interactivity
$vs = Join-Path $skills 'voicestudio'
New-Item -ItemType Directory -Force $vs | Out-Null
try {
  Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/debpalash/VoiceStudio/ff6506738292e7e176636712f827606db72f66bd/skills/voicestudio/SKILL.md' -OutFile (Join-Path $vs 'SKILL.md')
} catch { Write-Host "VoiceStudio 스킬 건너뜀: $_" -ForegroundColor Yellow }

# 같은 MCP를 제미나이(안티그래비티 · CLI) · Claude 데스크탑에도 넣기 (2026-12-13 사용자 「제미나이 · 다른 기기 데스크탑에서도 똑같은 MCP」)
Step 'MCP 복사: 제미나이 안티그래비티 · 제미나이 CLI · Claude 데스크탑'
$sync = Join-Path $env:TEMP 'sync-mcp.ps1'
try {
  Invoke-WebRequest -UseBasicParsing "https://raw.githubusercontent.com/$me/my-claude-setup/main/sync-mcp.ps1" -OutFile $sync
  powershell -NoProfile -ExecutionPolicy Bypass -File $sync
} catch { Write-Host "MCP 복사 건너뜀: $_" -ForegroundColor Yellow }

# 설치 끝 표시: 저장소를 열 때 자동 설치(bootstrap.ps1)가 다시 돌지 않게
$done = Join-Path $HOME '.claude\.my-claude-setup-done'
Get-Date -Format s | Set-Content -Encoding ascii $done
Remove-Item -Force (Join-Path $HOME '.claude\.my-claude-setup-running') -ErrorAction SilentlyContinue

Step '끝. 터미널과 Claude Code를 새로 켜세요.'
claude plugin list
