<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Reservations - ParkEase Admin</title>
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
    .admin-details p { margin: 0; opacity: 0.9; font-size: 0.6rem; margin-top: 4px;}

    .role-badge {
      background: rgba(255,255,255,0.2);
      padding: 4px 12px;
      border-radius: 15px;
      font-size: 0.8rem;
      font-weight: 600;
      margin-left: 0;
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
    .status-completed { background: rgba(52, 152, 219, 0.1); color: #3498DB; }
    .status-cancelled { background: rgba(231, 76, 60, 0.1); color: var(--danger-color); }
    .status-pending { background: rgba(243, 156, 18, 0.1); color: var(--warning-color); }

    .btn-action {
      padding: 8px 16px;
      border-radius: 8px;
      font-size: 0.85rem;
      font-weight: 500;
      border: none;
      margin: 0 3px;
      transition: all 0.3s ease;
    }

    .btn-edit {
      background: var(--info-color);
      color: white;
    }

    .btn-edit:hover {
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

    .search-input {
      border-radius: 25px;
      padding-left: 45px;
      background: #f8f9fa;
      border: 2px solid transparent;
    }

    .search-input:focus {
      background: white;
      border-color: var(--admin-gold);
    }

    .search-icon {
      position: absolute;
      left: 15px;
      top: 50%;
      transform: translateY(-50%);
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
            ${firstName.toUpperCase().charAt(0)}
          </div>
          <div class="admin-details">
            <h5>${firstName} ${lastName}</h5>
            <span class="role-badge">${role}</span>
            <p><i class="bi bi-person-gear me-1"></i>ID : ${adminId}</p>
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
        <a class="nav-link active" href="${pageContext.request.contextPath}/admin-dashboard">
          <i class="bi bi-speedometer2 me-2"></i>Overview
        </a>
      </li>
      <c:if test="${role == 'System Administrator' || role == 'Parking Area Supervisor'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
            <i class="bi bi-people me-2"></i>Manage Users
          </a>
        </li>
      </c:if>
      <c:if test="${role == 'System Administrator' || role == 'Parking Area Supervisor'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/reservations">
            <i class="bi bi-calendar-plus me-2"></i>Reservations
          </a>
        </li>
      </c:if>
      <c:if test="${role == 'System Administrator'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/admins">
            <i class="bi bi-shield-check me-2"></i>Admin Management
          </a>
        </li>
      </c:if>
      <c:if test="${role == 'System Administrator' || role == 'Parking Area Supervisor'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/reviews">
            <i class="bi bi-star me-2"></i>Reviews
          </a>
        </li>
      </c:if>
      <c:if test="${role == 'System Administrator' || role == 'Customer Support Executive'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/support">
            <i class="bi bi-ticket me-2"></i>Support Tickets
          </a>
        </li>
      </c:if>
      <c:if test="${role == 'System Administrator'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/notifications">
            <i class="bi bi-bell me-2"></i>Notifications
          </a>
        </li>
      </c:if>
      <c:if test="${role == 'System Administrator' || role == 'Finance Officer'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/payments">
            <i class="bi bi-credit-card me-2"></i>Payments
          </a>
        </li>
      </c:if>
      <c:if test="${role == 'System Administrator' || role == 'Parking Area Supervisor'}">
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/parking-slots">
            <i class="bi bi-p-square me-2"></i>Parking Slots
          </a>
        </li>
      </c:if>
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
        <h3 class="mb-0">Reservation Management</h3>
      </div>
      <button class="btn btn-admin" data-bs-toggle="modal" data-bs-target="#createReservationModal">
        <i class="bi bi-plus-circle me-2"></i>Create Reservation
      </button>
    </div>

    <!-- Filter Section -->
    <div class="filter-section">
      <form action="${pageContext.request.contextPath}/admin/reservations" method="get">
        <div class="row">
          <div class="col-md-4">
            <label class="form-label">Search by Reservation ID</label>
            <div class="position-relative">
              <input type="text" class="form-control search-input" name="search"
                     placeholder="Enter Reservation ID Without #..." value="${param.search}">
              <i class="bi bi-search search-icon"></i>
            </div>
          </div>
          <div class="col-md-3">
            <label class="form-label">Status</label>
            <select class="form-select" name="filter">
              <option value="">All Status</option>
              <option value="Active" ${param.status == 'Active' ? 'selected' : ''}>Active</option>
              <option value="Completed" ${param.status == 'Completed' ? 'selected' : ''}>Completed</option>
              <option value="Cancelled" ${param.status == 'Cancelled' ? 'selected' : ''}>Cancelled</option>
              <option value="On Payment Verification" ${param.status == 'On Payment Verification' ? 'selected' : ''}>On Payment Verification</option>
            </select>
          </div>
          <div class="col-md-2">
            <label class="form-label">&nbsp;</label>
            <button type="submit" class="btn btn-admin w-100">
              <i class="bi bi-funnel me-2"></i>Filter
            </button>
          </div>
        </div>
      </form>
    </div>

    <div class="admin-table">
      <div class="table-responsive">
        <table class="table">
          <thead>
          <tr>
            <th>Reservation ID</th>
            <th>User</th>
            <th>Slot</th>
            <th>Date</th>
            <th>Time</th>
            <th>Vehicle Type</th>
            <th>Vehicle Number</th>
            <th>Cost</th>
            <th>Status</th>
            <th>Actions</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach var="reservation" items="${allReservations}">
            <tr>
              <td><strong>#${reservation.reservationId}</strong></td>
              <td>${reservation.userId}</td>
              <td>Slot ${reservation.slotId}</td>
              <td>${reservation.date}</td>
              <td>${reservation.startTime} - ${reservation.endTime}</td>
              <td>${reservation.vehicleType}</td>
              <td>${reservation.vehicleNumber}</td>
              <td><strong>Rs. ${reservation.cost}</strong></td>
              <td><span class="status-badge status-${reservation.status.toLowerCase()}">${reservation.status}</span></td>
              <td>
                <button class="btn btn-action btn-edit" onclick="editReservation('${reservation.reservationId}')">
                  <i class="bi bi-pencil"></i>
                </button>
                <form action="${pageContext.request.contextPath}/admin/reservations" method="post"
                      onsubmit="return confirm('Are you sure you want to delete this user?')">
                  <input type="hidden" name="action" value="delete">
                  <input type="hidden" name="reservationId" value="${reservation.reservationId}">
                  <input type="hidden" name="slotID" value="${reservation.slotId}">
                  <button type="submit" class="btn btn-action btn-delete">
                    <i class="bi bi-trash"></i>
                  </button>
                </form>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div>
    </div>

    <c:if test="${empty allReservations}">
      <div class="empty-state">
        <i class="bi bi-calendar-x"></i>
        <h4>No Reservations Found</h4>
        <p>No reservations match your current search criteria.</p>
      </div>
    </c:if>
  </div>
</div>

<!-- Create Reservation Modal -->
<div class="modal fade" id="createReservationModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Create New Reservation</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <form action="${pageContext.request.contextPath}/admin/reservations" method="post">
        <div class="modal-body">
          <div class="row">
            <div class="col-md-6">
              <label class="form-label">Select User</label>
              <select class="form-select" name="userId" required>
                <option value="">Choose a user...</option>
                <c:forEach var="user" items="${allUsers}">
                  <option value="${user.userId}">${user.firstName} ${user.lastName} (${user.email})</option>
                </c:forEach>
              </select>
            </div>
            <div class="col-md-6">
              <label class="form-label">Select Parking Slot</label>
              <select class="form-select" name="slotId" required>
                <option value="">Choose a slot...</option>
                <c:forEach var="slot" items="${availableSlots}" varStatus="loop">
                  <option value="${slot.slotId}">
                    Slot ${slot.slotId} - ${slot.location}
                  </option>
                </c:forEach>
              </select>
            </div>
            <c:forEach var="slot" items="${availableSlots}" varStatus="loop">
              <input type="hidden" id="slotLocation_${loop.index}" name="slotLocation" value="${slot.location}">
              <input type="hidden" id="vehicleType_${loop.index}" name="vehicleType" value="${slot.vehicleType}">
              <input type="hidden" id="rate_${loop.index}" name="slotRate" value="${slot.rate}">
            </c:forEach>
          </div>
          <div class="row">
            <div class="col-md-3">
              <label class="form-label">Start Time</label>
              <input type="time" class="form-control" name="startTime" required>
            </div>
            <div class="col-md-3">
              <label class="form-label">End Time</label>
              <input type="time" class="form-control" name="endTime" required>
            </div>
            <div class="mb-3">
              <label for="vehicleNumber" class="form-label">Vehicle Number</label>
              <input type="text" class="form-control" id="vehicleNumber" name="vehicleNumber" placeholder="Enter your vehicle number" required>
            </div>
          </div>
          <div class="row">
            <div class="col-md-6">
              <label class="form-label">Status</label>
              <select class="form-select" name="reservationStatus" required>
                <option value="Active">Active</option>
                <option value="On Payment Verification">Pending</option>
              </select>
            </div>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <input type="hidden" name="action" value="create">
          <input type="hidden" name="reservationId" value="${reservation.reservationId}">
          <button type="submit" class="btn btn-admin">Create Reservation</button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- Edit Reservation Status Modal -->
<div class="modal fade" id="editReservationStatusModal" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Update Reservation Status</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <form action="${pageContext.request.contextPath}/admin/reservations" method="post">
        <div class="modal-body">
          <div class="mb-3">
            <label class="form-label">Reservation ID</label>
            <input type="text" class="form-control" id="editStatusReservationId" readonly>
          </div>
          <div class="mb-3">
            <label class="form-label">Current Status</label>
            <input type="text" class="form-control" id="editCurrentStatus" readonly>
          </div>
          <div class="mb-3">
            <label class="form-label">New Status</label>
            <select class="form-select" id="editNewStatus" name="newReservationStatus" required>
              <option value="Active">Active</option>
              <option value="Completed">Completed</option>
              <option value="Cancelled">Cancelled</option>
              <option value="On Payment Verification">On Payment Verification</option>
            </select>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <input type="hidden" name="action" value="edit">
          <input type="hidden" name="reservationId" id="editStatusReservationIdHidden" value="${reservation.reservationId}">
          <button type="submit" class="btn btn-admin">Update Status</button>
        </div>
      </form>
    </div>
  </div>
</div>

<div class="modal fade" id="resultModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body text-center p-4">
        <div id="resultIcon" style="font-size: 3rem;"></div>
        <h4 id="resultMessage" class="my-3">${modalMessage}</h4>
      </div>
      <div class="modal-footer justify-content-center">
        <button type="button" class="btn btn-primary" data-bs-dismiss="modal">OK</button>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function editReservation(reservationId) {
    // Find the table row that contains this reservation
    const rows = document.querySelectorAll('tbody tr');
    let currentStatus = '';

    // Find the row with the matching reservation ID and get its status
    rows.forEach(row => {
      const reservationIdCell = row.querySelector('td strong');
      if (reservationIdCell && reservationIdCell.textContent === '#' + reservationId) {
        const statusBadge = row.querySelector('.status-badge');
        currentStatus = statusBadge.textContent;
      }
    });

    // Populate the modal fields
    document.getElementById('editStatusReservationId').value = '#' + reservationId;
    document.getElementById('editCurrentStatus').value = currentStatus;
    document.getElementById('editStatusReservationIdHidden').value = reservationId;

    // Set the current status as selected in the dropdown
    document.getElementById('editNewStatus').value = currentStatus;

    // Show the modal
    const modal = new bootstrap.Modal(document.getElementById('editReservationStatusModal'));
    modal.show();
  }
</script>
<c:if test="${not empty modalMessage}">
<script>
  document.addEventListener("DOMContentLoaded", function () {
    var resultModal = new bootstrap.Modal(document.getElementById('resultModal'));
    resultModal.show();
  });
</script>
</c:if>
</body>
</html>