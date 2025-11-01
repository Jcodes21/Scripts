# Save system info to a file on the desktop
$OutputFile = "$env:USERPROFILE\Desktop\SystemInfo_$env:COMPUTERNAME.txt"

# Collect system info
$SysInfo = @()
$SysInfo += "=== System Information ==="
$SysInfo += "Computer Name: $env:COMPUTERNAME"
$SysInfo += "User Name: $env:USERNAME"
$SysInfo += "OS Version: $(Get-CimInstance Win32_OperatingSystem | Select-Object -ExpandProperty Caption)"
$SysInfo += "System Uptime: $(Get-Uptime)"
$SysInfo += "IP Address: $(Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.InterfaceAlias -notlike "*Loopback*"} | Select-Object -ExpandProperty IPAddress)"
$SysInfo += "Installed RAM: $(Get-CimInstance Win32_ComputerSystem | Select-Object -ExpandProperty TotalPhysicalMemory)"
$SysInfo += "Last Boot Time: $(Get-CimInstance Win32_OperatingSystem | Select-Object -ExpandProperty LastBootUpTime)"
$SysInfo += "Logged-in Users: $(query user)"

# Write to file
$SysInfo | Out-File -FilePath $OutputFile -Encoding UTF8

# Notify user
Write-Host "System information saved to $OutputFile"
