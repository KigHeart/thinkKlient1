# Fix login page dropdown colors
$content = Get-Content .\login.html -Raw

# Fix form-input select styling for better visibility
$content = $content -replace '\.form-input::placeholder \{[^}]+\}', @'
.form-input::placeholder {
      color: var(--gray-text);
    }

    .form-input option {
      background: #1E293B;
      color: white;
      padding: 10px;
    }

    .form-input select {
      color: white;
    }
'@

$content | Out-File .\login.html -Encoding UTF8

Write-Host 'Login dropdown fixed!' -ForegroundColor Green
