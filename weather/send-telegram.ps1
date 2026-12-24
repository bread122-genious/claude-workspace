# 받은 글을 텔레그램으로 보냅니다. get-weather.ps1 이 자동으로 부르므로 직접 실행할 필요는 없습니다.
# 봇 토큰과 채팅 번호는 상위 폴더의 .env 파일에서 읽습니다. (이 파일에 적지 마세요)
# 결과: 보냈으면 'sent', 아직 연결 전이면 'skipped', 실패하면 오류

param([Parameter(Mandatory)][string]$Text)

$ErrorActionPreference = 'Stop'
$EnvFile = Join-Path (Split-Path $PSScriptRoot -Parent) '.env'

$conf = @{}
if (Test-Path -LiteralPath $EnvFile) {
    foreach ($line in [IO.File]::ReadAllLines($EnvFile)) {
        if ($line -match '^\s*(TELEGRAM_\w+)\s*=\s*(.*)$') { $conf[$Matches[1]] = $Matches[2].Trim().Trim('"', "'") }
    }
}
$token = $conf['TELEGRAM_BOT_TOKEN']
$chat = $conf['TELEGRAM_CHAT_ID']
if (-not $token -or -not $chat) { return 'skipped' }

# 휴대폰 화면에서 줄이 깨지지 않도록 구분선을 빼고 빈칸을 줄임
$lines = $Text -split "`r?`n" | Where-Object { $_ -notmatch '^\s*[=-]{5,}\s*$' } |
    ForEach-Object { ($_.Trim() -replace '\s+', ' ') -replace ' :', ':' }
$body = @{ chat_id = $chat; text = ($lines -join "`n") } | ConvertTo-Json

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
try {
    Invoke-RestMethod -Method Post -Uri "https://api.telegram.org/bot$token/sendMessage" -TimeoutSec 20 `
        -ContentType 'application/json; charset=utf-8' -Body ([Text.Encoding]::UTF8.GetBytes($body)) | Out-Null
}
catch {
    # 오류 문구에 토큰이 섞여 나오지 않도록 가림
    throw $_.Exception.Message.Replace($token, '(토큰 숨김)')
}
return 'sent'
