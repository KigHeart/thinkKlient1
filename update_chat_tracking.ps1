# Update chat_interface.html to send student info
$content = Get-Content .\chat_interface.html -Raw

# Find and replace the fetch call to include student name
$oldFetch = @'
    fetch('http://localhost:5000/ask', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ question: message })
    })
'@

$newFetch = @'
    // Get student name from localStorage
    const studentName = localStorage.getItem('studentName') || 'Anonymous';
    
    fetch('http://localhost:5000/ask', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ 
        question: message,
        student_name: studentName
      })
    })
'@

$content = $content -replace [regex]::Escape($oldFetch), $newFetch

$content | Out-File .\chat_interface.html -Encoding UTF8

Write-Host 'Chat interface updated to track student sessions!' -ForegroundColor Cyan
