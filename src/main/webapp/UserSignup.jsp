<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>ParkEase - Create Account</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
  <style>
    :root {
      --primary-color: #2C3E50;
      --secondary-color: #3498DB;
      --accent-color: #E74C3C;
      --success-color: #27AE60;
    }

    body {
      background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
      min-height: 100vh;
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
    }

    .register-container {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
    }

    .register-card {
      background: rgba(255, 255, 255, 0.95);
      backdrop-filter: blur(20px);
      border-radius: 20px;
      box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
      border: 1px solid rgba(255, 255, 255, 0.2);
      overflow: hidden;
      max-width: 500px;
      width: 100%;
    }

    .register-header {
      background: linear-gradient(135deg, var(--success-color), var(--secondary-color));
      color: white;
      padding: 35px 40px 25px;
      text-align: center;
      position: relative;
    }

    .register-header::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      bottom: 0;
      background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="25" cy="25" r="2" fill="%23ffffff20"/><circle cx="75" cy="35" r="1" fill="%23ffffff30"/><circle cx="45" cy="75" r="1.5" fill="%23ffffff25"/><circle cx="15" cy="60" r="1" fill="%23ffffff35"/></svg>');
      background-size: 80px 80px;
      animation: drift 20s ease-in-out infinite;
    }

    @keyframes drift {
      0%, 100% { transform: translate(0px, 0px); }
      50% { transform: translate(-10px, -5px); }
    }

    .brand-icon {
      font-size: 3rem;
      margin-bottom: 10px;
      position: relative;
      z-index: 2;
    }

    .brand-title {
      font-size: 1.8rem;
      font-weight: 800;
      margin: 0;
      position: relative;
      z-index: 2;
    }

    .brand-subtitle {
      font-size: 0.85rem;
      opacity: 0.9;
      margin-top: 5px;
      position: relative;
      z-index: 2;
    }

    .register-body {
      padding: 35px 40px;
    }

    .form-control {
      border: 2px solid #e9ecef;
      border-radius: 12px;
      padding: 15px;
      font-size: 16px;
      transition: all 0.3s ease;
      background: #f8f9fa;
      margin-bottom: 15px;
    }

    .form-control:focus {
      border-color: var(--success-color);
      box-shadow: 0 0 0 0.25rem rgba(39, 174, 96, 0.15);
      background: white;
      transform: translateY(-2px);
    }

    .form-label {
      font-weight: 600;
      color: var(--primary-color);
      margin-bottom: 8px;
      display: flex;
      align-items: center;
    }

    .btn-register {
      background: linear-gradient(135deg, var(--success-color), var(--secondary-color));
      border: none;
      border-radius: 12px;
      padding: 15px;
      font-size: 16px;
      font-weight: 600;
      color: white;
      width: 100%;
      transition: all 0.3s ease;
      box-shadow: 0 8px 25px rgba(39, 174, 96, 0.3);
    }

    .btn-register:hover {
      transform: translateY(-3px);
      box-shadow: 0 12px 35px rgba(39, 174, 96, 0.4);
      color: white;
    }

    .btn-register:active {
      transform: translateY(-1px);
    }

    .login-link {
      color: var(--secondary-color);
      text-decoration: none;
      font-weight: 600;
      transition: all 0.3s ease;
    }

    .login-link:hover {
      color: var(--primary-color);
      text-decoration: underline;
    }

    .alert-custom {
      border: none;
      border-radius: 12px;
      padding: 15px 20px;
      margin-bottom: 20px;
      border-left: 4px solid var(--accent-color);
      background: rgba(231, 76, 60, 0.1);
      color: var(--accent-color);
      animation: shake 0.5s;
    }

    @keyframes shake {
      0%, 100% { transform: translateX(0); }
      20%, 60% { transform: translateX(-5px); }
      40%, 80% { transform: translateX(5px); }
    }

    .password-strength {
      margin-top: 8px;
      font-size: 12px;
    }

    .password-requirements {
      font-size: 12px;
      color: #6c757d;
      margin-top: 5px;
    }

    .password-toggle {
      position: absolute;
      right: 15px;
      top: 50%;
      transform: translateY(-50%);
      background: none;
      border: none;
      color: #6c757d;
      cursor: pointer;
      z-index: 5;
    }

    .input-group {
      position: relative;
    }

    .divider {
      display: flex;
      align-items: center;
      margin: 25px 0 20px;
      color: #6c757d;
      font-size: 14px;
    }

    .divider::before,
    .divider::after {
      content: '';
      flex: 1;
      height: 1px;
      background: #dee2e6;
    }

    .divider span {
      padding: 0 15px;
      background: white;
    }
    .name-fields {
      display: flex;
      gap: 15px;
    }
    .name-fields .form-control {
      flex: 1;
    }

    @media (max-width: 576px) {
      .register-body {
        padding: 30px 25px;
      }

      .register-header {
        padding: 25px 25px 20px;
      }

      .brand-title {
        font-size: 1.5rem;
      }
    }
  </style>
