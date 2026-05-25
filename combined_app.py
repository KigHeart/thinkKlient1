import sqlite3
from flask import Flask, request, jsonify, session, render_template
import hashlib
import os
from datetime import datetime

app = Flask(__name__)
app.secret_key = 'your-secret-key-change-this'

def init_db():
    conn = sqlite3.connect('thinklient.db')
    c = conn.cursor()
    c.execute('''CREATE TABLE IF NOT EXISTS users
                 (id INTEGER PRIMARY KEY AUTOINCREMENT,
                  username TEXT UNIQUE,
                  password TEXT,
                  role TEXT,
                  created_at TIMESTAMP)''')
    c.execute('''CREATE TABLE IF NOT EXISTS chat_sessions
                 (id INTEGER PRIMARY KEY AUTOINCREMENT,
                  user_id INTEGER,
                  question TEXT,
                  answer TEXT,
                  timestamp TIMESTAMP)''')
    conn.commit()
    conn.close()

init_db()

@app.route('/')
def frontend():
    return render_template('index.html')

@app.route('/register', methods=['POST'])
def register():
    data = request.json
    username = data.get('username')
    password = hashlib.sha256(data.get('password', '').encode()).hexdigest()
    role = data.get('role', 'student')
    try:
        conn = sqlite3.connect('thinklient.db')
        c = conn.cursor()
        c.execute("INSERT INTO users (username, password, role, created_at) VALUES (?, ?, ?, ?)",
                  (username, password, role, datetime.now()))
        conn.commit()
        conn.close()
        return jsonify({'success': True, 'message': 'User created'})
    except sqlite3.IntegrityError:
        return jsonify({'success': False, 'message': 'Username exists'}), 400

@app.route('/login', methods=['POST'])
def login():
    data = request.json
    username = data.get('username')
    password = hashlib.sha256(data.get('password', '').encode()).hexdigest()
    conn = sqlite3.connect('thinklient.db')
    c = conn.cursor()
    c.execute("SELECT id, username, role FROM users WHERE username=? AND password=?", (username, password))
    user = c.fetchone()
    conn.close()
    if user:
        session['user_id'] = user[0]
        session['username'] = user[1]
        session['role'] = user[2]
        return jsonify({'success': True, 'role': user[2]})
    return jsonify({'success': False, 'message': 'Invalid credentials'}), 401

@app.route('/logout', methods=['POST'])
def logout():
    session.clear()
    return jsonify({'success': True})

@app.route('/ask', methods=['POST'])
def ask():
    if 'user_id' not in session:
        return jsonify({'error': 'Not logged in'}), 401
    data = request.json
    question = data.get('question')
    # Simple echo response - replace with actual AI logic
    answer = f"You asked: {question}. This is a Socratic response."
    conn = sqlite3.connect('thinklient.db')
    c = conn.cursor()
    c.execute("INSERT INTO chat_sessions (user_id, question, answer, timestamp) VALUES (?, ?, ?, ?)",
              (session['user_id'], question, answer, datetime.now()))
    conn.commit()
    conn.close()
    return jsonify({'answer': answer})

@app.route('/student/<int:student_id>/sessions', methods=['GET'])
def get_sessions(student_id):
    if 'user_id' not in session or session['role'] != 'tutor':
        return jsonify({'error': 'Unauthorized'}), 401
    conn = sqlite3.connect('thinklient.db')
    c = conn.cursor()
    c.execute("SELECT question, answer, timestamp FROM chat_sessions WHERE user_id=? ORDER BY timestamp DESC", (student_id,))
    sessions = [{'question': row[0], 'answer': row[1], 'timestamp': row[2]} for row in c.fetchall()]
    conn.close()
    return jsonify(sessions)

@app.route('/parent/children', methods=['GET'])
def parent_children():
    if 'user_id' not in session or session['role'] != 'parent':
        return jsonify({'error': 'Unauthorized'}), 401
    conn = sqlite3.connect('thinklient.db')
    c = conn.cursor()
    c.execute("SELECT id, username FROM users WHERE role='student'")
    children = [{'id': row[0], 'name': row[1]} for row in c.fetchall()]
    conn.close()
    return jsonify(children)

@app.route('/reset', methods=['POST'])
def reset():
    # Optional: reset password logic
    return jsonify({'success': True})

@app.route('/health')
def health():
    return jsonify({'status': 'ok'})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
