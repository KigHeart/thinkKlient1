# Fix feature card paragraph colors
$content = Get-Content .\frontend.html -Raw

# Find and replace the .feature-card p styling
$content = $content -replace '\.feature-card p \{[^}]+\}', @'
.feature-card p {
      line-height: 1.8;
      color: #334155;
    }
'@

# Also update .about-card p if it exists
$content = $content -replace '\.about-card p \{[^}]+\}', @'
.about-card p {
      line-height: 1.8;
      color: #334155;
    }
'@

$content | Out-File .\frontend.html -Encoding UTF8

Write-Host 'Feature card text updated to dark color!' -ForegroundColor Green
