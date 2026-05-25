# Update api_server to include advanced assessment
$content = Get-Content .\api_server.py -Raw

# Replace the simple assess_student_response function with import
$content = $content -replace 'def assess_student_response\(question, conversation_history\):[\s\S]*?return \{[^}]+\}', @'
# Import AI assessment
from ai_assessment import assess_student_interaction, get_learning_insights
'@

# Update the ask endpoint to use new assessment
$content = $content -replace '# Assess student\s+assessment = assess_student_response\(question, tutor\.conversation_history\)', @'
# Assess student with AI
        assessment = assess_student_interaction(question, response, tutor.conversation_history)
'@

$content | Out-File .\api_server.py -Encoding UTF8

Write-Host 'API server updated with AI assessment!' -ForegroundColor Cyan
