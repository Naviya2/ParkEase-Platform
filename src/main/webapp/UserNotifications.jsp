<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Notifications - Parking Management System</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    :root {
      --primary-color: #2C3E50;
      --secondary-color: #3498DB;
      --success-color: #27AE60;
      --warning-color: #F39C12;
      --danger-color: #E74C3C;
      --light-bg: #F8F9FA;
      --dark-text: #2C3E50;
      --read-bg: #f8f9fa;
      --read-text: #6c757d;
    }

    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      background-color: var(--light-bg);
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      color: var(--dark-text);
    }

    /* Header */
    .page-header {
      background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
      color: white;
      padding: 20px 0;
      box-shadow: 0 2px 20px rgba(0,0,0,0.1);
      margin-bottom: 30px;
    }

    .back-button {
      background: rgba(255,255,255,0.2);
      border: 1px solid rgba(255,255,255,0.3);
      color: white;
      border-radius: 8px;
      padding: 10px 20px;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      transition: all 0.3s ease;
      font-weight: 500;
    }

    .back-button:hover {
      background: rgba(255,255,255,0.3);
      color: white;
      transform: translateX(-3px);
    }

    .page-title {
      font-size: 2rem;
      font-weight: 700;
      margin: 0;
    }

    /* Main Content */
    .main-container {
      max-width: 1200px;
      margin: 0 auto;
      padding: 0 20px 40px;
    }

    /* Notifications Container */
    .notifications-container {
      background: white;
      border-radius: 15px;
      box-shadow: 0 5px 20px rgba(0,0,0,0.05);
      overflow: hidden;
      padding: 20px;
    }

    .notification-item {
      display: flex;
      padding: 20px;
      border-bottom: 1px solid #f1f3f5;
      transition: all 0.3s ease;
    }

    .notification-item:last-child {
      border-bottom: none;
    }

    .notification-item:hover {
      background-color: #f0f7ff;
    }

    .notification-item.unread {
      background-color: #f0f7ff;
      border-left: 4px solid var(--secondary-color);
    }

    /* ✅ Grayed out read notifications */
    .notification-item.read {
      background-color: #e9ecef; /* Gray background for read notifications */
      border-left: 4px solid #dee2e6;
      opacity: 0.9;
    }

    .notification-item.read .notification-icon {
      opacity: 0.6;
    }

    .notification-icon {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-right: 15px;
      font-size: 1.2rem;
    }

    .notification-booking {
      background-color: #e3f2fd;
      color: var(--secondary-color);
    }

    .notification-payment {
      background-color: #e8f5e9;
      color: var(--success-color);
    }

    .notification-system {
      background-color: #fff3e0;
      color: var(--warning-color);
    }

    .notification-content {
      flex: 1;
    }

    .notification-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 8px;
    }

    .notification-title {
      font-weight: 600;
      margin: 0;
      color: var(--dark-text);
    }

    .notification-item.read .notification-title {
      color: var(--read-text);
      font-weight: 500;
    }

    .notification-time {
      color: #6c757d;
      font-size: 0.85rem;
    }

    .notification-item.read .notification-time {
      color: #adb5bd;
    }

    .notification-message {
      color: #495057;
      margin-bottom: 10px;
    }

    .notification-item.read .notification-message {
      color: var(--read-text);
    }

    /* Empty State */
    .empty-state {
      text-align: center;
      padding: 80px 20px;
      color: #6c757d;
    }

    .empty-state i {
      font-size: 5rem;
      color: #dee2e6;
      margin-bottom: 20px;
    }

    .empty-state h4 {
      color: var(--dark-text);
      margin-bottom: 10px;
      font-weight: 600;
    }

    .empty-state p {
      margin-bottom: 20px;
    }

    /* Alert Messages */
    .alert {
      border-radius: 10px;
      border: none;
      margin-bottom: 20px;
      padding: 15px 20px;
    }

    .alert-success {
      background-color: #dcfce7;
      color: #15803d;
    }

    .alert-danger {
      background-color: #fee2e2;
      color: #991b1b;
    }

    .alert-info {
      background-color: #dbeafe;
      color: #1e40af;
    }

    /* Responsive */
    @media (max-width: 768px) {
      .page-title {
        font-size: 1.5rem;
      }

      .notification-header {
        flex-direction: column;
        align-items: flex-start;
      }

      .notification-time {
        margin-top: 5px;
      }

      .main-container {
        padding: 0 15px 30px;
      }
    }
  </style>
</head>
<body>
<!-- Page Header -->
<div class="page-header">
  <div class="container">
    <div class="row align-items-center">
      <div class="col-md-6">
        <a href="${pageContext.request.contextPath}/user-dashboard" class="back-button">
          <i class="bi bi-arrow-left"></i>
          Back to Dashboard
        </a>
      </div>
      <div class="col-md-6 text-end mt-3 mt-md-0">
        <h1 class="page-title">
          <i class="bi bi-bell me-2"></i>Notifications
        </h1>
      </div>
    </div>
  </div>
</div>

<!-- Main Content -->
<div class="main-container">
  <!-- Alert Messages -->
  <c:if test="${not empty successMessage}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
      <i class="bi bi-check-circle-fill me-2"></i>${successMessage}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <c:if test="${not empty errorMessage}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
      <i class="bi bi-exclamation-triangle-fill me-2"></i>${errorMessage}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <c:if test="${not empty infoMessage}">
    <div class="alert alert-info alert-dismissible fade show" role="alert">
      <i class="bi bi-info-circle-fill me-2"></i>${infoMessage}
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  </c:if>

  <!-- Notifications List -->
  <div class="notifications-container">
    <c:forEach var="notification" items="${notifications}">
      <div class="notification-item ${notification.status == 'read' ? 'read' : 'unread'}">
        <div class="notification-icon notification-${notification.type}">
          <c:choose>
            <c:when test="${notification.type == 'Reservation'}">
              <i class="bi bi-calendar-check"></i>
            </c:when>
            <c:when test="${notification.type == 'Payment'}">
              <i class="bi bi-credit-card"></i>
            </c:when>
            <c:when test="${notification.type == 'System'}">
              <i class="bi bi-gear"></i>
            </c:when>
            <c:otherwise>
              <i class="bi bi-info-circle"></i>
            </c:otherwise>
          </c:choose>
        </div>
        <div class="notification-content">
          <div class="notification-header">
            <h6 class="notification-title">About ${notification.type}</h6>
            <small class="notification-date">${notification.date}</small>
          </div>
          <p class="notification-message">${notification.message}</p>
          <c:if test="${notification.status == 'unread'}">
            <form action="${pageContext.request.contextPath}/user-notifications" method="post" style="display:inline;">
              <input type="hidden" name="action" value="markread">
              <input type="hidden" name="notificationId" value="${notification.notificationId}">
              <button type="submit" class="btn btn-sm btn-outline-primary">Mark as Read</button>
            </form>
          </c:if>

          <form action="${pageContext.request.contextPath}/user-notifications" method="post" style="display:inline;">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="notificationId" value="${notification.notificationId}">
            <button type="submit" class="btn btn-sm btn-outline-danger">
              <i class="bi bi-trash"></i> Delete
            </button>
          </form>
        </div>
      </div>
    </c:forEach>

    <!-- Empty state if no notifications -->
    <c:if test="${empty notifications}">
      <div class="empty-state">
        <i class="bi bi-bell-slash"></i>
        <h4>No Notifications</h4>
        <p>You're all caught up! New notifications will appear here.</p>
      </div>
    </c:if>
  </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
