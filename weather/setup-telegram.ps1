# 텔레그램 봇을 연결합니다. 처음 한 번만 실행하면 됩니다.
# 실행 방법: 이 파일을 마우스 오른쪽 버튼으로 클릭 > "PowerShell에서 실행"
# 봇 토큰과 채팅 번호는 상위 폴더의 .env 파일에만 저장됩니다.

$ErrorActionPreference = 'Stop'
$EnvFile = Join-Path (Split-Path $PSScriptRoot -Parent) '.env'
$token = ''

# .env 의 다른 내용은 그대로 두고 해당 값만 바꾸거나 추가
function Save-EnvValue($Name, $Value) {
    $lines = @()
    if (Test-Path -LiteralPath $EnvFile) { $lines = @([IO.File]::ReadAllLines($EnvFile)) }
    $lines = @($lines | Where-Object { $_ -notmatch "^\s*$Name\s*=" }) + "$Name=$Value"
    [IO.File]::WriteAllLines($EnvFile, [string[]]$lines, (New-Object Text.UTF8Encoding $false))
}

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    Write-Host ''
    Write-Host '=== 텔레그램 연결 ==='
    Write-Host 'BotFather 가 준 토큰을 붙여넣고 Enter를 누르세요. (화면에는 *** 로 보입니다)'
    $secure = Read-Host '토큰' -AsSecureString
    $token = (New-Object Net.NetworkCredential('', $secure)).Password.Trim()
    if ($token -notmatch '^\d+:[\w-]{30,}$') { throw '토큰 형식이 아닙니다. 숫자:영문 형태의 전체를 복사했는지 확인하세요.' }

    $api = "https://api.telegram.org/bot$token"
    $bot = (Invoke-RestMethod -Uri "$api/getMe" -TimeoutSec 20).result
    Write-Host "봇을 찾았습니다: @$($bot.username)"

    Write-Host ''
    Write-Host "텔레그램에서 @$($bot.username) 을 열고 [시작]을 누른 뒤, 아무 글이나 보내세요."
    Read-Host '보냈으면 Enter' | Out-Null

    $updates = @((Invoke-RestMethod -Uri "$api/getUpdates" -TimeoutSec 20).result)
    $msg = $updates | Where-Object { $_.message.chat.type -eq 'private' } | Select-Object -Last 1
    if (-not $msg) { throw '받은 글이 없습니다. 봇에게 글을 보낸 뒤 이 파일을 다시 실행하세요.' }

    $who = "$($msg.message.chat.last_name) $($msg.message.chat.first_name)".Trim()
    Write-Host "보낸 사람: $who / 내용: $($msg.message.text)"
    if ((Read-Host '본인이 맞으면 y 를 입력하세요').Trim() -ne 'y') { throw '연결을 취소했습니다. 저장하지 않았습니다.' }

    Save-EnvValue 'TELEGRAM_BOT_TOKEN' $token
    Save-EnvValue 'TELEGRAM_CHAT_ID' $msg.message.chat.id
    & (Join-Path $PSScriptRoot 'send-telegram.ps1') -Text '날씨 알림이 연결되었습니다.' | Out-Null
    Write-Host '연결했습니다. 텔레그램에 확인 메시지가 왔는지 보세요.'
}
catch {
    $m = $_.Exception.Message
    if ($token) { $m = $m.Replace($token, '(토큰 숨김)') }
    Write-Host "실패했습니다: $m"
}
Read-Host 'Enter를 누르면 창이 닫힙니다' | Out-Null
