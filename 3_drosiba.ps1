 $status = Get-MpComputerStatus
 
 if ( -not $status.RealTimeProtectionEnabled -or $status.QuickSkanAge -gt 3) {
	Write-Host "Sistema ir apdraudeta!" -ForegroundColor Red
 } else {
	 Write-Host "Sistema ir drosa." -ForegroundColor Green
 }
