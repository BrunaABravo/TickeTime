$counterFile = ".commit_count"

if (!(Test-Path $counterFile)) {
    Set-Content $counterFile "0"
}

$commitNumber = Get-Content $counterFile | ForEach-Object { [int]$_ }

$commitNumber++

Set-Content $counterFile $commitNumber

$username = $env:USERNAME

$msg = "commit #$commitNumber by $username"

Write-Host "Enviar: $msg"

git add .
git commit -m "$msg"
git push
