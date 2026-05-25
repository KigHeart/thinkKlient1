from flask import Flask, request, jsonify
from flask_cors import CORS
from thinklient_core import ThinKlient

app = Flask(__name__)
CORS(app)  # Enable CORS for frontend to connect

# Initialize ThinKlient
tutor = ThinKlient(model='llama3.1:8b')

@app.route('/ask', methods=['POST'])
def ask_question():
    try:
        data = request.get_json()
        question = data.get('question', '')
        
        if not question:
            return jsonify({'error': 'No question provided'}), 400
        
        # Get response from ThinKlient
        response = tutor.ask(question)
        
        return jsonify({
            'response': response,
            'status': 'success'
        })
    
    except Exception as e:
        return jsonify({
            'error': str(e),
            'status': 'error'
        }), 500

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
        'message': 'ThinKlient API is running!'
    })

if __name__ == '__main__':
    print('=' * 60)
    print('ThinKlient API Server Starting...')
    print('=' * 60)
    print('Server running at: http://localhost:5000')
    print('Health check: http://localhost:5000/health')
    print('=' * 60)
    app.run(host='0.0.0.0', port=5000, debug=True)
