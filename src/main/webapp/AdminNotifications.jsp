<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Notifications - ParkEase Admin</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
  <style>
    :root {
      --primary-color: #1A252F;
      --secondary-color: #2C3E50;
      --success-color: #27AE60;
      --warning-color: #F39C12;
      --danger-color: #E74C3C;
      --info-color: #8E44AD;
      --admin-gold: #F39C12;
      --light-bg: #F8F9FA;
      --dark-text: #2C3E50;
    }

    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
      background-color: var(--light-bg);
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      color: var(--dark-text);
    }

    .admin-header {
      background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
      color: white;
      padding: 15px 0;
      box-shadow: 0 2px 20px rgba(0,0,0,0.1);
      position: sticky;
      top: 0;
      z-index: 1000;
    }

    .admin-info {
      display: flex;
      align-items: center;
      gap: 15px;
    }

    .admin-avatar {
      width: 50px;
      height: 50px;
      background: linear-gradient(135deg, var(--admin-gold), #E67E22);
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.5rem;
      font-weight: 600;
      box-shadow: 0 4px 15px rgba(243, 156, 18, 0.3);
    }

    .admin-details h5 { margin: 0; font-weight: 600; }
    .admin-details p { margin: 0; opacity: 0.9; font-size: 0.9rem; }

    .role-badge {
      background: rgba(255,255,255,0.2);
      padding: 4px 12px;
      border-radius: 15px;
      font-size: 0.8rem;
      font-weight: 600;
      margin-left: 10px;
    }

    .brand-title {
      font-size: 1.8rem;
      font-weight: 800;
      color: white;
      text-decoration: none;
    }

    .logout-btn {
      background: rgba(255,255,255,0.2);
      border: 1px solid rgba(255,255,255,0.3);
      color: white;
      border-radius: 25px;
      padding: 8px 20px;
      transition: all 0.3s ease;
    }

    .logout-btn:hover {
      background: rgba(255,255,255,0.3);
      color: white;
    }

    .nav-tabs-custom {
      background: white;
      border-bottom: 1px solid #dee2e6;
      padding: 0 20px;
      overflow-x: auto;
    }

    .nav-tabs-custom .nav-link {
      border: none;
      color: var(--dark-text);
      font-weight: 500;
      padding: 15px 20px;
      border-radius: 0;
      position: relative;
      transition: all 0.3s ease;
      white-space: nowrap;
    }

    .nav-tabs-custom .nav-link.active {
      background: none;
      color: var(--admin-gold);
      border-bottom: 3px solid var(--admin-gold);
    }

    .nav-tabs-custom .nav-link:hover:not(.active) {
      color: var(--admin-gold);
      background: rgba(243, 156, 18, 0.05);
    }

    .dashboard-content {
      padding: 30px;
      min-height: calc(100vh - 120px);
    }

    .admin-card {
      background: white;
      border-radius: 15px;
      padding: 25px;
      box-shadow: 0 8px 25px rgba(0,0,0,0.08);
      border: 1px solid rgba(0,0,0,0.05);
      transition: all 0.3s ease;
      margin-bottom: 25px;
    }

    .admin-table {
      background: white;
      border-radius: 15px;
      overflow: hidden;
      box-shadow: 0 8px 25px rgba(0,0,0,0.08);
    }

    .table { margin-bottom: 0; }

    .table th {
      background: var(--light-bg);
      border: none;
      font-weight: 600;
      color: var(--dark-text);
      padding: 20px 15px;
      font-size: 0.9rem;
      text-transform: uppercase;
    }

    .table td {
      padding: 20px 15px;
      border: none;
      border-top: 1px solid #f1f3f4;
      vertical-align: middle;
    }

    .status-badge {
      padding: 6px 12px;
      border-radius: 15px;
      font-size: 0.8rem;
      font-weight: 600;
      text-transform: uppercase;
    }

    .status-active { background: rgba(39, 174, 96, 0.1); color: var(--success-color); }
    .status-draft { background: rgba(149, 165, 166, 0.1); color: #95a5a6; }
    .status-scheduled { background: rgba(243, 156, 18, 0.1); color: var(--warning-color); }

    .notification-type {
      padding: 6px 12px;
      border-radius: 15px;
      font-size: 0.8rem;
      font-weight: 600;
      text-transform: uppercase;
    }

    .type-general { background: rgba(52, 152, 219, 0.1); color: #3498DB; }
    .type-promotion { background: rgba(155, 89, 182, 0.1); color: #9B59B6; }
    .type-alert { background: rgba(231, 76, 60, 0.1); color: var(--danger-color); }
    .type-maintenance { background: rgba(243, 156, 18, 0.1); color: var(--warning-color); }

    .btn-action {
      padding: 8px 16px;
      border-radius: 8px;
      font-size: 0.85rem;
      font-weight: 500;
      border: none;
      margin: 0 3px;
      transition: all 0.3s ease;
    }

    .btn-view {
      background: var(--info-color);
      color: white;
    }

    .btn-view:hover {
      background: #7D3C98;
      color: white;
      transform: translateY(-2px);
    }

    .btn-delete {
      background: var(--danger-color);
      color: white;
    }

    .btn-delete:hover {
      background: #c0392b;
      color: white;
      transform: translateY(-2px);
    }

    .btn-admin {
      background: linear-gradient(135deg, var(--admin-gold), #E67E22);
      color: white;
      border: none;
      padding: 12px 25px;
      border-radius: 10px;
      font-weight: 600;
      transition: all 0.3s ease;
    }

    .btn-admin:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(243, 156, 18, 0.3);
      color: white;
    }

    .btn-back {
      background: white;
      color: var(--primary-color);
      border: 2px solid var(--primary-color);
      padding: 10px 20px;
      border-radius: 10px;
      font-weight: 600;
      transition: all 0.3s ease;
      text-decoration: none;
      display: inline-block;
    }

    .btn-back:hover {
      background: var(--primary-color);
      color: white;
      transform: translateY(-2px);
    }

    .form-control, .form-select {
      border-radius: 10px;
      border: 2px solid #e9ecef;
      padding: 12px 15px;
      margin-bottom: 15px;
      transition: all 0.3s ease;
    }

    .form-control:focus, .form-select:focus {
      border-color: var(--admin-gold);
      box-shadow: 0 0 0 0.25rem rgba(243, 156, 18, 0.15);
    }

    .form-label {
      font-weight: 600;
      color: var(--dark-text);
      margin-bottom: 8px;
    }

    .modal-content {
      border-radius: 20px;
      border: none;
      box-shadow: 0 20px 60px rgba(0,0,0,0.3);
    }

    .modal-header {
      background: linear-gradient(135deg, var(--primary-color), var(--admin-gold));
      color: white;
      border-radius: 20px 20px 0 0;
      border-bottom: none;
      padding: 25px 30px;
    }

    .modal-title {
      font-weight: 700;
      font-size: 1.3rem;
    }

    .btn-close { filter: invert(1); }
    .modal-body { padding: 30px; }
    .modal-footer {
      padding: 20px 30px;
      border-top: 1px solid #e9ecef;
    }

    .empty-state {
      text-align: center;
      padding: 60px 20px;
      color: #6c757d;
    }

    .empty-state i {
      font-size: 4rem;
      margin-bottom: 20px;
      opacity: 0.5;
    }

    .empty-state h4 {
      margin-bottom: 10px;
      color: var(--dark-text);
    }

    .filter-section {
      background: white;
      padding: 20px;
      border-radius: 15px;
      box-shadow: 0 5px 20px rgba(0,0,0,0.05);
      margin-bottom: 25px;
    }

    .notification-card {
      background: white;
      border-radius: 15px;
      padding: 20px;
      box-shadow: 0 5px 15px rgba(0,0,0,0.08);
      border-left: 4px solid #3498DB;
      transition: all 0.3s ease;
      margin-bottom: 20px;
    }

    .notification-card.general { border-left-color: #3498DB; }
    .notification-card.promotion { border-left-color: #9B59B6; }
    .notification-card.alert { border-left-color: var(--danger-color); }
    .notification-card.maintenance { border-left-color: var(--warning-color); }

    .notification-card:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 25px rgba(0,0,0,0.12);
    }

    .notification-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 15px;
    }

    .notification-id {
      font-size: 1.1rem;
      font-weight: 700;
      color: var(--primary-color);
    }

    .notification-message {
      color: #495057;
      line-height: 1.5;
      margin-bottom: 15px;
    }

    .notification-footer {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .notification-date {
      font-size: 0.85rem;
      color: #6c757d;
    }

    @media (max-width: 768px) {
      .dashboard-content { padding: 20px 15px; }
      .admin-info {
        flex-direction: column;
        gap: 10px;
        text-align: center;
      }
      .btn-action {
        padding: 6px 12px;
        font-size: 0.8rem;
      }
      .notification-header {
        flex-direction: column;
        gap: 10px;
      }
    }
  </style>
</head>
<body>
<!-- Header -->
<div class="admin-header">
  <div class="container">
    <div class="row align-items-center">
      <div class="col-md-4">
        <div class="admin-info">
          <div class="admin-avatar">
            ${sessionScope.admin.firstName.charAt(0).toUpperCase()}
          </div>
          <div class="admin-details">
            <h5>${sessionScope.admin.firstName} ${sessionScope.admin.lastName}
              <span class="role-badge">${sessionScope.admin.role}</span>
            </h5>
            <p><i class="bi bi-envelope me-1"></i>${sessionScope.admin.email}</p>
          </div>
        </div>
      </div>
      <div class="col-md-4 text-center">
        <a href="${pageContext.request.contextPath}/admin-dashboard" class="brand-title text-decoration-none">
          <i class="bi bi-gear-wide-connected me-2"></i>ParkEase Admin
        </a>
      </div>
      <div class="col-md-4 text-end">
        <a href="${pageContext.request.contextPath}/admin-login" class="btn logout-btn">
          <i class="bi bi-box-arrow-right me-2"></i>Logout
        </a>
      </div>
    </div>
  </div>
</div>

<!-- Navigation Tabs -->
<div class="nav-tabs-custom">
  <div class="container">
    <ul class="nav nav-tabs" id="adminTabs">
      <li class="nav-item">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin-dashboard">
          <i class="bi bi-speedometer2 me-2"></i>Overview
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
          <i class="bi bi-people me-2"></i>Manage Users
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/reservations">
          <i class="bi bi-calendar-plus me-2"></i>Reservations
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/admins">
          <i class="bi bi-shield-check me-2"></i>Admin Management
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/reviews">
          <i class="bi bi-star me-2"></i>Reviews
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/tickets">
          <i class="bi bi-ticket me-2"></i>Support Tickets
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/notifications">
          <i class="bi bi-bell me-2"></i>Notifications
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/payments">
          <i class="bi bi-credit-card me-2"></i>Payments
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link" href="${pageContext.request.contextPath}/admin/parking-slots">
          <i class="bi bi-p-square me-2"></i>Parking Slots
        </a>
      </li>
    </ul>
  </div>
</div>

<!-- Main Content -->
<div class="dashboard-content">
  <div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <div class="d-flex align-items-center gap-3">
        <a href="${pageContext.request.contextPath}/admin-dashboard" class="btn-back">
          <i class="bi bi-arrow-left me-2"></i>Back to Dashboard
        </a>
        <h3 class="mb-0">Notification Management</h3>
      </div>
      <button class="btn btn-admin" data-bs-toggle="modal" data-bs-target="#createNotificationModal">
        <i class="bi bi-plus-circle me-2"></i>Create Notification
      </button>
    </div>

    <!-- Notification Statistics -->
    <div class="row mb-4">
      <div class="col-md-3">
        <div class="admin-card text-center">
          <h4 class="text-success">${activeNotificationsCount}</h4>
          <p class="mb-0">Active</p>
        </div>
      </div>
      <div class="col-md-3">
        <div class="admin-card text-center">
          <h4 class="text-warning">${scheduledNotificationsCount}</h4>
          <p class="mb-0">Scheduled</p>
        </div>
      </div>
      <div class="col-md-3">
        <div class="admin-card text-center">
          <h4 class="text-info">${draftNotificationsCount}</h4>
          <p class="mb-0">Drafts</p>
        </div>
      </div>
      <div class="col-md-3">
        <div class="admin-card text-center">
          <h4 class="text-primary">${totalNotificationsCount}</h4>
          <p class="mb-0">Total</p>
        </div>
      </div>
    </div>

    <!-- Notifications Grid View -->
    <div class="row mb-4">
      <c:forEach var="notification" items="${allNotifications}">
        <div class="col-md-6 col-lg-4">
          <div class="notification-card ${notification.notificationType.toLowerCase()}">
            <div class="notification-header">
              <div class="notification-id">#${notification.notificationId}</div>
              <div>
                <span class="notification-type type-${notification.notificationType.toLowerCase()}">${notification.notificationType}</span>
                <span class="status-badge status-${notification.notificationStatus.toLowerCase()} ms-2">${notification.notificationStatus}</span>
              </div>
            </div>
            <p class="notification-message">
                ${notification.message.length() > 100 ? notification.message.substring(0, 100).concat('...') : notification.message}
            </p>
            <div class="notification-footer">
              <div class="notification-date">
                <fmt:formatDate value="${notification.date}" pattern="MMM dd, yyyy"/>
              </div>
              <div>
                <button class="btn btn-action btn-view" onclick="viewNotification('${notification.notificationId}', '${notification.notificationType}', '${notification.message}', '${notification.notificationStatus}', '${notification.date}')">
                  <i class="bi bi-eye"></i>
                </button>
                <a href="${pageContext.request.contextPath}/admin/delete-notification?notificationId=${notification.notificationId}" class="btn btn-action btn-delete"
                   onclick="return confirm('Are you sure you want to delete this notification?')">
                  <i class="bi bi-trash"></i>
                </a>
              </div>
            </div>
          </div>
        </div>
      </c:forEach>
    </div>

    <!-- Table View -->
    <div class="admin-table">
      <div class="table-responsive">
        <table class="table">
          <thead>
          <tr>
            <th>Notification ID</th>
            <th>Type</th>
            <th>Message</th>
            <th>Status</th>
            <th>Date Created</th>
            <th>Actions</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach var="notification" items="${allNotifications}">
            <tr>
              <td><strong>#${notification.notificationId}</strong></td>
              <td><span class="notification-type type-${notification.notificationType.toLowerCase()}">${notification.notificationType}</span></td>
              <td>${notification.message.length() > 60 ? notification.message.substring(0, 60).concat('...') : notification.message}</td>
              <td><span class="status-badge status-${notification.notificationStatus.toLowerCase()}">${notification.notificationStatus}</span></td>
              <td><fmt:formatDate value="${notification.date}" pattern="yyyy-MM-dd"/></td>
              <td>
                <button class="btn btn-action btn-view" onclick="viewNotification('${notification.notificationId}', '${notification.notificationType}', '${notification.message}', '${notification.notificationStatus}', '${notification.date}')">
                  <i class="bi bi-eye"></i>
                </button>
                <a href="${pageContext.request.contextPath}/admin/delete-notification?notificationId=${notification.notificationId}" class="btn btn-action btn-delete"
                   onclick="return confirm('Are you sure you want to delete this notification?')">
                  <i class="bi bi-trash"></i>
                </a>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div>
    </div>

    <c:if test="${empty allNotifications}">
      <div class="empty-state">
        <i class="bi bi-bell"></i>
        <h4>No Notifications</h4>
        <p>No notifications have been created yet.</p>
      </div>
    </c:if>
  </div>
</div>

<!-- Create Notification Modal -->
<div class="modal fade" id="createNotificationModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Create New Notification</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <form action="${pageContext.request.contextPath}/admin/create-notification" method="post">
        <div class="modal-body">
          <div class="row">
            <div class="col-md-6">
              <label class="form-label">Notification Type</label>
              <select class="form-select" name="notificationType" required>
                <option value="">Select Type...</option>
                <option value="GENERAL">General</option>
                <option value="PROMOTION">Promotion</option>
                <option value="ALERT">Alert</option>
                <option value="MAINTENANCE">Maintenance</option>
              </select>
            </div>
            <div class="col-md-6">
              <label class="form-label">Target Audience</label>
              <select class="form-select" name="targetAudience" onchange="toggleUserSelect(this.value)">
                <option value="ALL">All Users</option>
                <option value="SPECIFIC">Specific User</option>
              </select>
            </div>
          </div>
          <div class="row" id="specificUserRow" style="display: none;">
            <div class="col-md-12">
              <label class="form-label">Select User</label>
              <select class="form-select" name="specificUserId">
                <option value="">Choose a user...</option>
                <c:forEach var="user" items="${allUsers}">
                  <option value="${user.userID}">${user.firstName} ${user.lastName} (${user.email})</option>
                </c:forEach>
              </select>
            </div>
          </div>
          <div class="mb-3">
            <label class="form-label">Notification Message</label>
            <textarea class="form-control" name="message" rows="4" placeholder="Enter notification message..." required></textarea>
          </div>
          <div class="mb-3">
            <label class="form-label">Status</label>
            <select class="form-select" name="notificationStatus" required>
              <option value="ACTIVE">Active</option>
              <option value="DRAFT">Draft</option>
              <option value="SCHEDULED">Scheduled</option>
            </select>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-admin">Create Notification</button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- View Notification Modal -->
<div class="modal fade" id="viewNotificationModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Notification Details</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="row mb-3">
          <div class="col-md-6">
            <strong>Notification ID:</strong> <span id="notificationId"></span>
          </div>
          <div class="col-md-6">
            <strong>Type:</strong> <span id="notificationType"></span>
          </div>
        </div>
        <div class="row mb-3">
          <div class="col-md-6">
            <strong>Status:</strong> <span id="notificationStatus"></span>
          </div>
          <div class="col-md-6">
            <strong>Date Created:</strong> <span id="notificationDate"></span>
          </div>
        </div>
        <div class="mb-3">
          <strong>Message:</strong>
          <div class="card mt-2">
            <div class="card-body">
              <p id="notificationMessage" class="card-text"></p>
            </div>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function viewNotification(notificationId, type, message, status, date) {
    document.getElementById('notificationId').textContent = '#' + notificationId;
    document.getElementById('notificationType').innerHTML = '<span class="notification-type type-' + type.toLowerCase() + '">' + type + '</span>';
    document.getElementById('notificationMessage').textContent = message;
    document.getElementById('notificationStatus').innerHTML = '<span class="status-badge status-' + status.toLowerCase() + '">' + status + '</span>';
    document.getElementById('notificationDate').textContent = new Date(date).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
    new bootstrap.Modal(document.getElementById('viewNotificationModal')).show();
  }

  function toggleUserSelect(value) {
    const specificUserRow = document.getElementById('specificUserRow');
    if (value === 'SPECIFIC') {
      specificUserRow.style.display = 'block';
    } else {
      specificUserRow.style.display = 'none';
    }
  }
</script>
</body>
</html>