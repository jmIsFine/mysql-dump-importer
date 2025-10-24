# ============================================================
# Script: import_large_mysql_dump.ps1
# Purpose: Import a large MySQL dump into a local or remote MySQL/MariaDB server
# File: deduplication_backup_10242025.sql
# ============================================================

# ---- Configuration ----
$DBHost = "localhost"
$DBUser = "root"
$DBPass = ""
$DBName = "deduplication_backup_10242025"
$SQLFile = "deduplication_backup_10242025.sql"
$LogFile = "import_$(Get-Date -Format 'yyyyMMdd_HHmmss').log"

# ---- Check if file exists ----
if (-not (Test-Path $SQLFile)) {
    Write-Host "❌ Error: SQL file not found: $SQLFile" -ForegroundColor Red
    exit 1
}

# ---- Start import ----
Write-Host "🚀 Starting import of $SQLFile into database $DBName..."
$startTime = Get-Date

# ---- Run MySQL import ----
# Note: Requires MySQL client tools installed (e.g., mysql.exe in PATH)
$mysqlCmd = "mysql.exe"
$arguments = @(
    "--user=$DBUser",
    "--password=$DBPass",
    "--host=$DBHost",
    "--database=$DBName",
    "--max_allowed_packet=1G",
    "--net_buffer_length=1000000",
    "--local-infile=1",
    "--compress",
    "--verbose"
)

Start-Process -FilePath $mysqlCmd -ArgumentList $arguments -RedirectStandardInput $SQLFile -RedirectStandardOutput $LogFile -Wait

# ---- Completion summary ----
$endTime = Get-Date
$elapsed = ($endTime - $startTime).TotalSeconds
Write-Host "✅ Import complete in $elapsed seconds. Log saved to $LogFile"
