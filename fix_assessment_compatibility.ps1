# Fix ai_assessment.py to handle missing total_score
$content = Get-Content .\ai_assessment.py -Raw

# Replace the scores calculation to handle both old and new format
$content = $content -replace 'scores = \[s\[''assessment''\]\[''total_score''\] for s in all_sessions\]', @'
scores = [s['assessment'].get('total_score', 0) for s in all_sessions]
'@

# Also fix other score accesses
$content = $content -replace "avg_question_quality = sum\(s\['assessment'\]\['question_quality_score'\] for s in all_sessions\) / len\(all_sessions\)", @'
avg_question_quality = sum(s['assessment'].get('question_quality_score', 0) for s in all_sessions) / len(all_sessions)
'@

$content = $content -replace "avg_engagement = sum\(s\['assessment'\]\['engagement_score'\] for s in all_sessions\) / len\(all_sessions\)", @'
avg_engagement = sum(s['assessment'].get('engagement_score', 0) for s in all_sessions) / len(all_sessions)
'@

$content = $content -replace "avg_comprehension = sum\(s\['assessment'\]\['comprehension_score'\] for s in all_sessions\) / len\(all_sessions\)", @'
avg_comprehension = sum(s['assessment'].get('comprehension_score', 0) for s in all_sessions) / len(all_sessions)
'@

$content | Out-File .\ai_assessment.py -Encoding UTF8

Write-Host 'AI assessment fixed to handle old sessions!' -ForegroundColor Yellow
