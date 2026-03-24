$errors = Get-EventLog -LogName System -EntryType Error -After (Get-Date).AddDays(-7)

$file = "$env:USERPROFILE\Documents\Errors.txt"

if ($errors.Count -gt 10) {
    "[KRITISKI] Sistema ir nestabila!" | Out-File $file
} else {
    "[OK] Kludu limenis normals." | Out-File $file
}

$errors | ForEach-Object {
    "$($_.TimeGenerated) - $($_.Message)"
} | Out-File $file -Append