$parentDashboard = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ThinKlient - Parent Dashboard</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    :root {
      --primary-bg: #0F172A;
      --secondary-bg: #1E293B;
      --primary-blue: #2563EB;
      --secondary-green: #10B981;
      --accent-orange: #F59E0B;
      --info-blue: #3B82F6;
      --error-red: #EF4444;
      --white: #ffffff;
      --gray-text: #94A3B8;
      --gray-light: #CBD5E1;
    }

    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      background: linear-gradient(135deg, #F1F5F9 0%, #E2E8F0 100%);
      color: #1E293B;
      min-height: 100vh;
    }

    .logo, .header-title, .section-title, h3 {
      font-family: 'Poppins', sans-serif;
      letter-spacing: -0.02em;
    }

    /* Header */
    .dashboard-header {
      background: rgba(255, 255, 255, 0.95);
      backdrop-filter: blur(20px);
      padding: 20px 40px;
      border-bottom: 2px solid var(--primary-blue);
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    .header-left {
      display: flex;
      align-items: center;
      gap: 15px;
    }

    .logo-small {
      width: 45px;
      height: 45px;
      background: linear-gradient(135deg, var(--primary-blue) 0%, var(--info-blue) 100%);
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      font-size: 1.3rem;
      box-shadow: 0 4px 15px rgba(37, 99, 235, 0.4);
    }

    .header-title {
      font-size: 1.5rem;
      font-weight: 800;
    }

    .header-title .blue {
      color: var(--primary-blue);
    }

    .header-subtitle {
      color: #64748B;
      font-size: 0.9rem;
    }

    .header-right {
      display: flex;
      gap: 15px;
      align-items: center;
    }

    .header-btn {
      padding: 10px 20px;
      background: rgba(37, 99, 235, 0.1);
      border: 1px solid var(--primary-blue);
      color: var(--primary-blue);
      border-radius: 20px;
      cursor: pointer;
      transition: all 0.3s;
      font-size: 0.9rem;
      display: flex;
      align-items: center;
      gap: 8px;
      text-decoration: none;
    }

    .header-btn:hover {
      background: var(--primary-blue);
      color: white;
    }

    /* Main Container */
    .dashboard-container {
      max-width: 1400px;
      margin: 0 auto;
      padding: 40px;
    }

    /* Child Info Card */
    .child-info {
      background: rgba(255, 255, 255, 0.9);
      backdrop-filter: blur(20px);
      border: 1px solid rgba(37, 99, 235, 0.2);
      border-radius: 20px;
      padding: 30px;
      margin-bottom: 30px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    }

    .child-header {
      display: flex;
      align-items: center;
      gap: 20px;
      margin-bottom: 20px;
    }

    .child-avatar {
      width: 80px;
      height: 80px;
      background: linear-gradient(135deg, var(--primary-blue) 0%, var(--info-blue) 100%);
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2.5rem;
      color: white;
      box-shadow: 0 5px 20px rgba(37, 99, 235, 0.3);
    }

    .child-details h2 {
      font-size: 1.8rem;
      margin-bottom: 5px;
    }

    .child-grade {
      color: #64748B;
      font-size: 1rem;
    }

    /* Stats Grid */
    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 20px;
      margin-bottom: 40px;
    }

    .stat-card {
      background: rgba(255, 255, 255, 0.9);
      backdrop-filter: blur(20px);
      border: 1px solid rgba(37, 99, 235, 0.2);
      border-radius: 15px;
      padding: 25px;
      display: flex;
      align-items: center;
      gap: 15px;
      transition: all 0.3s;
      box-shadow: 0 5px 15px rgba(0,0,0,0.05);
    }

    .stat-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 30px rgba(37, 99, 235, 0.15);
    }

    .stat-icon {
      width: 50px;
      height: 50px;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.5rem;
      color: white;
    }

    .stat-icon.blue {
      background: linear-gradient(135deg, var(--primary-blue) 0%, var(--info-blue) 100%);
    }

    .stat-icon.green {
      background: linear-gradient(135deg, var(--secondary-green) 0%, #059669 100%);
    }

    .stat-icon.orange {
      background: linear-gradient(135deg, var(--accent-orange) 0%, #D97706 100%);
    }

    .stat-info h3 {
      font-size: 1.8rem;
      margin-bottom: 3px;
    }

    .stat-info p {
      color: #64748B;
      font-size: 0.85rem;
    }

    /* Sessions Section */
    .sessions-section {
      background: rgba(255, 255, 255, 0.9);
      backdrop-filter: blur(20px);
      border: 1px solid rgba(37, 99, 235, 0.2);
      border-radius: 20px;
      padding: 30px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    }

    .section-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 25px;
    }

    .section-title {
      font-size: 1.5rem;
      font-weight: 700;
    }

    .refresh-btn {
      padding: 10px 20px;
      background: var(--primary-blue);
      color: white;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      transition: all 0.3s;
      display: flex;
      align-items: center;
      gap: 8px;
      font-family: 'Inter', sans-serif;
    }

    .refresh-btn:hover {
      background: var(--info-blue);
      transform: translateY(-2px);
      box-shadow: 0 5px 15px rgba(37, 99, 235, 0.3);
    }

    .session-card {
      background: rgba(248, 250, 252, 0.8);
      border: 1px solid rgba(203, 213, 225, 0.4);
      border-radius: 12px;
      padding: 20px;
      margin-bottom: 15px;
      transition: all 0.3s;
    }

    .session-card:hover {
      background: rgba(226, 232, 240, 0.6);
      box-shadow: 0 5px 15px rgba(37, 99, 235, 0.1);
    }

    .session-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 15px;
    }

    .session-time {
      color: #64748B;
      font-size: 0.9rem;
    }

    .comprehension-badge {
      padding: 5px 15px;
      border-radius: 20px;
      font-size: 0.85rem;
      font-weight: 600;
    }

    .comprehension-badge.exploring {
      background: rgba(245, 158, 11, 0.2);
      color: var(--accent-orange);
    }

    .comprehension-badge.developing {
      background: rgba(59, 130, 246, 0.2);
      color: var(--info-blue);
    }

    .comprehension-badge.strong {
      background: rgba(16, 185, 129, 0.2);
      color: var(--secondary-green);
    }

    .session-question {
      font-weight: 600;
      color: #1E293B;
      margin-bottom: 8px;
    }

    .session-response {
      color: #475569;
      font-size: 0.95rem;
      line-height: 1.6;
    }

    .loading, .empty-state {
      text-align: center;
      padding: 60px;
      color: #64748B;
    }

    .loading i {
      font-size: 3rem;
      color: var(--primary-blue);
      animation: spin 1s linear infinite;
    }

    @keyframes spin {
      100% { transform: rotate(360deg); }
    }

    @media (max-width: 768px) {
      .dashboard-container {
        padding: 20px;
      }

      .header-right {
        display: none;
      }
    }
  </style>
