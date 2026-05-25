# Create AI assessment module
$assessmentContent = @'
"""
AI Assessment Module for ThinKlient
Evaluates student comprehension and engagement
"""

def assess_student_interaction(question, response_from_ai, conversation_history):
    """
    Assess student based on:
    1. Question quality (complexity, specificity)
    2. Engagement level (follow-up questions)
    3. Understanding progression
    """
    
    score = 0
    assessment = {
        'comprehension_score': 0,
        'engagement_score': 0,
        'question_quality_score': 0,
        'total_score': 0,
        'level': 'beginning',
        'feedback': ''
    }
    
    # 1. Analyze question quality (0-40 points)
    question_lower = question.lower()
    
    # Check for higher-order thinking keywords
    analysis_keywords = ['why', 'how', 'explain', 'compare', 'analyze', 'evaluate']
    factual_keywords = ['what', 'when', 'who', 'where']
    
    if any(word in question_lower for word in analysis_keywords):
        assessment['question_quality_score'] = 35
    elif any(word in question_lower for word in factual_keywords):
        assessment['question_quality_score'] = 20
    else:
        assessment['question_quality_score'] = 10
    
    # Bonus for longer, more detailed questions
    if len(question.split()) > 10:
        assessment['question_quality_score'] += 5
    
    # 2. Analyze engagement (0-30 points)
    num_interactions = len([msg for msg in conversation_history if msg['role'] == 'user'])
    
    if num_interactions >= 10:
        assessment['engagement_score'] = 30
    elif num_interactions >= 5:
        assessment['engagement_score'] = 20
    elif num_interactions >= 3:
        assessment['engagement_score'] = 15
    else:
        assessment['engagement_score'] = 5 * num_interactions
    
    # 3. Analyze comprehension progression (0-30 points)
    if num_interactions > 1:
        # Check if questions are becoming more sophisticated
        recent_questions = [msg['content'] for msg in conversation_history[-3:] if msg['role'] == 'user']
        
        # Simple heuristic: longer questions often indicate deeper thinking
        avg_question_length = sum(len(q.split()) for q in recent_questions) / len(recent_questions)
        
        if avg_question_length > 8:
            assessment['comprehension_score'] = 25
        elif avg_question_length > 5:
            assessment['comprehension_score'] = 15
        else:
            assessment['comprehension_score'] = 10
        
        # Bonus for follow-up questions
        follow_up_indicators = ['so', 'then', 'but', 'also', 'what about']
        if any(indicator in question_lower for indicator in follow_up_indicators):
            assessment['comprehension_score'] += 5
    else:
        assessment['comprehension_score'] = 5
    
    # Calculate total score
    assessment['total_score'] = (
        assessment['question_quality_score'] + 
        assessment['engagement_score'] + 
        assessment['comprehension_score']
    )
    
    # Determine level based on total score
    if assessment['total_score'] >= 80:
        assessment['level'] = 'mastery'
        assessment['feedback'] = 'Excellent! Shows deep understanding and critical thinking.'
    elif assessment['total_score'] >= 60:
        assessment['level'] = 'strong'
        assessment['feedback'] = 'Good progress! Demonstrating solid comprehension.'
    elif assessment['total_score'] >= 40:
        assessment['level'] = 'developing'
        assessment['feedback'] = 'Making progress. Keep asking questions!'
    else:
        assessment['level'] = 'exploring'
        assessment['feedback'] = 'Just starting. Continue engaging with the material.'
    
    return assessment


def get_learning_insights(all_sessions):
    """
    Analyze all sessions to provide learning insights
    """
    if not all_sessions:
        return {
            'average_score': 0,
            'improvement_trend': 'no_data',
            'strengths': [],
            'areas_for_growth': []
        }
    
    scores = [s['assessment']['total_score'] for s in all_sessions]
    avg_score = sum(scores) / len(scores)
    
    # Calculate trend
    if len(scores) >= 3:
        recent_avg = sum(scores[-3:]) / 3
        early_avg = sum(scores[:3]) / 3
        
        if recent_avg > early_avg + 10:
            trend = 'improving'
        elif recent_avg < early_avg - 10:
            trend = 'declining'
        else:
            trend = 'stable'
    else:
        trend = 'not_enough_data'
    
    # Identify strengths and areas for growth
    strengths = []
    areas_for_growth = []
    
    avg_question_quality = sum(s['assessment']['question_quality_score'] for s in all_sessions) / len(all_sessions)
    avg_engagement = sum(s['assessment']['engagement_score'] for s in all_sessions) / len(all_sessions)
    avg_comprehension = sum(s['assessment']['comprehension_score'] for s in all_sessions) / len(all_sessions)
    
    if avg_question_quality >= 25:
        strengths.append('Asks high-quality questions')
    else:
        areas_for_growth.append('Practice asking "why" and "how" questions')
    
    if avg_engagement >= 20:
        strengths.append('Highly engaged learner')
    else:
        areas_for_growth.append('Increase interaction frequency')
    
    if avg_comprehension >= 20:
        strengths.append('Shows good comprehension')
    else:
        areas_for_growth.append('Work on building on previous concepts')
    
    return {
        'average_score': round(avg_score, 1),
        'improvement_trend': trend,
        'strengths': strengths,
        'areas_for_growth': areas_for_growth
    }
'@

$assessmentContent | Out-File .\ai_assessment.py -Encoding UTF8

Write-Host 'AI assessment module created!' -ForegroundColor Green
