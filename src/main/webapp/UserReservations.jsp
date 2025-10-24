<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>My Bookings - Parking Management System</title>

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
      max-width: 1400px;
      margin: 0 auto;
      padding: 0 20px 40px;
    }

    /* Table Styles */
    .bookings-table {
      background: white;
      border-radius: 15px;
      box-shadow: 0 5px 20px rgba(0,0,0,0.05);
      overflow: hidden;
    }

    .table-responsive {
      padding: 20px;
    }

    .table {
      margin-bottom: 0;
    }

    .table thead th {
      background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
      color: white;
      font-weight: 600;
      border-bottom: none;
      padding: 15px;
      white-space: nowrap;
      text-transform: uppercase;
      font-size: 0.85rem;
      letter-spacing: 0.5px;
    }

    .table tbody td {
      padding: 15px;
      vertical-align: middle;
      border-bottom: 1px solid #f1f3f5;
    }

    .table tbody tr:last-child td {
      border-bottom: none;
    }

    .table tbody tr:hover {
      background-color: #f8f9fa;
    }

    /* Status Badges */
    .booking-status {
      display: inline-block;
      padding: 6px 12px;
      border-radius: 20px;
      font-size: 0.85rem;
      font-weight: 600;
      text-transform: capitalize;
    }

    .status-reserved {
      background-color: #dbeafe;
      color: #1e40af;
    }

    .status-completed {
      background-color: #dcfce7;
      color: #15803d;
    }

    .status-cancelled {
      background-color: #fee2e2;
      color: #991b1b;
    }

    .status-on.payment.verification {
      background-color: #fef3c7;
      color: #92400e;
    }

    /* Action Buttons */
    .btn-action {
      padding: 8px 16px;
      font-size: 0.875rem;
      border-radius: 8px;
      font-weight: 500;
      transition: all 0.3s ease;
      margin-right: 8px;
      margin-bottom: 5px;
      border: none;
    }

    .btn-edit {
      background-color: var(--secondary-color);
      color: white;
    }

    .btn-edit:hover:not(:disabled) {
      background-color: #2980b9;
      color: white;
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
    }

    .btn-delete {
      background-color: var(--danger-color);
      color: white;
    }

    .btn-delete:hover:not(:disabled) {
      background-color: #c0392b;
      color: white;
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(231, 76, 60, 0.3);
    }

    .btn-action:disabled {
      background-color: #e9ecef;
      color: #adb5bd;
      cursor: not-allowed;
      opacity: 0.6;
    }

    /* Modal Styles */
    .modal-content {
      border-radius: 15px;
      border: none;
      box-shadow: 0 20px 60px rgba(0,0,0,0.3);
    }

    .modal-header {
      background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
      color: white;
      border-radius: 15px 15px 0 0;
      border-bottom: none;
      padding: 20px 30px;
    }

    .modal-title {
      font-weight: 700;
      font-size: 1.3rem;
    }

    .btn-close {
      filter: invert(1);
    }

    .modal-body {
      padding: 30px;
    }

    .form-label {
      font-weight: 600;
      color: var(--dark-text);
      margin-bottom: 8px;
    }

    .form-control:focus, .form-select:focus {
      border-color: var(--secondary-color);
      box-shadow: 0 0 0 0.25rem rgba(52, 152, 219, 0.15);
    }

    .btn-primary {
      background: linear-gradient(135deg, var(--secondary-color), #2980b9);
      border: none;
      padding: 10px 25px;
      font-weight: 600;
    }

    .btn-primary:hover {
      background: linear-gradient(135deg, #2980b9, var(--secondary-color));
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
    }

    .btn-secondary {
      background-color: #6c757d;
      border: none;
      padding: 10px 25px;
      font-weight: 600;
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

    .empty-state .btn {
      margin-top: 10px;
    }

    /* Responsive */
    @media (max-width: 768px) {
      .page-title {
        font-size: 1.5rem;
      }

      .table-responsive {
        overflow-x: auto;
      }

      .btn-action {
        display: block;
        width: 100%;
        margin-right: 0;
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
          <i class="bi bi-calendar-check me-2"></i>My Bookings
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

  <!-- Bookings Table -->
  <div class="bookings-table">
    <div class="table-responsive">
      <table class="table">
        <thead>
        <tr>
          <th>Booking ID</th>
          <th>Slot</th>
          <th>Vehicle Type</th>
          <th>Vehicle Number</th>
          <th>Start Time</th>
          <th>End Time</th>
          <th>Date</th>
          <th>Status</th>
          <th>Amount</th>
          <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="booking" items="${userBookings}">
          <tr>
            <td><strong>#${booking.reservationId}</strong></td>
            <td>${booking.slotId}</td>
            <td>${booking.vehicleType}</td>
            <td>${booking.vehicleNumber}</td>
            <td>${booking.startTime}</td>
            <td>${booking.endTime}</td>
            <td>${booking.date}</td>
            <td>
            <span class="booking-status status-${booking.status.toLowerCase().replace(' ', '.')}">
                ${booking.status}
            </span>
            </td>
            <td><strong>Rs. ${booking.cost}</strong></td>
            <td>
              <c:if test="${booking.status == 'Active' || booking.status == 'On Payment Verification'}">
                <button type="button" class="btn btn-action btn-edit"
                        data-bs-toggle="modal"
                        data-bs-target="#editModal${booking.reservationId}">
                  <i class="bi bi-pencil"></i> Edit
                </button>
                <form action="${pageContext.request.contextPath}/user-reservations" method="post" style="display: inline;">
                  <input type="hidden" name="deleteReservationID" value="${booking.reservationId}">
                  <input type="hidden" name="slotID" value="${booking.slotId}">
                  <button type="submit" name="reservationActionType" value="delete" class="btn btn-action btn-delete"
                          onclick="return confirm('Are you sure you want to delete this booking?')">
                    <i class="bi bi-trash"></i> Delete
                  </button>
                </form>
              </c:if>
              <c:if test="${booking.status == 'Completed' || booking.status == 'Cancelled'}">
                <button class="btn btn-action btn-edit" disabled>
                  <i class="bi bi-pencil"></i> Edit
                </button>
                <button class="btn btn-action btn-delete">
                  <i class="bi bi-trash"></i> Delete
                </button>
              </c:if>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
    </div>
  </div>

  <!-- Empty State -->
  <c:if test="${empty userBookings}">
    <div class="empty-state">
      <i class="bi bi-calendar-x"></i>
      <h4>No Bookings Found</h4>
      <p>You haven't made any reservations yet. Book a parking slot to get started!</p>
      <a href="${pageContext.request.contextPath}/user-dashboard" class="btn btn-primary">
        <i class="bi bi-plus-circle me-2"></i>Make a Booking
      </a>
    </div>
  </c:if>
</div>

<!-- Edit Booking Modals -->
<c:forEach var="booking" items="${userBookings}">
  <div class="modal fade" id="editModal${booking.reservationId}" tabindex="-1" aria-labelledby="editModalLabel${booking.reservationId}" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="editModalLabel${booking.reservationId}">
            <i class="bi bi-pencil-square me-2"></i>Edit Reservation #${booking.reservationId}
          </h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form action="${pageContext.request.contextPath}/user-reservations" method="post">
          <div class="modal-body">
            <input type="hidden" name="editReservationId" value="${booking.reservationId}">

            <div class="mb-3">
              <label for="editSlotId${booking.reservationId}" class="form-label">
                <i class="bi bi-p-square me-2"></i>Parking Slot
              </label>
              <select class="form-select" id="editSlotId${booking.reservationId}" name="slotId" required>
                <option value="">Select a parking slot</option>
                <option value="${booking.slotId}">Current Slot</option>
                <c:forEach var="slot" items="${availableSlots}">
                  <option value="${slot.slotId}" ${slot.slotId == booking.slotId ? 'selected' : ''}>
                    Slot ${slot.slotId} - ${slot.vehicleType} (${slot.location}) - Rs.${slot.rate}/hr
                  </option>
                </c:forEach>
              </select>
              <c:forEach var="slot" items="${availableSlots}" varStatus="loop">
                <input type="hidden" id="slotLocation_${loop.index}" name="slotLocation" value="${slot.location}">
                <input type="hidden" id="vehicleType_${loop.index}" name="vehicleType" value="${slot.vehicleType}">
                <input type="hidden" id="rate_${loop.index}" name="slotRate" value="${slot.rate}">
              </c:forEach>
              <small class="text-muted">Current: Slot ${booking.slotId}</small>
            </div>

            <div class="row">
              <div class="col-md-6">
                <div class="mb-3">
                  <label for="editStartTime${booking.reservationId}" class="form-label">
                    <i class="bi bi-clock me-2"></i>Start Time
                  </label>
                  <input type="time" class="form-control" id="editStartTime${booking.reservationId}"
                         name="startTime" value="${booking.startTime}" required>
                </div>
              </div>
              <div class="col-md-6">
                <div class="mb-3">
                  <label for="editEndTime${booking.reservationId}" class="form-label">
                    <i class="bi bi-clock-history me-2"></i>End Time
                  </label>
                  <input type="time" class="form-control" id="editEndTime${booking.reservationId}"
                         name="endTime" value="${booking.endTime}" required>
                </div>
              </div>
            </div>

            <div class="alert alert-info">
              <i class="bi bi-info-circle me-2"></i>
              <strong>Note:</strong> Only parking slot, start time, and end time can be modified.
              Other booking details will remain unchanged.
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
              <i class="bi bi-x-circle me-2"></i>Cancel
            </button>
            <button type="submit" name="reservationActionType" value="update" class="btn btn-primary">
              <i class="bi bi-check-circle me-2"></i>Update Reservation
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</c:forEach>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>