</head>
<body>

<!-- Header -->
<div class="dashboard-header">
  <div class="header-left">
    <div class="logo-small">
      <i class="fas fa-brain"></i>
    </div>
    <div>
      <div class="header-title"><span class="blue">ThinKlient</span> Dashboard</div>
      <div class="header-subtitle">Parent View</div>
    </div>
  </div>
  <div class="header-right">
    <a href="frontend.html" class="header-btn">
      <i class="fas fa-home"></i> Home
    </a>
    <a href="login.html" class="header-btn">
      <i class="fas fa-sign-out-alt"></i> Logout
    </a>
  </div>
</div>

<!-- Main Container -->
<div class="dashboard-container">
  <!-- Child Info -->
  <div class="child-info">
    <div class="child-header">
      <div class="child-avatar">
        <i class="fas fa-user-graduate"></i>
      </div>
      <div class="child-details">
        <h2 id="childName">Loading...</h2>
        <p class="child-grade" id="childGrade">Grade ...</p>
      </div>
    </div>
  </div>

  <!-- Stats Cards -->
  <div class="stats-grid">
    <div class="stat-card">
      <div class="stat-icon blue">
        <i class="fas fa-comments"></i>
      </div>
      <div class="stat-info">
        <h3 id="totalSessions">0</h3>
        <p>Total Sessions</p>
      </div>
    </div>

    <div class="stat-card">
      <div class="stat-icon green">
        <i class="fas fa-chart-line"></i>
      </div>
      <div class="stat-info">
        <h3 id="avgComprehension">-</h3>
        <p>Comprehension Level</p>
      </div>
    </div>

    <div class="stat-card">
      <div class="stat-icon orange">
        <i class="fas fa-question-circle"></i>
      </div>
      <div class="stat-info">
        <h3 id="totalQuestions">0</h3>
        <p>Questions Asked</p>
      </div>
    </div>
  </div>

  <!-- Sessions -->
  <div class="sessions-section">
    <div class="section-header">
      <h2 class="section-title">Learning Sessions</h2>
      <button class="refresh-btn" onclick="loadChildSessions()">
        <i class="fas fa-sync-alt"></i> Refresh
      </button>
    </div>

    <div id="sessionsList">
      <div class="loading">
        <i class="fas fa-spinner"></i>
        <p>Loading sessions...</p>
      </div>
    </div>
  </div>
