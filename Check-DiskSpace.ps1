

param(
    [string]$DriveLetter = "C",
    [int]$ThresholdGB = 20 # Threshold in GB
)

$drive = Get-PSDrive -Name $DriveLetter -ErrorAction SilentlyContinue

if ($null -eq $drive) {
    Write-Warning "Drive '$DriveLetter' not found."
    exit
}

$freeSpaceBytes = $drive.Free
$freeSpaceGB = [Math]::Round($freeSpaceBytes / 1GB, 2)

if ($freeSpaceGB -lt $ThresholdGB) {
    Write-Host "WARNING: Free space on drive $DriveLetter is $freeSpaceGB GB, which is below the threshold of $ThresholdGB GB." -ForegroundColor Yellow
    # You could add email notification here, e.g.:
    # Send-MailMessage -From "alerts@yourdomain.com" -To "admin@yourdomain.com" -Subject "Low Disk Space Alert: $DriveLetter" -Body "Free space on $DriveLetter is $freeSpaceGB GB." -SmtpServer "your.smtp.server"
} else {
    Write-Host "Free space on drive $DriveLetter is $freeSpaceGB GB (OK)." -ForegroundColor Green
}