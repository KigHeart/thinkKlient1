# Update frontend.html with lighter background
$content = Get-Content .\frontend.html -Raw

# Change body background from dark navy to light transparent
$content = $content -replace 'background: linear-gradient\(135deg, #0F172A 0%, #1E293B 100%\);', 'background: linear-gradient(135deg, #F1F5F9 0%, #E2E8F0 100%);'

# Keep nav dark/translucent
$content = $content -replace 'background: rgba\(26, 26, 26, 0.95\);', 'background: rgba(255, 255, 255, 0.9);'

# Update nav text colors for light background
$content = $content -replace '\.nav-links a \{([^}]+)color: var\(--gray-text\);', '.nav-links a { text-decoration: none; color: #334155; font-weight: 600; font-size: 0.95rem; transition: all 0.3s; position: relative; padding: 8px 0;'

# Update hero text colors
$content = $content -replace '\.hero-subtitle \{([^}]+)\}', '.hero-subtitle { font-size: 1.5rem; color: #64748B; margin-bottom: 30px; font-style: italic; font-weight: 500; }'

$content = $content -replace '\.hero-description \{([^}]+)\}', '.hero-description { font-size: 1.15rem; line-height: 1.9; margin-bottom: 40px; color: #475569; }'

# Keep feature cards navy/dark
$content = $content -replace '\.about-card p \{([^}]+)\}', '.about-card p { line-height: 1.8; color: #CBD5E1; }'

# Update section titles
$content = $content -replace '\.section-subtitle \{([^}]+)\}', '.section-subtitle { font-size: 1.3rem; color: #64748B; font-weight: 500; }'

$content | Out-File .\frontend.html -Encoding UTF8

Write-Host 'Frontend updated with light background and navy cards!' -ForegroundColor Green
