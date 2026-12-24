# 서울 강남구의 날씨와 미세먼지를 받아 같은 폴더의 weather.txt 에 덧붙입니다.
# 데이터: Open-Meteo (https://open-meteo.com) - API 키 필요 없음, 비상업적 용도 무료
# 실행 방법: 이 파일을 마우스 오른쪽 버튼으로 클릭 > "PowerShell에서 실행"

$ErrorActionPreference = 'Stop'
$OutFile = Join-Path $PSScriptRoot 'weather.txt'

# 강남구청 근처 좌표
$Lat = '37.5172'
$Lon = '127.0473'

# 날씨 코드(숫자)를 한국어로 바꾸는 표
$WeatherNames = @{
    0 = '맑음'; 1 = '대체로 맑음'; 2 = '구름 조금'; 3 = '흐림'
    45 = '안개'; 48 = '서리 안개'
    51 = '약한 이슬비'; 53 = '이슬비'; 55 = '강한 이슬비'
    56 = '약한 어는 이슬비'; 57 = '어는 이슬비'
    61 = '약한 비'; 63 = '비'; 65 = '강한 비'
    66 = '약한 어는 비'; 67 = '어는 비'
    71 = '약한 눈'; 73 = '눈'; 75 = '강한 눈'; 77 = '싸락눈'
    80 = '약한 소나기'; 81 = '소나기'; 82 = '강한 소나기'
    85 = '약한 소낙눈'; 86 = '강한 소낙눈'
    95 = '천둥번개'; 96 = '천둥번개와 우박'; 99 = '천둥번개와 강한 우박'
}

# 국내 등급 기준: 좋음 / 보통 / 나쁨 / 매우 나쁨
function Get-DustText($Value, $Good, $Normal, $Bad) {
    if ($null -eq $Value) { return '정보 없음' }
    $n = [math]::Round($Value, [MidpointRounding]::AwayFromZero)
    if ($n -le $Good) { $grade = '좋음 🔵' }
    elseif ($n -le $Normal) { $grade = '보통 🟢' }
    elseif ($n -le $Bad) { $grade = '나쁨 🟠' }
    else { $grade = '매우 나쁨 🔴' }
    return "$Value ㎍/㎥ → $grade"
}

function Add-Record($Lines) {
    $text = ($Lines -join "`r`n") + "`r`n`r`n"
    [IO.File]::AppendAllText($OutFile, $text, [Text.Encoding]::UTF8)
    Write-Host $text
}

$now = Get-Date -Format 'yyyy-MM-dd HH:mm'

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    $place = "latitude=$Lat&longitude=$Lon&timezone=Asia%2FSeoul"
    $w = Invoke-RestMethod -TimeoutSec 20 -Uri ("https://api.open-meteo.com/v1/forecast?$place&forecast_days=1&wind_speed_unit=ms" +
        '&current=temperature_2m,apparent_temperature,relative_humidity_2m,weather_code,wind_speed_10m,precipitation' +
        '&daily=temperature_2m_max,temperature_2m_min,precipitation_probability_max')
    $a = Invoke-RestMethod -TimeoutSec 20 -Uri "https://air-quality-api.open-meteo.com/v1/air-quality?$place&current=pm10,pm2_5"

    $c = $w.current
    $d = $w.daily
    if ($null -eq $c.temperature_2m) { throw '날씨 값이 비어 있습니다.' }

    $name = $WeatherNames[[int]$c.weather_code]
    if (-not $name) { $name = "알 수 없음(코드 $($c.weather_code))" }

    $record = @(
        ('=' * 48)
        "  서울 강남구 날씨 정보  [$now]"
        ('=' * 48)
        "  날씨     : $name"
        "  기온     : $($c.temperature_2m)°C (체감 $($c.apparent_temperature)°C)"
        "  최저/최고: $($d.temperature_2m_min[0])°C / $($d.temperature_2m_max[0])°C"
        "  습도     : $($c.relative_humidity_2m)%"
        "  강수량   : $($c.precipitation) mm (오늘 강수확률 $($d.precipitation_probability_max[0])%)"
        "  풍속     : $($c.wind_speed_10m) m/s"
        ('-' * 48)
        "  미세먼지  (PM10) : $(Get-DustText $a.current.pm10 30 80 150)"
        "  초미세먼지(PM2.5): $(Get-DustText $a.current.pm2_5 15 35 75)"
        ('=' * 48)
    )
}
catch {
    Add-Record @("[$now] 가져오기 실패: $($_.Exception.Message)")
    exit 1
}

Add-Record $record

# 텔레그램으로 보내기 (아직 연결하지 않았으면 건너뜀)
try {
    $result = & (Join-Path $PSScriptRoot 'send-telegram.ps1') -Text ($record -join "`n")
    if ($result -eq 'sent') { Write-Host '텔레그램: 보냈습니다.' }
    else { Write-Host '텔레그램: 아직 연결하지 않아 건너뛰었습니다. (setup-telegram.ps1 실행)' }
}
catch {
    Add-Record @("[$now] 텔레그램 전송 실패: $($_.Exception.Message)")
    exit 1
}
