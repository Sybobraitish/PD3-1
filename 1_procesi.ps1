$proc = Get-Process | Where-Object {$_.Name -ne "svchost"} |
Sort-Object WorkingSet -Descending | Select-Object -First 5

Write-Output "Top 5 procesu total RAM: $([math]::Round($sum,2)) MB"
$sum = ($proc | Measure-Object WorkingSet -Sum).Sum / 1MB