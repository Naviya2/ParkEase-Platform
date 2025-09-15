<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>ParkEase - Admin Portal</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
  <style>
    :root {
      --primary-color: #1A252F;
      --secondary-color: #2C3E50;
      --accent-color: #E74C3C;
      --success-color: #27AE60;
      --admin-gold: #F39C12;
      --admin-dark: #0F1419;
    }

    body {
      background: linear-gradient(135deg, var(--admin-dark) 0%, var(--primary-color) 50%, var(--secondary-color) 100%);
      min-height: 100vh;
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      position: relative;
    }

    body::before {
      content: '';
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 200"><defs><pattern id="grid" width="20" height="20" patternUnits="userSpaceOnUse"><path d="M 20 0 L 0 0 0 20" fill="none" stroke="%23ffffff08" stroke-width="1"/></pattern></defs><rect width="100%" height="100%" fill="url(%23grid)"/></svg>');
      pointer-events: none;
      z-index: 1;
    }

    .admin-login-container {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
      position: relative;
      z-index: 2;
    }

    .admin-login-card {
      background: rgba(26, 37, 47, 0.95);
      backdrop-filter: blur(20px);
      border-radius: 25px;
      box-shadow:
              0 25px 80px rgba(0, 0, 0, 0.4),
              0 0 0 1px rgba(255, 255, 255, 0.1),
              inset 0 1px 0 rgba(255, 255, 255, 0.1);
      overflow: hidden;
      max-width: 480px;
      width: 100%;
      position: relative;
    }

    .admin-login-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 4px;
      background: linear-gradient(90deg, var(--admin-gold), var(--accent-color), var(--admin-gold));
      animation: shimmer 3s ease-in-out infinite;
    }

    @keyframes shimmer {
      0%, 100% { opacity: 0.8; }
      50% { opacity: 1; }
    }

    .admin-header {
      background: linear-gradient(135deg, var(--admin-dark), var(--primary-color));
      color: white;
      padding: 45px 40px 35px;
      text-align: center;
      position: relative;
      border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }

    .admin-header::after {
      content: '';
      position: absolute;
      bottom: 0;
      left: 50%;
      transform: translateX(-50%);
      width: 60px;
      height: 3px;
      background: linear-gradient(90deg, var(--admin-gold), var(--accent-color));
      border-radius: 2px;
    }

    .admin-badge {
      display: inline-flex;
      align-items: center;
      background: linear-gradient(135deg, var(--admin-gold), #E67E22);
      color: white;
      padding: 8px 16px;
      border-radius: 20px;
      font-size: 0.85rem;
      font-weight: 600;
      margin-bottom: 20px;
      box-shadow: 0 4px 15px rgba(243, 156, 18, 0.3);
    }

    .brand-icon {
      font-size: 3.5rem;
      margin-bottom: 15px;
      color: var(--admin-gold);
      text-shadow: 0 0 20px rgba(243, 156, 18, 0.5);
    }

    .brand-title {
      font-size: 2.2rem;
      font-weight: 800;
      margin: 0;
      background: linear-gradient(135deg, #ffffff, #BDC3C7);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .brand-subtitle {
      font-size: 0.9rem;
      opacity: 0.8;
      margin-top: 8px;
      color: var(--admin-gold);
    }

    .admin-body {
      padding: 40px;
      background: var(--primary-color);
      color: white;
    }

    .welcome-text {
      text-align: center;
      margin-bottom: 30px;
    }

    .welcome-text h3 {
      color: white;
      font-weight: 700;
      margin-bottom: 8px;
    }

    .welcome-text p {
      color: #BDC3C7;
      font-size: 0.9rem;
    }

    .form-control, select.form-control {
      border: 2px solid rgba(255, 255, 255, 0.1);
      border-radius: 12px;
      padding: 16px 20px;
      font-size: 16px;
      transition: all 0.3s ease;
      background: rgba(255, 255, 255, 0.05);
      color: white;
      margin-bottom: 20px;
    }

    select.form-control {
      cursor: pointer;
      appearance: none;
      background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23F39C12' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6,9 12,15 18,9'%3e%3c/polyline%3e%3c/svg%3e");
      background-repeat: no-repeat;
      background-position: right 20px center;
      background-size: 20px;
      padding-right: 50px;
    }

    select.form-control option {
      background-color: var(--primary-color);
      color: white;
      padding: 12px;
    }

    select.form-control:focus {
      border-color: var(--admin-gold);
      box-shadow:
              0 0 0 0.25rem rgba(243, 156, 18, 0.25),
              0 0 20px rgba(243, 156, 18, 0.1);
      background: rgba(255, 255, 255, 0.08);
    }

    .role-indicator {
      display: inline-block;
      padding: 4px 8px;
      border-radius: 20px;
      font-size: 0.75rem;
      font-weight: 600;
      margin-left: 10px;
      transition: all 0.3s ease;
    }

    .form-control::placeholder {
      color: rgba(255, 255, 255, 0.5);
    }

    .form-control:focus {
      border-color: var(--admin-gold);
      box-shadow:
              0 0 0 0.25rem rgba(243, 156, 18, 0.25),
              0 0 20px rgba(243, 156, 18, 0.1);
      background: rgba(255, 255, 255, 0.08);
      transform: translateY(-2px);
      color: white;
    }

    .form-label {
      font-weight: 600;
      color: #ECF0F1;
      margin-bottom: 10px;
      display: flex;
      align-items: center;
      font-size: 0.95rem;
    }

    .form-label i {
      color: var(--admin-gold);
    }

    .btn-admin-login {
      background: linear-gradient(135deg, var(--admin-gold), #E67E22);
      border: none;
      border-radius: 12px;
      padding: 16px;
      font-size: 16px;
      font-weight: 600;
      color: white;
      width: 100%;
      transition: all 0.3s ease;
      box-shadow:
              0 8px 25px rgba(243, 156, 18, 0.3),
              0 0 0 1px rgba(255, 255, 255, 0.1);
      position: relative;
      overflow: hidden;
    }

    .btn-admin-login::before {
      content: '';
      position: absolute;
      top: 0;
      left: -100%;
      width: 100%;
      height: 100%;
      background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
      transition: left 0.6s;
    }

    .btn-admin-login:hover::before {
      left: 100%;
    }

    .btn-admin-login:hover {
      transform: translateY(-3px);
      box-shadow:
              0 12px 35px rgba(243, 156, 18, 0.4),
              0 0 0 1px rgba(255, 255, 255, 0.15);
      color: white;
    }

    .btn-admin-login:active {
      transform: translateY(-1px);
    }

    .security-features {
      background: rgba(0, 0, 0, 0.2);
      border-radius: 10px;
      padding: 20px;
      margin: 25px 0;
      border: 1px solid rgba(255, 255, 255, 0.1);
    }

    .security-title {
      font-size: 0.9rem;
      font-weight: 600;
      color: var(--admin-gold);
      margin-bottom: 15px;
      display: flex;
      align-items: center;
    }

    .security-item {
      display: flex;
      align-items: center;
      color: #BDC3C7;
      font-size: 0.85rem;
      margin-bottom: 8px;
    }

    .security-item:last-child {
      margin-bottom: 0;
    }

    .security-item i {
      color: var(--success-color);
      margin-right: 10px;
    }

    .alert-custom {
      border: none;
      border-radius: 12px;
      padding: 15px 20px;
      margin-bottom: 25px;
      border-left: 4px solid var(--accent-color);
      background: rgba(231, 76, 60, 0.15);
      color: #ff6b6b;
      animation: shake 0.5s;
    }

    @keyframes shake {
      0%, 100% { transform: translateX(0); }
      20%, 60% { transform: translateX(-5px); }
      40%, 80% { transform: translateX(5px); }
    }

    .password-toggle {
      position: absolute;
      right: 20px;
      top: 50%;
      transform: translateY(-50%);
      background: none;
      border: none;
      color: rgba(255, 255, 255, 0.6);
      cursor: pointer;
      z-index: 5;
      transition: color 0.3s ease;
    }

    .password-toggle:hover {
      color: var(--admin-gold);
    }

    .input-group {
      position: relative;
    }

    .login-options {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 25px;
      flex-wrap: wrap;
      gap: 10px;
    }

    .remember-me {
      display: flex;
      align-items: center;
    }

    .form-check-input:checked {
      background-color: var(--admin-gold);
      border-color: var(--admin-gold);
    }

    .form-check-label {
      color: #BDC3C7;
      font-size: 0.9rem;
      margin-left: 8px;
    }

    .forgot-password {
      color: var(--admin-gold);
      text-decoration: none;
      font-weight: 500;
      font-size: 0.9rem;
      transition: all 0.3s ease;
    }

    .forgot-password:hover {
      color: #E67E22;
      text-decoration: underline;
    }

    .back-to-site {
      text-align: center;
      margin-top: 25px;
      padding-top: 25px;
      border-top: 1px solid rgba(255, 255, 255, 0.1);
    }

    .back-link {
      color: #BDC3C7;
      text-decoration: none;
      font-size: 0.9rem;
      transition: all 0.3s ease;
      display: inline-flex;
      align-items: center;
    }

    .back-link:hover {
      color: var(--admin-gold);
    }

    .session-info {
      background: rgba(0, 0, 0, 0.3);
      border-radius: 8px;
      padding: 12px;
      margin-top: 20px;
      font-size: 0.8rem;
      color: rgba(255, 255, 255, 0.7);
      text-align: center;
    }

    @media (max-width: 576px) {
      .admin-body {
        padding: 30px 25px;
      }

      .admin-header {
        padding: 35px 25px 25px;
      }

      .brand-title {
        font-size: 1.8rem;
      }

      .login-options {
        flex-direction: column;
        align-items: flex-start;
      }
    }
  </style>
</head>
<body>
<div class="admin-login-container">
  <div class="admin-login-card">
    <!-- Header -->
    <div class="admin-header">
      <div class="admin-badge">
        <i class="bi bi-people me-2"></i>
        Staff Portal
      </div>
      <div class="brand-icon">
        <i class="bi bi-gear-wide-connected"></i>
      </div>
      <h1 class="brand-title">ParkEase</h1>
      <p class="brand-subtitle">Staff Management System</p>
    </div>

    <!-- Body -->
    <div class="admin-body">
      <div class="welcome-text">
        <h3>Staff Portal Access</h3>
        <p>Secure login for authorized personnel</p>
      </div>

      <!-- Error Alert -->
      <c:if test="${not empty error}">
        <div class="alert alert-custom alert-dismissible fade show" role="alert">
          <i class="bi bi-exclamation-triangle-fill me-2"></i>
            ${error}
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
      </c:if>

      <!-- Login Form -->
      <form action="${pageContext.request.contextPath}/admin/login" method="post" id="adminLoginForm">
        <div class="mb-3">
          <label for="adminUsername" class="form-label">
            <i class="bi bi-person-circle me-2"></i>Username
          </label>
          <input type="text"
                 class="form-control"
                 id="adminUsername"
                 name="adminUsername"
                 value="${param.adminUsername}"
                 placeholder="Enter your username"
                 autocomplete="username"
                 required>
        </div>

        <div class="mb-3">
          <label for="userRole" class="form-label">
            <i class="bi bi-person-badge me-2"></i>Select Role
          </label>
          <select class="form-control" id="userRole" name="userRole" required>
            <option value="">Choose your role...</option>
            <option value="SYSTEM_ADMIN" ${param.userRole == 'SYSTEM_ADMIN' ? 'selected' : ''}>
              <i class="bi bi-gear-wide"></i> System Administrator
            </option>
            <option value="FINANCE_OFFICER" ${param.userRole == 'FINANCE_OFFICER' ? 'selected' : ''}>
              <i class="bi bi-calculator"></i> Finance Officer
            </option>
            <option value="CUSTOMER_SUPPORT" ${param.userRole == 'CUSTOMER_SUPPORT' ? 'selected' : ''}>
              <i class="bi bi-headset"></i> Customer Support Executive
            </option>
            <option value="PARKING_SUPERVISOR" ${param.userRole == 'PARKING_SUPERVISOR' ? 'selected' : ''}>
              <i class="bi bi-building"></i> Parking Area Supervisor
            </option>
          </select>
        </div>

        <div class="mb-3">
          <label for="adminPassword" class="form-label">
            <i class="bi bi-key me-2"></i>Password
          </label>
          <div class="input-group">
            <input type="password"
                   class="form-control"
                   id="adminPassword"
                   name="adminPassword"
                   placeholder="Enter your password"
                   autocomplete="current-password"
                   required>
            <button type="button" class="password-toggle" onclick="togglePassword('adminPassword')">
              <i class="bi bi-eye-fill" id="adminPassword-toggle-icon"></i>
            </button>
          </div>
        </div>

        <div class="login-options">
          <div class="remember-me">
            <input class="form-check-input" type="checkbox" id="rememberAdmin" name="rememberAdmin">
            <label class="form-check-label" for="rememberAdmin">
              Keep me signed in
            </label>
          </div>
          <a href="${pageContext.request.contextPath}/admin/forgot-password" class="forgot-password">
            Forgot Password?
          </a>
        </div>

        <!-- Security Features -->
        <div class="security-features">
          <div class="security-title">
            <i class="bi bi-shield-lock me-2"></i>
            Security Features Active
          </div>
          <div class="security-item">
            <i class="bi bi-check-circle"></i>
            Two-factor authentication ready
          </div>
          <div class="security-item">
            <i class="bi bi-check-circle"></i>
            Session monitoring enabled
          </div>
          <div class="security-item">
            <i class="bi bi-check-circle"></i>
            Encrypted data transmission
          </div>
          <div class="security-item">
            <i class="bi bi-check-circle"></i>
            Login attempt tracking
          </div>
        </div>

        <button type="submit" class="btn btn-admin-login" id="adminLoginBtn">
          <i class="bi bi-box-arrow-in-right me-2"></i>
          Access Dashboard
        </button>

        <div class="session-info">
          <i class="bi bi-info-circle me-2"></i>
          Session will expire after 30 minutes of inactivity
        </div>

        <div class="back-to-site">
          <a href="${pageContext.request.contextPath}/" class="back-link">
            <i class="bi bi-arrow-left me-2"></i>
            Back to Main Site
          </a>
        </div>
      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function togglePassword(fieldId) {
    const passwordField = document.getElementById(fieldId);
    const toggleIcon = document.getElementById(fieldId + '-toggle-icon');

    if (passwordField.type === 'password') {
      passwordField.type = 'text';
      toggleIcon.className = 'bi bi-eye-slash-fill';
    } else {
      passwordField.type = 'password';
      toggleIcon.className = 'bi bi-eye-fill';
    }
  }

  // Auto-focus on username field
  document.getElementById('adminUsername').focus();
</script>
</body>
</html>