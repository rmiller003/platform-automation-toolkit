
# Foreseer Service Auto-Restart Script
# Checks Foreseer status and restarts if stopped

$serviceName = "Foreseer"
$smtpServer = "mail.company.com"
$emailFrom = "automation@company.com"
$emailTo = "platformteam@company.com"

$service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
if ($null -eq $service) {
    Write-Output "Service $serviceName not found."
    exit 1
}

if ($service.Status -ne "Running") {
    Restart-Service -Name $serviceName -Force
    Start-Sleep -Seconds 10
    $newStatus = (Get-Service -Name $serviceName).Status
    $subject = "Foreseer Service Restarted on $(hostname)"
    $body = "The Foreseer service was restarted at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss'). New status: $newStatus."
    Send-MailMessage -To $emailTo -From $emailFrom -Subject $subject -Body $body -SmtpServer $smtpServer
    Write-Output "Restarted Foreseer service and sent notification."
} else {
    Write-Output "Foreseer service running normally."
}
