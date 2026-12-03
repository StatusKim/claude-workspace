# 매일 날씨 + 미세먼지 정보를 weather.txt 에 이어서 저장하는 스크립트
# 데이터 출처: Open-Meteo (무료, API 키 불필요) https://open-meteo.com
# 미세먼지 등급: 환경부 기준 (PM10: 30/80/150, PM2.5: 15/35/75)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# 결과 파일: 이 스크립트와 같은 폴더의 weather.txt
$OutFile = Join-Path $PSScriptRoot 'weather.txt'

# 조회할 지역 (이름, 위도, 경도) — 구청 부근 좌표
$Regions = @(
    @{ Name = '인천 서해구'; Lat = 37.5455; Lon = 126.6760 },
    @{ Name = '서울 강서구'; Lat = 37.5509; Lon = 126.8497 }
)

# 날씨 코드(WMO) → 한국어
function Get-SkyText([int]$code) {
    switch ($code) {
        0 { '맑음' }
        { $_ -in 1, 2 } { '구름 조금' }
        3 { '흐림' }
        { $_ -in 45, 48 } { '안개' }
        { $_ -in 51, 53, 55, 56, 57 } { '이슬비' }
        { $_ -in 61, 63, 65, 66, 67, 80, 81, 82 } { '비' }
        { $_ -in 71, 73, 75, 77, 85, 86 } { '눈' }
        { $_ -in 95, 96, 99 } { '뇌우' }
        default { "알 수 없음($code)" }
    }
}

# 미세먼지 등급 (환경부 기준)
function Get-PmGrade([double]$value, [double[]]$limits) {
    if ($value -le $limits[0]) { '좋음' }
    elseif ($value -le $limits[1]) { '보통' }
    elseif ($value -le $limits[2]) { '나쁨' }
    else { '매우나쁨' }
}

$now = Get-Date -Format 'yyyy-MM-dd (ddd) HH:mm'
$lines = @()
$lines += '=' * 50
$lines += "[$now] 날씨·미세먼지"
$lines += '=' * 50

foreach ($r in $Regions) {
    try {
        $wUrl = "https://api.open-meteo.com/v1/forecast?latitude=$($r.Lat)&longitude=$($r.Lon)" +
                "&current=temperature_2m,apparent_temperature,relative_humidity_2m,weather_code,wind_speed_10m" +
                "&daily=temperature_2m_max,temperature_2m_min,precipitation_probability_max" +
                "&timezone=Asia%2FSeoul&forecast_days=1&wind_speed_unit=ms"
        $aUrl = "https://air-quality-api.open-meteo.com/v1/air-quality?latitude=$($r.Lat)&longitude=$($r.Lon)" +
                "&current=pm10,pm2_5&timezone=Asia%2FSeoul"

        $w = Invoke-RestMethod -Uri $wUrl -TimeoutSec 30
        $a = Invoke-RestMethod -Uri $aUrl -TimeoutSec 30

        $pm10 = [math]::Round($a.current.pm10)
        $pm25 = [math]::Round($a.current.pm2_5)

        $lines += "■ $($r.Name)"
        $lines += "  하늘     : $(Get-SkyText $w.current.weather_code)"
        $lines += "  현재기온 : $($w.current.temperature_2m)°C (체감 $($w.current.apparent_temperature)°C)"
        $lines += "  최저/최고: $($w.daily.temperature_2m_min[0])°C / $($w.daily.temperature_2m_max[0])°C"
        $lines += "  강수확률 : $($w.daily.precipitation_probability_max[0])%"
        $lines += "  습도     : $($w.current.relative_humidity_2m)%   바람: $($w.current.wind_speed_10m) m/s"
        $lines += "  미세먼지 : PM10 $pm10 ㎍/㎥ ($(Get-PmGrade $pm10 @(30, 80, 150)))"
        $lines += "  초미세먼지: PM2.5 $pm25 ㎍/㎥ ($(Get-PmGrade $pm25 @(15, 35, 75)))"
    }
    catch {
        $lines += "■ $($r.Name)"
        $lines += "  [오류] 정보를 가져오지 못했어요: $($_.Exception.Message)"
    }
    $lines += ''
}

# weather.txt 맨 아래에 이어서 쓰기 (UTF-8)
$text = ($lines -join "`r`n") + "`r`n"
[IO.File]::AppendAllText($OutFile, $text, (New-Object Text.UTF8Encoding($true)))

Write-Output $text
