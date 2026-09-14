# ============================================================
# FULL SYSTEM RESTART
# ============================================================

Write-Host "🔄 RESTARTING CYBERDECK..." -ForegroundColor Cyan

# Stop everything
Stop-Job -Name CyberdeckDaemon -ErrorAction SilentlyContinue
Stop-Job -Name AegentixNode -ErrorAction SilentlyContinue
taskkill /F /IM jb-daemon.exe 2>$null
taskkill /F /IM node.exe 2>$null

# Wait for cleanup
Start-Sleep -Seconds 2

# Start daemon
Start-Job -Name CyberdeckDaemon -ScriptBlock { & "C:\Aegentix\jetpackbrains\jb-daemon.exe" }

# Wait for daemon to initialize
Start-Sleep -Seconds 3

# Start node
Start-Job -Name AegentixNode -ScriptBlock { & "C:\Aegentix\node.exe" }

# Check status
Start-Sleep -Seconds 2
cyber-status