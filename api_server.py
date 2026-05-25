from flask import Flask, request, jsonify
from flask_cors import CORS
from thinklient_core import ThinKlient
import json
import os
from datetime import datetime
from ai_assessment import assess_student_interaction, get_learning_insights

app = Flask(__name__)
CORS(app)

# Initialize ThinKlient
tutor = ThinKlient(model='llama3.1:8b')

# Session storage directory
SESSION_DIR = 'sessions'
os.makedirs(SESSION_DIR, exist_ok=True)

def save_session(student_name, question, response, assessment):
    '''Save conversation to session file'''
    timestamp = datetime.now().isoformat()
    session_file = os.path.join(SESSION_DIR, f"{student_name.replace(' ', '_')}.json")
    
    # Load existing sessions or create new
    if os.path.exists(session_file):
        with open(session_file, 'r', encoding='utf-8') as f:
            sessions = json.load(f)
    else:
        sessions = {
            'student_name': student_name,
            'sessions': []
        }
    
    # Add new interaction
    sessions['sessions'].append({
        'timestamp': timestamp,
        'question': question,
        'response': response,
        'assessment': assessment
    })
    
    # Save updated sessions
    with open(session_file, 'w', encoding='utf-8') as f:
        json.dump(sessions, f, indent=2, ensure_ascii=False)

@app.route('/ask', methods=['POST'])
def ask_question():
    try:
        data = request.get_json()
        question = data.get('question', '')
        student_name = data.get('student_name', 'Anonymous')
        
        if not question:
            return jsonify({'error': 'No question provided'}), 400
        
        # Get response from ThinKlient
        response = tutor.ask(question)
        
        # Assess student with AI
        assessment = assess_student_interaction(question, response, tutor.conversation_history)
        
        # Save session
        save_session(student_name, question, response, assessment)
        
        return jsonify({
            'response': response,
            'assessment': assessment,
            'status': 'success'
        })
    
    except Exception as e:
        return jsonify({
            'error': str(e),
            'status': 'error'
        }), 500

@app.route('/sessions/<student_name>', methods=['GET'])
def get_sessions(student_name):
    '''Get all sessions for a student'''
    try:
        session_file = os.path.join(SESSION_DIR, f"{student_name.replace(' ', '_')}.json")
        
        if not os.path.exists(session_file):
            return jsonify({
                'sessions': [],
                'message': 'No sessions found'
            })
        
        with open(session_file, 'r', encoding='utf-8') as f:
            sessions = json.load(f)
        
        # Add learning insights
        insights = get_learning_insights(sessions['sessions'])
        sessions['insights'] = insights
        
        return jsonify(sessions)
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/all_sessions', methods=['GET'])
def get_all_sessions():
    '''Get all student sessions (for tutors/parents)'''
    try:
        all_sessions = []
        
        for filename in os.listdir(SESSION_DIR):
            if filename.endswith('.json'):
                with open(os.path.join(SESSION_DIR, filename), 'r', encoding='utf-8') as f:
                    sessions = json.load(f)
                    # Add insights
                    insights = get_learning_insights(sessions['sessions'])
                    sessions['insights'] = insights
                    all_sessions.append(sessions)
        
        return jsonify({
            'students': all_sessions,
            'total': len(all_sessions)
        })
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/reset', methods=['POST'])
def reset_conversation():
    try:
        tutor.reset_conversation()
        return jsonify({
            'message': 'Conversation reset successfully',
            'status': 'success'
        })
    except Exception as e:
        return jsonify({
            'error': str(e),
            'status': 'error'
        }), 500

@app.route('/health', methods=['GET'])
def health_check():
    return jsonify({
        'status': 'running',
        'model': tutor.model,
        'message': 'ThinKlient API with AI Assessment is running!'
    })

if __name__ == '__main__':
    print('=' * 60)
    print('ThinKlient API Server Starting...')
    print('=' * 60)
    print('Server running at: http://localhost:5000')
    print('Health check: http://localhost:5000/health')
    print(f'Sessions directory: {os.path.abspath(SESSION_DIR)}')
    print('AI Assessment: ENABLED')
    print('=' * 60)
    app.run(host='0.0.0.0', port=5000, debug=True)