</head>
<body>
<div class="register-container">
  <div class="register-card">
    <!-- Header -->
    <div class="register-header">
      <div class="brand-icon">
        <i class="bi bi-person-plus-fill"></i>
      </div>
      <h1 class="brand-title">Join ParkEase</h1>
      <p class="brand-subtitle">Create your parking account</p>
    </div>

    <!-- Body -->
    <div class="register-body">
      <div class="text-center mb-4">
        <h3 class="fw-bold text-dark">Create Account</h3>
        <p class="text-muted">Join thousands managing their parking</p>
      </div>

      <!-- Error Alert -->
      <c:if test="${not empty error}">
        <div class="alert alert-custom alert-dismissible fade show" role="alert">
          <i class="bi bi-exclamation-triangle-fill me-2"></i>
            ${error}
          <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
      </c:if>

      <!-- Registration Form -->
      <form action="${pageContext.request.contextPath}/user-signup" method="post" id="registerForm">
        <div class="mb-3">
          <label for="fullName" class="form-label">
            <i class="bi bi-person-fill me-2"></i>Full Name
          </label>
          <div class="name-fields">
            <input type="text"
                   class="form-control"
                   id="firstName"
                   name="firstName"
                   value="${param.firstName}"
                   placeholder="Enter your first name"
                   required>
            <input type="text"
                   class="form-control"
                   id="lastName"
                   name="lastName"
                   value="${param.lastName}"
                   placeholder="Enter your last name"
                   required>
          </div>
        </div>

        <div class="mb-3">
          <label for="email" class="form-label">
            <i class="bi bi-envelope-fill me-2"></i>Email Address
          </label>
          <input type="email"
                 class="form-control"
                 id="email"
                 name="email"
                 value="${param.email}"
                 placeholder="Enter your email"
                 required>
        </div>

        <div class="mb-3">
          <label for="phoneNumber" class="form-label">
            <i class="bi bi-telephone-fill me-2"></i>Phone Number
          </label>
          <input type="tel"
                 class="form-control"
                 id="phoneNumber"
                 name="phoneNumber"
                 value="${param.phoneNumber}"
                 placeholder="Enter your phone number"
                 required>
        </div>

        <div class="mb-3">
          <label for="password" class="form-label">
            <i class="bi bi-lock-fill me-2"></i>Password
          </label>
          <div class="input-group">
            <input type="password"
                   class="form-control"
                   id="password"
                   name="password"
                   placeholder="Create a strong password"
                   minlength="8"
                   required>
            <button type="button" class="password-toggle" onclick="togglePassword('password')">
              <i class="bi bi-eye-fill" id="password-toggle-icon"></i>
            </button>
          </div>
          <div class="password-strength">
            <div class="strength-bar">
              <div class="strength-fill" id="strengthBar"></div>
            </div>
            <div class="password-requirements mt-2">
              <div class="requirement" id="length">
                <i class="bi bi-x-circle me-2"></i>At least 8 characters
              </div>
              <div class="requirement" id="uppercase">
                <i class="bi bi-x-circle me-2"></i>One uppercase letter
              </div>
              <div class="requirement" id="lowercase">
                <i class="bi bi-x-circle me-2"></i>One lowercase letter
              </div>
              <div class="requirement" id="number">
                <i class="bi bi-x-circle me-2"></i>One number
              </div>
            </div>
          </div>
        </div>

        <div class="mb-4">
          <label for="confirmPassword" class="form-label">
            <i class="bi bi-shield-lock-fill me-2"></i>Confirm Password
          </label>
          <div class="input-group">
            <input type="password"
                   class="form-control"
                   id="confirmPassword"
                   name="confirmPassword"
                   placeholder="Confirm your password"
                   required>
            <button type="button" class="password-toggle" onclick="togglePassword('confirmPassword')">
              <i class="bi bi-eye-fill" id="confirmPassword-toggle-icon"></i>
            </button>
          </div>
          <div id="passwordMatch" class="password-requirements mt-1">
            <small class="text-muted">Password confirmation will be validated on server</small>
          </div>
        </div>

        <div class="mb-4">
          <div class="form-check">
            <input class="form-check-input" type="checkbox" id="agreeTerms" name="agreeTerms" required>
            <label class="form-check-label text-muted" for="agreeTerms">
              I agree to the <a href="#" class="login-link">Terms of Service</a> and
              <a href="#" class="login-link">Privacy Policy</a>
            </label>
          </div>
        </div>

        <button type="submit" class="btn btn-register" id="registerBtn">
          <i class="bi bi-person-plus me-2"></i>
          Create Account
        </button>

        <div class="divider">
          <span>Already have an account?</span>
        </div>

        <div class="text-center">
          <p class="text-muted mb-0">
            <a href="${pageContext.request.contextPath}/user-login" class="login-link">
              Sign In Instead
            </a>
          </p>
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

  // Auto-focus on full name field
  document.getElementById('fullName').focus();
</script>