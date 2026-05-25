import requests
import json
from socratic_prompt import SOCRATIC_SYSTEM_PROMPT

class ThinKlient:
    def __init__(self, model='llama3.1:8b'):
        self.model = model
        self.ollama_url = 'http://localhost:11434/api/chat'
        self.conversation_history = []
        
    def ask(self, student_question):
        # Add student question to history
        self.conversation_history.append({
            'role': 'user',
            'content': student_question
        })
        
        # Prepare messages with system prompt
        messages = [
            {'role': 'system', 'content': SOCRATIC_SYSTEM_PROMPT}
        ] + self.conversation_history
        
        # Call Ollama API
        payload = {
            'model': self.model,
            'messages': messages,
            'stream': False
        }
        
        try:
            response = requests.post(self.ollama_url, json=payload)
            response.raise_for_status()
            result = response.json()
            
            assistant_response = result['message']['content']
            
            # Add assistant response to history
            self.conversation_history.append({
                'role': 'assistant',
                'content': assistant_response
            })
            
            return assistant_response
            
        except Exception as e:
            return f'Error: {str(e)}'
    
    def reset_conversation(self):
        self.conversation_history = []
        print('Conversation reset!')

if __name__ == '__main__':
    print('ThinKlient - Socratic AI Tutor for Kenyan Students')
    print('='*50)
    print('Type your question and press Enter.')
    print('Type RESET to start a new conversation.')
    print('Type EXIT to quit.')
    print('='*50)
    
    tutor = ThinKlient()
    
    while True:
        student_input = input('\nStudent: ').strip()
        
        if student_input.upper() == 'EXIT':
            print('Goodbye! Keep learning!')
            break
        elif student_input.upper() == 'RESET':
            tutor.reset_conversation()
            continue
        elif not student_input:
            continue
            
        print('\nThinKlient: ', end='')
        response = tutor.ask(student_input)
        print(response)
