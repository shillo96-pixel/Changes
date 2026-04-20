# Phase 1, Task 1.1: Comprehensive scan of known Claude locations
# Purpose: Create inventory of all Claude-related files

param(
    [string]$OutputPath = ".\scan_results.json"
)

$ErrorActionPreference = "SilentlyContinue"
$WarningPreference = "SilentlyContinue"

# Known Claude locations to scan
$knownLocations = @(
    "C:\Users\user\.claude",
    "C:\Users\user\dev\system15-ui\.claude",
    "C:\Users\user\שלנו\.claude",
    "C:\Users\user\שלנו\מערכת מסחר מלאה\.claude",
    "C:\Users\user\שלנו\מערכת מסחר מלאה\system15-claude-v2\.claude",
    "C:\Users\user\AppData\Local\Packages",
    "C:\Users\user\AppData\Roaming\Claude",
    "C:\Users\user\.vscode\extensions",
    "C:\Users\user\AppData\Local\claude-cli-nodejs",
    "C:\Program Files\WindowsApps"
)

$filesByLocation = @{}
$totalFiles = 0
$errors = @()

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Phase 1, Task 1.1: Scanning Known Locations" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

foreach ($location in $knownLocations) {
    if (Test-Path $location) {
        Write-Host "Scanning: $location" -ForegroundColor Green

        try {
            $files = @()
            Get-ChildItem -Path $location -Recurse -Force -ErrorAction SilentlyContinue | ForEach-Object {
                $files += @{
                    FullPath = $_.FullName
                    Name = $_.Name
                    Type = if ($_.PSIsContainer) { "Directory" } else { "File" }
                    Size = $_.Length
                    Modified = $_.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss")
                    Extension = $_.Extension
                }
            }

            $filesByLocation[$location] = @{
                Found = $true
                FileCount = $files.Count
                Files = $files
            }

            $totalFiles += $files.Count
            Write-Host "  Found: $($files.Count) items" -ForegroundColor Green
        }
        catch {
            $filesByLocation[$location] = @{
                Found = $true
                Error = $_.Exception.Message
                FileCount = 0
            }
            $errors += "Error scanning $location : $($_.Exception.Message)"
            Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
    else {
        $filesByLocation[$location] = @{
            Found = $false
            FileCount = 0
        }
        Write-Host "  Not found" -ForegroundColor Yellow
    }
}

# Create summary
$summary = @{
    ScanDate = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    TotalLocationsChecked = $knownLocations.Count
    TotalLocationsFound = ($filesByLocation.Values | Where-Object { $_.Found } | Measure-Object).Count
    TotalFiles = $totalFiles
    Errors = $errors
    LocationDetails = $filesByLocation
}

# Output to JSON
$summary | ConvertTo-Json -Depth 10 | Out-File -Encoding UTF8 -FilePath $OutputPath

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Scan Complete" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Total files discovered: $totalFiles" -ForegroundColor Cyan
Write-Host "Output saved to: $OutputPath" -ForegroundColor Cyan
Write-Host ""

return $summary
