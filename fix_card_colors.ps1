# Update card text colors and add silvery hover
$content = Get-Content .\frontend.html -Raw

# Change card text from white/light to dark
$content = $content -replace '\.about-card p \{([^}]+)color: #CBD5E1;', '.about-card p { line-height: 1.8; color: #334155;'

# Add silvery background and enhanced shadow on hover
$oldHover = '\.about-card:hover \{[^}]+\}'
$newHover = @'
.about-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 20px 55px rgba(37, 99, 235, 0.15);
      background: rgba(226, 232, 240, 0.6);
    }
'@

$content = $content -replace $oldHover, $newHover

# Update card base styling to be more silvery white
$content = $content -replace '\.glass \{([^}]+)\}', @'
.glass {
      background: rgba(248, 250, 252, 0.8);
      backdrop-filter: blur(20px);
      border: 1px solid rgba(203, 213, 225, 0.4);
      box-shadow: 0 15px 45px rgba(0, 0, 0, 0.08);
      border-radius: 25px;
    }
'@

$content | Out-File .\frontend.html -Encoding UTF8

Write-Host 'Cards updated with black text and silvery hover effect!' -ForegroundColor Cyan
