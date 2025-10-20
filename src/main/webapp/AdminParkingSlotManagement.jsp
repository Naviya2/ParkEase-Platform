<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Parking Slots - ParkEase Admin</title>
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

    .status-available { background: rgba(39, 174, 96, 0.1); color: var(--success-color); }
    .status-occupied { background: rgba(231, 76, 60, 0.1); color: var(--danger-color); }
    .status-maintenance { background: rgba(243, 156, 18, 0.1); color: var(--warning-color); }
    .status-reserved { background: rgba(52, 152, 219, 0.1); color: #3498DB; }

    .slot-type-badge {
      padding: 6px 12px;
      border-radius: 15px;
      font-size: 0.8rem;
      font-weight: 600;
      text-transform: uppercase;
    }

    .type-standard { background: rgba(52, 152, 219, 0.1); color: #3498DB; }
    .type-premium { background: rgba(155, 89, 182, 0.1); color: #9B59B6; }
    .type-disabled { background: rgba(243, 156, 18, 0.1); color: var(--warning-color); }
    .type-ev { background: rgba(39, 174, 96, 0.1); color: var(--success-color); }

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

    .slot-card {
      background: white;
      border-radius: 15px;
      padding: 20px;
      box-shadow: 0 5px 15px rgba(0,0,0,0.08);
      border: 2px solid #e9ecef;
      transition: all 0.3s ease;
      margin-bottom: 20px;
    }

    .slot-card:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 25px rgba(0,0,0,0.12);
    }

    .slot-card.available { border-left: 4px solid var(--success-color); }
    .slot-card.occupied { border-left: 4px solid var(--danger-color); }
    .slot-card.maintenance { border-left: 4px solid var(--warning-color); }
    .slot-card.reserved { border-left: 4px solid #3498DB; }

    .slot-header {
      display: flex;
      justify-content: between;
      align-items: center;
      margin-bottom: 15px;
    }

    .slot-id {
      font-size: 1.2rem;
      font-weight: 700;
      color: var(--primary-color);
    }

    .slot-rate {
      font-size: 1.1rem;
      font-weight: 600;
      color: var(--success-color);
    }

    .slot-details {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 10px;
      margin-bottom: 15px;
    }

    .slot-detail {
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 0.9rem;
    }

    .slot-actions {
      display: flex;
      gap: 10px;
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
      .slot-details {
        grid-template-columns: 1fr;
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
          <a class="nav-link" href="${pageContext.request.contextPath}/admin/tickets">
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
        <h3 class="mb-0">Parking Slots Management</h3>
      </div>
      <button class="btn btn-admin" data-bs-toggle="modal" data-bs-target="#addSlotModal">
        <i class="bi bi-plus-circle me-2"></i>Add New Slot
      </button>
    </div>

    <!-- Search and Filter -->
    <div class="filter-section">
      <form action="${pageContext.request.contextPath}/admin/parking-slots" method="get">
        <div class="row">
          <div class="col-md-4">
            <div class="position-relative">
              <input type="text" class="form-control search-input" name="search"
                     placeholder="Search by slot ID or location..." value="${param.search}">
              <i class="bi bi-search search-icon"></i>
            </div>
          </div>
          <div class="col-md-3">
            <select class="form-select" name="status" onchange="this.form.submit()">
              <option value="">All Status</option>
              <option value="AVAILABLE" ${param.status == 'AVAILABLE' ? 'selected' : ''}>Available</option>
              <option value="OCCUPIED" ${param.status == 'OCCUPIED' ? 'selected' : ''}>Occupied</option>
              <option value="MAINTENANCE" ${param.status == 'MAINTENANCE' ? 'selected' : ''}>Maintenance</option>
              <option value="RESERVED" ${param.status == 'RESERVED' ? 'selected' : ''}>Reserved</option>
            </select>
          </div>
          <div class="col-md-3">
            <select class="form-select" name="type" onchange="this.form.submit()">
              <option value="">All Types</option>
              <option value="STANDARD" ${param.type == 'STANDARD' ? 'selected' : ''}>Standard</option>
              <option value="PREMIUM" ${param.type == 'PREMIUM' ? 'selected' : ''}>Premium</option>
              <option value="DISABLED" ${param.type == 'DISABLED' ? 'selected' : ''}>Disabled</option>
              <option value="EV" ${param.type == 'EV' ? 'selected' : ''}>EV Charging</option>
            </select>
          </div>
          <div class="col-md-2">
            <button type="submit" class="btn btn-admin w-100">
              <i class="bi bi-funnel me-2"></i>Filter
            </button>
          </div>
        </div>
      </form>
    </div>

    <!-- Statistics Cards -->
    <div class="row mb-4">
      <div class="col-md-3">
        <div class="admin-card text-center">
          <h4 class="text-success">${availableSlotsCount}</h4>
          <p class="mb-0">Available Slots</p>
        </div>
      </div>
      <div class="col-md-3">
        <div class="admin-card text-center">
          <h4 class="text-danger">${occupiedSlotsCount}</h4>
          <p class="mb-0">Occupied Slots</p>
        </div>
      </div>
      <div class="col-md-3">
        <div class="admin-card text-center">
          <h4 class="text-primary">${totalSlotsCount}</h4>
          <p class="mb-0">Total Slots</p>
        </div>
      </div>
    </div>

    <!-- Parking Slots Grid View -->
    <div class="row">
      <c:forEach var="slot" items="${parkingSlots}">
        <div class="col-md-6 col-lg-4">
          <div class="slot-card ${slot.slotStatus.toLowerCase()}">
            <div class="slot-header">
              <div class="slot-id">Slot ${slot.slotID}</div>
              <div class="slot-rate">$${slot.rate}/hr</div>
            </div>
            <div class="slot-details">
              <div class="slot-detail">
                <i class="bi bi-tag"></i>
                <span class="slot-type-badge type-${slot.slotType.toLowerCase()}">${slot.slotType}</span>
              </div>
              <div class="slot-detail">
                <i class="bi bi-circle-fill"></i>
                <span class="status-badge status-${slot.slotStatus.toLowerCase()}">${slot.slotStatus}</span>
              </div>
              <div class="slot-detail">
                <i class="bi bi-geo-alt"></i>
                <span>${slot.slotLocation}</span>
              </div>
            </div>
            <div class="slot-actions">
              <button class="btn btn-action btn-edit" onclick="editSlot('${slot.slotID}', '${slot.slotType}', '${slot.slotStatus}', '${slot.slotLocation}', '${slot.rate}')">
                <i class="bi bi-pencil"></i> Edit
              </button>
              <a href="${pageContext.request.contextPath}/admin/delete-slot?slotId=${slot.slotID}" class="btn btn-action btn-delete"
                 onclick="return confirm('Are you sure you want to delete this parking slot?')">
                <i class="bi bi-trash"></i> Delete
              </a>
            </div>
          </div>
        </div>
      </c:forEach>
    </div>

    <!-- Table View (Alternative) -->
    <div class="admin-table mt-4">
      <div class="table-responsive">
        <table class="table">
          <thead>
          <tr>
            <th>Slot ID</th>
            <th>Type</th>
            <th>Status</th>
            <th>Location</th>
            <th>Rate ($/hr)</th>
            <th>Actions</th>
          </tr>
          </thead>
          <tbody>
          <c:forEach var="slot" items="${parkingSlots}">
            <tr>
              <td><strong>${slot.slotID}</strong></td>
              <td><span class="slot-type-badge type-${slot.slotType.toLowerCase()}">${slot.slotType}</span></td>
              <td><span class="status-badge status-${slot.slotStatus.toLowerCase()}">${slot.slotStatus}</span></td>
              <td>${slot.slotLocation}</td>
              <td><strong>$${slot.rate}</strong></td>
              <td>
                <button class="btn btn-action btn-edit" onclick="editSlot('${slot.slotID}', '${slot.slotType}', '${slot.slotStatus}', '${slot.slotLocation}', '${slot.rate}')">
                  <i class="bi bi-pencil"></i>
                </button>
                <a href="${pageContext.request.contextPath}/admin/delete-slot?slotId=${slot.slotID}" class="btn btn-action btn-delete"
                   onclick="return confirm('Are you sure you want to delete this parking slot?')">
                  <i class="bi bi-trash"></i>
                </a>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div>
    </div>

    <c:if test="${empty parkingSlots}">
      <div class="empty-state">
        <i class="bi bi-p-square"></i>
        <h4>No Parking Slots Found</h4>
        <p>No parking slots match your current search criteria.</p>
      </div>
    </c:if>
  </div>
</div>

<!-- Add Slot Modal -->
<div class="modal fade" id="addSlotModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Add New Parking Slot</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <form action="${pageContext.request.contextPath}/admin/add-slot" method="post">
        <div class="modal-body">
          <div class="row">
            <div class="col-md-6">
              <label class="form-label">Slot ID</label>
              <input type="text" class="form-control" name="slotID" placeholder="e.g., A-101, B-205" required>
            </div>
            <div class="col-md-6">
              <label class="form-label">Slot Type</label>
              <select class="form-select" name="slotType" required>
                <option value="">Select Slot Type</option>
                <option value="STANDARD">Standard</option>
                <option value="PREMIUM">Premium</option>
                <option value="DISABLED">Disabled Access</option>
                <option value="EV">EV Charging</option>
              </select>
            </div>
          </div>
          <div class="row">
            <div class="col-md-6">
              <label class="form-label">Status</label>
              <select class="form-select" name="slotStatus" required>
                <option value="">Select Status</option>
                <option value="AVAILABLE">Available</option>
                <option value="OCCUPIED">Occupied</option>
                <option value="MAINTENANCE">Under Maintenance</option>
                <option value="RESERVED">Reserved</option>
              </select>
            </div>
            <div class="col-md-6">
              <label class="form-label">Hourly Rate ($)</label>
              <input type="number" class="form-control" name="rate" step="0.01" min="0" placeholder="0.00" required>
            </div>
          </div>
          <div class="row">
            <div class="col-md-12">
              <label class="form-label">Location</label>
              <input type="text" class="form-control" name="slotLocation" placeholder="e.g., Ground Floor, Near Entrance, Level 2" required>
            </div>
          </div>
          <div class="alert alert-info mt-3">
            <i class="bi bi-info-circle me-2"></i>
            <strong>Note:</strong> Slot ID should be unique. Standard format: [Zone]-[Number] (e.g., A-101, B-205)
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-admin">Add Parking Slot</button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- Edit Slot Modal -->
<div class="modal fade" id="editSlotModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Edit Parking Slot</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <form action="${pageContext.request.contextPath}/admin/edit-slot" method="post">
        <div class="modal-body">
          <input type="hidden" name="slotID" id="editSlotID">
          <div class="row">
            <div class="col-md-6">
              <label class="form-label">Slot ID</label>
              <input type="text" class="form-control" id="editSlotIDDisplay" readonly>
              <div class="form-text">Slot ID cannot be changed</div>
            </div>
            <div class="col-md-6">
              <label class="form-label">Slot Type</label>
              <select class="form-select" name="slotType" id="editSlotType" required>
                <option value="STANDARD">Standard</option>
                <option value="PREMIUM">Premium</option>
                <option value="DISABLED">Disabled Access</option>
                <option value="EV">EV Charging</option>
              </select>
            </div>
          </div>
          <div class="row">
            <div class="col-md-6">
              <label class="form-label">Status</label>
              <select class="form-select" name="slotStatus" id="editSlotStatus" required>
                <option value="AVAILABLE">Available</option>
                <option value="OCCUPIED">Occupied</option>
                <option value="MAINTENANCE">Under Maintenance</option>
                <option value="RESERVED">Reserved</option>
              </select>
            </div>
            <div class="col-md-6">
              <label class="form-label">Hourly Rate ($)</label>
              <input type="number" class="form-control" name="rate" id="editSlotRate" step="0.01" min="0" required>
            </div>
          </div>
          <div class="row">
            <div class="col-md-12">
              <label class="form-label">Location</label>
              <input type="text" class="form-control" name="slotLocation" id="editSlotLocation" required>
            </div>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="submit" class="btn btn-admin">Update Parking Slot</button>
        </div>
      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function editSlot(slotID, slotType, slotStatus, slotLocation, rate) {
    document.getElementById('editSlotID').value = slotID;
    document.getElementById('editSlotIDDisplay').value = slotID;
    document.getElementById('editSlotType').value = slotType;
    document.getElementById('editSlotStatus').value = slotStatus;
    document.getElementById('editSlotLocation').value = slotLocation;
    document.getElementById('editSlotRate').value = rate;
    new bootstrap.Modal(document.getElementById('editSlotModal')).show();
  }
</script>
</body>
</html>