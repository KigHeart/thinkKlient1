# Update tutor dashboard to show detailed scores
$content = Get-Content .\tutor_dashboard.html -Raw

# Find the student card display section and update it
$oldCardHtml = 'card\.innerHTML = `[^`]+`;'

$newCardHtml = @'
card.innerHTML = 
          <div class="student-header">
            <div class="student-name"></div>
            <div class="engagement-badge "></div>
          </div>
          <div class="student-stats">
            <span><i class="fas fa-comments"></i>  sessions</span>
            <span><i class="fas fa-chart-line"></i> Score: /100</span>
            <span><i class="fas fa-brain"></i> </span>
          </div>
          <div style="margin-top: 10px; padding-top: 10px; border-top: 1px solid rgba(203, 213, 225, 0.3);">
            <small style="color: #64748B;"><i class="fas fa-lightbulb"></i> </small>
          </div>
        ;
'@

$content = $content -replace $oldCardHtml, $newCardHtml

$content | Out-File .\tutor_dashboard.html -Encoding UTF8

Write-Host 'Tutor dashboard updated with detailed scores!' -ForegroundColor Green
