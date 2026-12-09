# PC 작업 스케줄러가 매일 07:05에 실행: GitHub에 브리핑 워크플로 실행을 요청한다.
# 절전에서 깨어난 직후에는 네트워크가 아직 없을 수 있어 최대 10번(약 10분) 재시도한다.
# 오늘 브리핑이 이미 있으면 워크플로 쪽에서 알아서 건너뛴다. 기록: trigger.log
$gh = "C:\Program Files\GitHub CLI\gh.exe"
$log = Join-Path $PSScriptRoot "trigger.log"

for ($i = 1; $i -le 10; $i++) {
    $out = & $gh workflow run daily.yml -R Akebimdru/it-morning-brief 2>&1
    if ($LASTEXITCODE -eq 0) {
        Add-Content -Path $log -Encoding utf8 -Value "$(Get-Date -Format s) ok (try $i)"
        exit 0
    }
    Add-Content -Path $log -Encoding utf8 -Value "$(Get-Date -Format s) fail (try $i): $out"
    Start-Sleep -Seconds 60
}
exit 1
