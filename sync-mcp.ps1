# Claude Code에 깔린 MCP 목록을 다른 AI 도구에도 똑같이 넣기 (Windows PowerShell)
# 쓰는 법: powershell -ExecutionPolicy Bypass -File sync-mcp.ps1   (setup.ps1 이 마지막에 돌린다)
#
# 원본: ~\.claude.json 의 mcpServers (Claude Code user 범위) + Playwright/EarShot(플러그인·로컬 설치분 보강)
# 넣는 곳 (있는 설정은 지우지 않고, 같은 이름만 바꿈 · 내용이 달라질 때만 .bak-날짜 로 남김):
#   - 제미나이 안티그래비티 공통(CLI agy · 2.0 · IDE): ~\.gemini\config\mcp_config.json      (원격은 serverUrl)
#   - 제미나이 안티그래비티 앱:                         ~\.gemini\antigravity\mcp_config.json (원격은 serverUrl)
#   - 제미나이 CLI:                                     ~\.gemini\settings.json               (원격은 httpUrl)
#   - Claude 데스크탑:                                  %APPDATA%\Claude\claude_desktop_config.json (내 컴퓨터 MCP만)
# 로그인(구글 · 노션 · 캔바 등)은 각 도구에서 처음 쓸 때 한 번씩 한다. 비밀값은 옮기지 않는다(환경변수로 둔 키는 그대로 환경변수).

$ErrorActionPreference = 'Stop'
$stamp = Get-Date -Format 'yyyyMMdd-HHmm'
$utf8 = New-Object System.Text.UTF8Encoding $false

function Read-Json($p) {
  if (Test-Path $p) {
    $t = [IO.File]::ReadAllText($p, $utf8)
    if ($t.Trim()) { return $t | ConvertFrom-Json }
  }
  return [pscustomobject]@{}
}
function Save-Json($p, $obj) {
  New-Item -ItemType Directory -Force (Split-Path $p) | Out-Null
  $newText = $obj | ConvertTo-Json -Depth 20
  if (Test-Path $p) {
    $oldText = [IO.File]::ReadAllText($p, $utf8)
    if ($oldText -eq $newText) {
      Write-Host "  변경 없음: $p"
      return
    }
    Copy-Item $p "$p.bak-$stamp"
  }
  [IO.File]::WriteAllText($p, $newText, $utf8)
  Write-Host "  저장: $p"
}
function Set-Servers($cfg, $servers, [bool]$keepDisabledFlag = $false) {
  if (-not $cfg.PSObject.Properties['mcpServers']) { $cfg | Add-Member mcpServers ([pscustomobject]@{}) }
  foreach ($k in $servers.Keys) {
    $prevDisabled = $false
    if ($keepDisabledFlag -and $cfg.mcpServers.PSObject.Properties[$k]) {
      $oldEntry = $cfg.mcpServers.$k
      if ($oldEntry.PSObject.Properties['disabled']) { $prevDisabled = [bool]$oldEntry.disabled }
    }
    if ($cfg.mcpServers.PSObject.Properties[$k]) { $cfg.mcpServers.PSObject.Properties.Remove($k) }
    $entry = $servers[$k]
    if ($keepDisabledFlag -and -not $entry.PSObject.Properties['disabled']) {
      $copy = [ordered]@{}
      foreach ($prop in $entry.PSObject.Properties) { $copy[$prop.Name] = $prop.Value }
      $copy['disabled'] = $prevDisabled
      $entry = [pscustomobject]$copy
    }
    $cfg.mcpServers | Add-Member $k $entry
  }
}

# .claude.json 에는 대소문자만 다른 폴더 이름 키가 있어 ConvertFrom-Json 이 실패한다 → 대소문자를 구분하는 읽기로 mcpServers 만 꺼냄
Add-Type -AssemblyName System.Web.Extensions
$js = New-Object System.Web.Script.Serialization.JavaScriptSerializer
$js.MaxJsonLength = [int]::MaxValue
$cj = Join-Path $HOME '.claude.json'
$src = $null
if (Test-Path $cj) {
  $ms = $js.DeserializeObject([IO.File]::ReadAllText($cj, $utf8))['mcpServers']
  if ($ms) { $src = $js.Serialize($ms) | ConvertFrom-Json }
}
if (-not $src) { Write-Host 'Claude Code MCP 목록이 없습니다(setup.ps1 먼저).' -ForegroundColor Yellow; exit 1 }

$stdio = [ordered]@{}; $remote = [ordered]@{}
foreach ($p in $src.PSObject.Properties) {
  $v = $p.Value
  if ($v.url) { $remote[$p.Name] = $v.url; continue }
  $e = [ordered]@{ command = $v.command; args = @($v.args) }
  if ($v.env) { $e.env = $v.env }
  $stdio[$p.Name] = [pscustomobject]$e
}
if (-not $stdio.Contains('playwright')) {
  $stdio['playwright'] = [pscustomobject]@{ command = 'cmd'; args = @('/c', 'npx', '-y', '@playwright/mcp@latest') }
}
$earshotExe = Join-Path $HOME '.local\bin\earshot.exe'
if ((-not $stdio.Contains('earshot')) -and (Test-Path $earshotExe)) {
  $stdio['earshot'] = [pscustomobject]@{
    command = $earshotExe
    args    = @('mcp')
    env     = [pscustomobject]@{ EARSHOT_THREADS = '3' }
  }
}
Write-Host ("내 컴퓨터 MCP {0}개: {1}" -f $stdio.Count, ($stdio.Keys -join ', '))
Write-Host ("원격 MCP {0}개: {1}" -f $remote.Count, ($remote.Keys -join ', '))

# 제미나이 안티그래비티 공통(CLI agy · 2.0 · IDE) + 안티그래비티 앱
foreach ($agPath in @(
  (Join-Path $HOME '.gemini\config\mcp_config.json'),
  (Join-Path $HOME '.gemini\antigravity\mcp_config.json')
)) {
  $cfg = Read-Json $agPath; $all = [ordered]@{}
  foreach ($k in $stdio.Keys) { $all[$k] = $stdio[$k] }
  foreach ($k in $remote.Keys) { $all[$k] = [pscustomobject]@{ serverUrl = $remote[$k] } }
  $useDisabled = ($agPath -like '*\.gemini\config\mcp_config.json')
  Set-Servers $cfg $all $useDisabled
  Save-Json $agPath $cfg
}

# 제미나이 CLI
$gc = Join-Path $HOME '.gemini\settings.json'
$cfg = Read-Json $gc; $all = [ordered]@{}
foreach ($k in $stdio.Keys) { $all[$k] = $stdio[$k] }
foreach ($k in $remote.Keys) { $all[$k] = [pscustomobject]@{ httpUrl = $remote[$k] } }
Set-Servers $cfg $all; Save-Json $gc $cfg

# Claude 데스크탑 (내 컴퓨터 MCP만)
$cd = Join-Path $env:APPDATA 'Claude\claude_desktop_config.json'
$cfg = Read-Json $cd
Set-Servers $cfg $stdio; Save-Json $cd $cfg

Write-Host "`n끝. 각 앱을 다시 켜면 MCP가 보입니다." -ForegroundColor Cyan
Write-Host 'Claude 데스크탑의 원격 MCP는 claude.ai → 설정 → 커넥터 → 「사용자 지정 커넥터 추가」에 아래 주소를 넣으세요(계정에 한 번이면 모든 기기):'
foreach ($k in $remote.Keys) { Write-Host ("  {0,-18} {1}" -f $k, $remote[$k]) }
