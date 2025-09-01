

param(
    [string]$Path = "C:\Logs", # Default path to clean
    [int]$DaysOld = 30         # Files older than this many days will be deleted
)

if (-not (Test-Path $Path -PathType Container)) {
    Write-Warning "Path '$Path' does not exist or is not a directory."
    exit
}

$cutoffDate = (Get-Date).AddDays(-$DaysOld)

Write-Host "Searching for log files older than $DaysOld days in '$Path'..."

Get-ChildItem -Path $Path -Include *.log, *.txt -Recurse |
Where-Object { $_.LastWriteTime -lt $cutoffDate -and -not $_.PSIsContainer } |
ForEach-Object {
    Write-Host "Deleting old log file: $($_.FullName)" -ForegroundColor Red
    Remove-Item -Path $_.FullName -Force -Confirm:$false
}

Write-Host "Log cleanup complete." -ForegroundColor Green