# ==========================================================
# Windows Endpoint Security Event Log Triage Queries
# Run in an elevated PowerShell prompt
# ==========================================================

# 1. Last 20 Failed Logon Attempts (Event ID 4625)
Write-Host "`n[+] Recent Failed Logons (Event ID 4625):" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4625} -MaxEvents 20 -ErrorAction SilentlyContinue |
    Select-Object TimeCreated, Id, Message | Format-Table -AutoSize

# 2. Recently Created Local User Accounts (Event ID 4720)
Write-Host "`n[+] New Local Accounts Created (Event ID 4720):" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4720} -MaxEvents 10 -ErrorAction SilentlyContinue |
    Select-Object TimeCreated, Id, Message | Format-Table -AutoSize

# 3. Newly Installed Windows Services (Event ID 7045)
Write-Host "`n[+] Newly Installed Services (Event ID 7045):" -ForegroundColor Yellow
Get-WinEvent -FilterHashtable @{LogName='System'; Id=7045} -MaxEvents 10 -ErrorAction SilentlyContinue |
    Select-Object TimeCreated, Id, Message | Format-Table -AutoSize

# 4. Check for Cleared Security Logs (Event ID 1102)
Write-Host "`n[+] Security Log Clearing Events (Event ID 1102):" -ForegroundColor Red
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=1102} -MaxEvents 5 -ErrorAction SilentlyContinue |
    Select-Object TimeCreated, Id, Message | Format-Table -AutoSize