</div>

<script>
  // Get child info from localStorage
  const childName = localStorage.getItem('childName') || 'Your Child';
  const childGrade = localStorage.getItem('childGrade') || '?';

  document.getElementById('childName').textContent = childName;
  document.getElementById('childGrade').textContent = Grade ;

  async function loadChildSessions() {
    const sessionsList = document.getElementById('sessionsList');
    sessionsList.innerHTML = '<div class="loading"><i class="fas fa-spinner"></i><p>Loading sessions...</p></div>';

    try {
      // Fetch sessions for this specific child
      const response = await fetch(http://localhost:5000/sessions/);
      const data = await response.json();

      if (!data.sessions || data.sessions.length === 0) {
        sessionsList.innerHTML = '<div class="empty-state"><i class="fas fa-inbox"></i><p>No learning sessions yet. Your child will appear here once they start using ThinKlient.</p></div>';
        return;
      }

      // Update stats
      document.getElementById('totalSessions').textContent = data.sessions.length;
      document.getElementById('totalQuestions').textContent = data.sessions.reduce((sum, s) => sum + s.assessment.questions_asked, 0);
      
      // Calculate average comprehension
      const lastSession = data.sessions[data.sessions.length - 1];
      document.getElementById('avgComprehension').textContent = lastSession.assessment.understanding;

      // Display sessions
      sessionsList.innerHTML = '';
      data.sessions.reverse().forEach(session => {
        const date = new Date(session.timestamp).toLocaleString();
        const card = document.createElement('div');
        card.className = 'session-card';
        card.innerHTML = 
          <div class="session-header">
            <div class="session-time"><i class="fas fa-clock"></i> </div>
            <div class="comprehension-badge "></div>
          </div>
          <div class="session-question"><i class="fas fa-question-circle"></i> </div>
          <div class="session-response"></div>
        ;
        sessionsList.appendChild(card);
      });

    } catch (error) {
      console.error('Error loading sessions:', error);
      sessionsList.innerHTML = '<div class="empty-state"><i class="fas fa-exclamation-triangle"></i><p>Error loading sessions. Make sure the API server is running!</p></div>';
    }
  }

  // Load sessions on page load
  loadChildSessions();
</script>

</body>
</html>
'@

$parentDashboard | Out-File .\parent_dashboard.html -Encoding UTF8

Write-Host 'Parent dashboard created!' -ForegroundColor Green
