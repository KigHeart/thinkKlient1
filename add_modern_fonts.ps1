# Add modern fonts to frontend
$content = Get-Content .\frontend.html -Raw

# Replace the style tag opening to include Google Fonts
$content = $content -replace '<style>', @'
<link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
'@

# Change body font from Segoe UI to Inter
$content = $content -replace "font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;", "font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;"

# Add special styling for titles to use Poppins
$logoStyle = @'

    .logo, .header-title, .hero-title, .section-title, .feature-card h3 {
      font-family: 'Poppins', sans-serif;
      letter-spacing: -0.02em;
    }
'@

# Insert after the body styling
$content = $content -replace '(body \{[^}]+\})', "$1

$logoStyle"

$content | Out-File .\frontend.html -Encoding UTF8

Write-Host 'Modern fonts added (Inter + Poppins)!' -ForegroundColor Cyan
