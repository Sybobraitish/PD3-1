$date = Get-Date -Format "yyyy-MM-dd"
$zip = "$env:USERPROFILE\Documents\Atskaite_$date.zip"

Compress-Archive "$env:USERPROFILE\Documents\Errors.txt" $zip -Force

Write-Output ( (Get-Item $zip).Length / 1KB )