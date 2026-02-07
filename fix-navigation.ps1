# Fix Navigation Bars - Proper Replacement Script
# This script extracts the correct navigation from index.html and replaces broken navigation in all other files

$sourceFile = "c:\My Web Sites\vetro dmeo\index.html"
$workingDir = "c:\My Web Sites\vetro dmeo"

Write-Host "=== Navigation Bar Fix Script ===" -ForegroundColor Cyan
Write-Host ""

# Read the source file to extract correct navigation
$sourceContent = Get-Content $sourceFile -Raw

# Extract the correct navigation structure from index.html
# Pattern: from <ul class="navbar-nav mx-auto" id="menu"> to its corresponding closing </ul>
$navStart = '<ul class="navbar-nav mx-auto" id="menu">'
$navEnd = '</ul>'

$startIndex = $sourceContent.IndexOf($navStart)
if ($startIndex -eq -1) {
    Write-Host "ERROR: Could not find navigation start tag in index.html" -ForegroundColor Red
    exit 1
}

# Find the matching closing </ul> tag - we need to count nested <ul> tags
$tempContent = $sourceContent.Substring($startIndex)
$ulCount = 0
$endIndex = -1

for ($i = 0; $i -lt $tempContent.Length; $i++) {
    if ($tempContent.Substring($i, 4) -eq '<ul>') {
        $ulCount++
    }
    elseif ($tempContent.Substring($i, 5) -eq '</ul>') {
        if ($ulCount -eq 0) {
            # This is the closing tag for navbar-nav
            $endIndex = $i + 5
            break
        }
        else {
            $ulCount--
        }
    }
}

if ($endIndex -eq -1) {
    Write-Host "ERROR: Could not find navigation end tag in index.html" -ForegroundColor Red
    exit 1
}

$correctNavigation = $tempContent.Substring(0, $endIndex)
Write-Host "Successfully extracted correct navigation from index.html ($($correctNavigation.Length) characters)" -ForegroundColor Green
Write-Host ""

# Get all HTML files except index.html and about.html (which is already correct)
$filesToFix = Get-ChildItem -Path $workingDir -Filter "*.html" | Where-Object { $_.Name -notin @('index.html', 'about.html') }

$successCount = 0
$failCount = 0

foreach ($file in $filesToFix) {
    try {
        $content = Get-Content $file.FullName -Raw
        
        # Find the broken navigation section
        $fileNavStart = $content.IndexOf($navStart)
        
        if ($fileNavStart -eq -1) {
            Write-Host "SKIP: $($file.Name) - No navigation found" -ForegroundColor Yellow
            continue
        }
        
        # Find where the broken navigation ends - look for the nav-menu-wrapper closing div
        # The broken nav has duplicate </ul> tags, so we need to find the end of nav-menu-wrapper
        $afterNavStart = $content.Substring($fileNavStart)
        
        # Find the closing </div> that matches nav-menu-wrapper
        # We'll look for the pattern: </ul> followed by </div> (with possible extra tags in between)
        $searchPattern = '</div>'
        $searchStart = $afterNavStart.IndexOf($navStart) + $navStart.Length
        
        # Count <div> and </div> to find the matching closing tag for nav-menu-wrapper
        $divCount = -1  # Start at -1 because we start after nav-menu-wrapper opening
        $navEndPos = -1
        
        for ($i = $searchStart; $i -lt ($afterNavStart.Length - 10); $i++) {
            if ($afterNavStart.Substring($i, 5) -eq '<div ') {
                $divCount++
            }
            elseif ($afterNavStart.Substring($i, 6) -eq '</div>') {
                if ($divCount -eq 0) {
                    # This is the closing tag for nav-menu-wrapper
                    $navEndPos = $i
                    break
                }
                else {
                    $divCount--
                }
            }
        }
        
        if ($navEndPos -eq -1) {
            Write-Host "FAIL: $($file.Name) - Could not find navigation end" -ForegroundColor Red
            $failCount++
            continue
        }
        
        # Extract everything before and after the broken navigation
        $beforeNav = $content.Substring(0, $fileNavStart)
        $afterNav = $content.Substring($fileNavStart + $navEndPos)
        
        # Reconstruct the file with correct navigation
        $newContent = $beforeNav + $correctNavigation + $afterNav
        
        # Write the corrected content back to file
        Set-Content -Path $file.FullName -Value $newContent -NoNewline
        
        Write-Host "SUCCESS: $($file.Name)" -ForegroundColor Green
        $successCount++
    }
    catch {
        Write-Host "FAIL: $($file.Name) - $($_.Exception.Message)" -ForegroundColor Red
        $failCount++
    }
}

Write-Host ""
Write-Host "=== Fix Complete ===" -ForegroundColor Cyan
Write-Host "Successfully fixed: $successCount files" -ForegroundColor Green
Write-Host "Failed: $failCount files" -ForegroundColor Red
Write-Host ""
