# 매일 아침 9시에 get-weather.ps1 이 자동으로 실행되도록 Windows 작업 스케줄러에 등록하거나 해제합니다.
# 실행 방법: 이 파일을 마우스 오른쪽 버튼으로 클릭 > "PowerShell에서 실행" > 번호 입력
# 폴더 이름이나 위치를 바꾸면 이 파일을 다시 실행해서 새로 등록하세요.

param([switch]$Preview)   # -Preview: 등록하지 않고 설정만 보여줌

$ErrorActionPreference = 'Stop'
$TaskName = 'GangnamWeather'
$RunAt = '09:00'
$Script = Join-Path $PSScriptRoot 'get-weather.ps1'

function New-WeatherTask {
    if (-not (Test-Path -LiteralPath $Script)) { throw "get-weather.ps1 을 찾을 수 없습니다: $Script" }
    $user = [Security.Principal.WindowsIdentity]::GetCurrent().Name
    $action = New-ScheduledTaskAction -Execute 'powershell.exe' `
        -Argument "-NoProfile -ExecutionPolicy RemoteSigned -WindowStyle Hidden -File `"$Script`""
    $trigger = New-ScheduledTaskTrigger -Daily -At $RunAt
    # 9시에 PC가 꺼져 있었으면 켠 뒤에 실행하고, 배터리 사용 중에도 실행
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries `
        -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
    # 로그인한 상태에서 일반 권한으로 실행 (비밀번호 저장 안 함)
    $principal = New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Limited
    New-ScheduledTask -Action $action -Trigger $trigger -Settings $settings -Principal $principal `
        -Description '매일 아침 서울 강남구 날씨와 미세먼지를 weather.txt 에 저장'
}

if ($Preview) {
    $task = New-WeatherTask
    Write-Host "[미리보기] 등록하지 않았습니다."
    Write-Host "이름: $TaskName / 시간: 매일 $RunAt"
    Write-Host "실행: $($task.Actions[0].Execute) $($task.Actions[0].Arguments)"
    exit 0
}

try {
    $old = Get-ScheduledTask -TaskName $TaskName -TaskPath '\' -ErrorAction SilentlyContinue
    Write-Host ''
    Write-Host '=== 강남구 날씨 자동 저장 예약 ==='
    if ($old) { Write-Host '현재 상태: 등록되어 있음' } else { Write-Host '현재 상태: 등록되지 않음' }
    Write-Host "  1. 매일 $RunAt 에 실행되도록 등록"
    Write-Host '  2. 등록 해제'
    Write-Host '  그 외: 아무것도 하지 않고 끝내기'
    $choice = (Read-Host '번호를 입력하세요').Trim()

    if ($choice -eq '1') {
        Register-ScheduledTask -TaskName $TaskName -TaskPath '\' -InputObject (New-WeatherTask) -Force | Out-Null
        $next = (Get-ScheduledTaskInfo -TaskName $TaskName -TaskPath '\').NextRunTime
        Write-Host "등록했습니다. 다음 실행: $next"
    }
    elseif ($choice -eq '2') {
        if ($old) {
            Unregister-ScheduledTask -TaskName $TaskName -TaskPath '\' -Confirm:$false
            Write-Host '등록을 해제했습니다. weather.txt 기록은 그대로 있습니다.'
        }
        else { Write-Host '등록된 예약이 없습니다.' }
    }
    else { Write-Host '아무것도 바꾸지 않았습니다.' }
}
catch {
    Write-Host "실패했습니다: $($_.Exception.Message)"
}
Read-Host 'Enter를 누르면 창이 닫힙니다' | Out-Null
