import sqlite3, hashlib, secrets, subprocess, re
from flask import Flask, render_template, request, jsonify, redirect, url_for
from functools import wraps

app = Flask(__name__)
app.secret_key = secrets.token_hex(16)

def init_db():
    with sqlite3.connect('thinklient.db') as conn:
        conn.execute('''CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY, email TEXT UNIQUE, password_hash TEXT,
            role TEXT DEFAULT 'student', name TEXT DEFAULT '')''')
        conn.execute('''CREATE TABLE IF NOT EXISTS sessions (
            id INTEGER PRIMARY KEY, user_id INTEGER, question TEXT, answer TEXT, score INTEGER,
            timestamp DATETIME DEFAULT CURRENT_TIMESTAMP)''')
        cur = conn.execute('SELECT COUNT(*) FROM users')
        if cur.fetchone()[0] == 0:
            for role, email in [('student','student@demo.com'),('tutor','tutor@demo.com'),('parent','parent@demo.com')]:
                conn.execute("INSERT INTO users (email, password_hash, role, name) VALUES (?,?,?,?)",
                             (email, hashlib.sha256('pass'.encode()).hexdigest(), role, role.capitalize()))
        # Add score column if missing (for existing DB)
        cur = conn.execute("PRAGMA table_info(sessions)")
        columns = [col[1] for col in cur.fetchall()]
        if 'score' not in columns:
            conn.execute("ALTER TABLE sessions ADD COLUMN score INTEGER DEFAULT 0")
init_db()

def hash_pw(pw): return hashlib.sha256(pw.encode()).hexdigest()
VALID_TOKENS = {}

def token_required(f):
    @wraps(f)
    def decorated(*args, **kwargs):
        auth = request.headers.get('Authorization')
        if not auth or not auth.startswith('Bearer '):
            return jsonify({'error':'Missing token'}), 401
        token = auth.split(' ')[1]
        user_id = VALID_TOKENS.get(token)
        if not user_id:
            return jsonify({'error':'Invalid token'}), 401
        with sqlite3.connect('thinklient.db') as conn:
            user = conn.execute('SELECT id, role, name FROM users WHERE id=?', (user_id,)).fetchone()
        request.user_id = user_id
        request.user_role = user[1]
        request.user_name = user[2]
        return f(*args, **kwargs)
    return decorated

@app.route('/')
def index(): return redirect(url_for('login_page'))
@app.route('/login')
def login_page(): return render_template('login.html')
@app.route('/register', methods=['POST'])
def register():
    data = request.json
    email, pw, role = data.get('email'), data.get('password'), data.get('role', 'student')
    if not email or not pw: return jsonify({'error':'Missing fields'}),400
    try:
        with sqlite3.connect('thinklient.db') as conn:
            conn.execute('INSERT INTO users (email, password_hash, role) VALUES (?,?,?)',
                         (email, hash_pw(pw), role))
        return jsonify({'message':'ok'}),201
    except sqlite3.IntegrityError:
        return jsonify({'error':'Email exists'}),409
@app.route('/login', methods=['POST'])
def do_login():
    data = request.json
    email, pw = data.get('email'), data.get('password')
    with sqlite3.connect('thinklient.db') as conn:
        row = conn.execute('SELECT id, password_hash, role, name FROM users WHERE email=?', (email,)).fetchone()
    if row and row[1] == hash_pw(pw):
        token = secrets.token_urlsafe(32)
        VALID_TOKENS[token] = row[0]
        return jsonify({'token': token, 'user_id': row[0], 'role': row[2], 'name': row[3] or email.split('@')[0]}),200
    return jsonify({'error':'Invalid credentials'}),401
@app.route('/dashboard')
def dashboard(): return render_template('dashboard_router.html')
@app.route('/api/me', methods=['GET'])
@token_required
def me(): return jsonify({'user_id': request.user_id, 'role': request.user_role, 'name': request.user_name})
@app.route('/api/sessions', methods=['GET'])
@token_required
def get_sessions():
    with sqlite3.connect('thinklient.db') as conn:
        rows = conn.execute('SELECT question, answer, score, timestamp FROM sessions WHERE user_id=? ORDER BY timestamp DESC',
                            (request.user_id,)).fetchall()
    return jsonify([{'question':r[0], 'answer':r[1], 'score':r[2], 'time':r[3]} for r in rows])
@app.route('/api/all_students', methods=['GET'])
@token_required
def all_students():
    if request.user_role not in ['tutor','parent']: return jsonify({'error':'Forbidden'}),403
    with sqlite3.connect('thinklient.db') as conn:
        rows = conn.execute('SELECT id, name, email FROM users WHERE role="student"').fetchall()
    return jsonify([{'id':r[0], 'name':r[1], 'email':r[2]} for r in rows])
@app.route('/api/student_sessions/<int:student_id>', methods=['GET'])
@token_required
def student_sessions(student_id):
    if request.user_role not in ['tutor','parent']: return jsonify({'error':'Forbidden'}),403
    with sqlite3.connect('thinklient.db') as conn:
        rows = conn.execute('SELECT question, answer, score, timestamp FROM sessions WHERE user_id=? ORDER BY timestamp DESC',
                            (student_id,)).fetchall()
    return jsonify([{'question':r[0], 'answer':r[1], 'score':r[2], 'time':r[3]} for r in rows])

def grade_question(question):
    # Call LLM to score the student's question (0-100)
    prompt = f"Rate the following student question on a scale of 0 to 100 for Socratic thinking depth, clarity, and curiosity. Return only the number.\nQuestion: {question}"
    try:
        result = subprocess.run(['ollama', 'run', 'llama3.1:8b', prompt],
                                capture_output=True, text=True, timeout=30, encoding='utf-8', errors='replace')
        out = result.stdout.strip()
        # Extract first integer
        match = re.search(r'\b([0-9]{1,3})\b', out)
        score = int(match.group(1)) if match else 50
        return max(0, min(100, score))
    except:
        return 50  # default score

@app.route('/ask', methods=['POST'])
@token_required
def ask():
    data = request.json
    question = data.get('question')
    subject = data.get('subject', 'General')
    prompt = f"Subject: {subject}. Student asks: {question}\nRespond with a single Socratic question (no direct answer)."
    try:
        result = subprocess.run(['ollama', 'run', 'llama3.1:8b', prompt],
                                capture_output=True, text=True, timeout=60, encoding='utf-8', errors='replace')
        answer = result.stdout.strip() or "What do you think is the first step?"
    except:
        answer = "Let me ask you: what do you already know about this?"
    # Grade the student's question
    score = grade_question(question)
    with sqlite3.connect('thinklient.db') as conn:
        conn.execute('INSERT INTO sessions (user_id, question, answer, score) VALUES (?,?,?,?)',
                     (request.user_id, question, answer, score))
    return jsonify({'answer': answer, 'score': score})

@app.route('/chat')
def chat_page(): return render_template('chat.html')
@app.route('/student-dashboard')
def student_dash(): return render_template('student_dashboard.html')
@app.route('/tutor-dashboard')
def tutor_dash(): return render_template('tutor_dashboard.html')
@app.route('/parent-dashboard')
def parent_dash(): return render_template('parent_dashboard.html')
@app.route('/logout')
def logout(): return redirect('/login')
@app.route('/static/student_dashboard.html')
def old_student(): return redirect('/student-dashboard')
@app.route('/static/tutor_dashboard.html')
def old_tutor(): return redirect('/tutor-dashboard')
@app.route('/static/parent_dashboard.html')
def old_parent(): return redirect('/parent-dashboard')

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
