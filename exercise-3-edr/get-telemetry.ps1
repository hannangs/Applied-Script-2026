# get-telemetry.ps1
# Hamtar Windows Defender-handelser (Event ID 1116 = detektion, 1117 = atgard)

$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Windows Defender/Operational'
    Id      = 1116, 1117
} -MaxEvents 4 -ErrorAction SilentlyContinue

Write-Host "=== Windows Defender Telemetri (Event ID 1116 & 1117) ===" -ForegroundColor Cyan

if ($events) {
    $events | Format-List TimeCreated, Id, Message
} else {
    Write-Host "Inga logghandelser hittades i Windows Defender-loggen." -ForegroundColor Red
    Write-Host "(Norton 360 ar primart AV, sa Defenders realtidsskydd och logg ar inaktiva.)" -ForegroundColor Yellow
}