$date = winget upgrade
$count = ($date | Select-String "Available").Count
Write-Output "Sistema ir $count Programmas, kuras nepieciesams atjauninat."