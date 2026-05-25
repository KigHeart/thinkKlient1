$dashboardContent = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>ThinKlient - Tutor Dashboard</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #0F172A 0%, #1E293B 100%);
      color: var(--white);
      min-height: 100vh;
    }

    /* Header */
    .dashboard-header {
      background: rgba(26, 26, 26, 0.95);
      backdrop-filter: blur(20px);
      padding: 20px 40px;
      border-bottom: 2px solid var(--primary-blue);
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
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
      color: var(--gray-text);
      font-size: 0.9rem;
    }

    .header-right {
      display: flex;
      gap: 15px;
      align-items: center;
    }

    .header-btn {
      padding: 10px 20px;
      background: rgba(255, 255, 255, 0.05);
      border: 1px solid var(--gray-text);
      color: var(--gray-text);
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
      border-color: var(--primary-blue);
    }

    /* Main Container */
    .dashboard-container {
      max-width: 1400px;
      margin: 0 auto;
      padding: 40px;
    }

    /* Stats Cards */
    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 25px;
      margin-bottom: 40px;
    }

    .stat-card {
      background: rgba(255, 255, 255, 0.05);
      backdrop-filter: blur(20px);
      border: 1px solid rgba(255, 255, 255, 0.1);
      border-radius: 20px;
      padding: 30px;
      display: flex;
      align-items: center;
      gap: 20px;
      transition: all 0.3s;
    }

    .stat-card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 30px rgba(37, 99, 235, 0.2);
    }

    .stat-icon {
      width: 60px;
      height: 60px;
      border-radius: 15px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.8rem;
    }

    .stat-icon.blue {
      background: linear-gradient(135deg, var(--primary-blue) 0%, var(--info-blue) 100%);
      box-shadow: 0 5px 20px rgba(37, 99, 235, 0.3);
    }

    .stat-icon.green {
      background: linear-gradient(135deg, var(--secondary-green) 0%, #059669 100%);
      box-shadow: 0 5px 20px rgba(16, 185, 129, 0.3);
    }

    .stat-icon.orange {
      background: linear-gradient(135deg, var(--accent-orange) 0%, #D97706 100%);
      box-shadow: 0 5px 20px rgba(245, 158, 11, 0.3);
    }

    .stat-info h3 {
      font-size: 2rem;
      margin-bottom: 5px;
    }

    .stat-info p {
      color: var(--gray-text);
      font-size: 0.9rem;
    }

    /* Students List */
    .students-section {
      background: rgba(255, 255, 255, 0.05);
      backdrop-filter: blur(20px);
      border: 1px solid rgba(255, 255, 255, 0.1);
      border-radius: 20px;
      padding: 30px;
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
    }

    .refresh-btn:hover {
      background: var(--info-blue);
      transform: translateY(-2px);
    }

    .students-list {
      display: grid;
      gap: 20px;
    }

    .student-card {
      background: rgba(255, 255, 255, 0.03);
      border: 1px solid rgba(255, 255, 255, 0.1);
      border-radius: 15px;
      padding: 25px;
      transition: all 0.3s;
      cursor: pointer;
    }

    .student-card:hover {
      background: rgba(255, 255, 255, 0.08);
      border-color: var(--primary-blue);
    }

    .student-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 15px;
    }

    .student-name {
      font-size: 1.2rem;
      font-weight: 700;
      color: var(--primary-blue);
    }

    .engagement-badge {
      padding: 5px 15px;
      border-radius: 20px;
      font-size: 0.85rem;
      font-weight: 600;
    }

    .engagement-badge.beginning {
      background: rgba(245, 158, 11, 0.2);
      color: var(--accent-orange);
    }

    .engagement-badge.active {
      background: rgba(59, 130, 246, 0.2);
      color: var(--info-blue);
    }

    .engagement-badge.highly_engaged {
      background: rgba(16, 185, 129, 0.2);
      color: var(--secondary-green);
    }

    .student-stats {
      display: flex;
      gap: 25px;
      color: var(--gray-text);
      font-size: 0.9rem;
    }

    .student-stats i {
      margin-right: 5px;
      color: var(--primary-blue);
    }

    .loading {
      text-align: center;
      padding: 60px;
      color: var(--gray-text);
    }

    .loading i {
      font-size: 3rem;
      color: var(--primary-blue);
      animation: spin 1s linear infinite;
    }

    @keyframes spin {
      100% { transform: rotate(360deg); }
    }

    .empty-state {
      text-align: center;
      padding: 60px;
      color: var(--gray-text);
    }

    .empty-state i {
      font-size: 4rem;
      margin-bottom: 20px;
      opacity: 0.3;
    }

    @media (max-width: 768px) {
      .dashboard-container {
        padding: 20px;
      }

      .header-right {
        display: none;
      }

      .stats-grid {
        grid-template-columns: 1fr;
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
      <div class="header-subtitle">Tutor View</div>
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
  <!-- Stats Cards -->
  <div class="stats-grid">
    <div class="stat-card">
      <div class="stat-icon blue">
        <i class="fas fa-users"></i>
      </div>
      <div class="stat-info">
        <h3 id="totalStudents">0</h3>
        <p>Total Students</p>
      </div>
    </div>

    <div class="stat-card">
      <div class="stat-icon green">
        <i class="fas fa-comments"></i>
      </div>
      <div class="stat-info">
        <h3 id="totalSessions">0</h3>
        <p>Total Sessions</p>
      </div>
    </div>

    <div class="stat-card">
      <div class="stat-icon orange">
        <i class="fas fa-fire"></i>
      </div>
      <div class="stat-info">
        <h3 id="activeToday">0</h3>
        <p>Active Today</p>
      </div>
    </div>
  </div>

  <!-- Students List -->
  <div class="students-section">
    <div class="section-header">
      <h2 class="section-title">Student Sessions</h2>
      <button class="refresh-btn" onclick="loadSessions()">
        <i class="fas fa-sync-alt"></i> Refresh
      </button>
    </div>

    <div id="studentsList" class="students-list">
      <div class="loading">
        <i class="fas fa-spinner"></i>
        <p>Loading sessions...</p>
      </div>
    </div>
  </div>
</div>

<script>
  async function loadSessions() {
    const studentsList = document.getElementById('studentsList');
    studentsList.innerHTML = '<div class="loading"><i class="fas fa-spinner"></i><p>Loading sessions...</p></div>';

    try {
      const response = await fetch('http://localhost:5000/all_sessions');
      const data = await response.json();

      if (!data.students || data.students.length === 0) {
        studentsList.innerHTML = '<div class="empty-state"><i class="fas fa-inbox"></i><p>No student sessions yet. Students will appear here once they start using ThinKlient.</p></div>';
        return;
      }

      // Update stats
      document.getElementById('totalStudents').textContent = data.total;
      
      let totalSessions = 0;
      let activeToday = 0;
      const today = new Date().toISOString().split('T')[0];

      data.students.forEach(student => {
        totalSessions += student.sessions.length;
        const hasSessionToday = student.sessions.some(s => s.timestamp.startsWith(today));
        if (hasSessionToday) activeToday++;
      });

      document.getElementById('totalSessions').textContent = totalSessions;
      document.getElementById('activeToday').textContent = activeToday;

      // Display students
      studentsList.innerHTML = '';
      data.students.forEach(student => {
        const lastSession = student.sessions[student.sessions.length - 1];
        const engagement = lastSession.assessment.engagement;

        const card = document.createElement('div');
        card.className = 'student-card';
        card.innerHTML = 
          <div class="student-header">
            <div class="student-name"></div>
            <div class="engagement-badge "></div>
          </div>
          <div class="student-stats">
            <span><i class="fas fa-comments"></i>  sessions</span>
            <span><i class="fas fa-question-circle"></i>  questions</span>
            <span><i class="fas fa-brain"></i> </span>
          </div>
        ;
        
        card.onclick = () => viewStudentDetails(student);
        studentsList.appendChild(card);
      });

    } catch (error) {
      console.error('Error loading sessions:', error);
      studentsList.innerHTML = '<div class="empty-state"><i class="fas fa-exclamation-triangle"></i><p>Error loading sessions. Make sure the API server is running!</p></div>';
    }
  }

  function viewStudentDetails(student) {
    // For now, show alert with details
    // In next iteration, we'll create a detailed view page
    alert(Student: \nTotal Sessions: \n\nClick OK to see more details (coming soon!));
  }

  // Load sessions on page load
  loadSessions();
</script>

</body>
</html>
'@

$dashboardContent | Out-File .\thinKlient\tutor_dashboard.html -Encoding UTF8

Write-Host 'Tutor dashboard created!' -ForegroundColor Green
