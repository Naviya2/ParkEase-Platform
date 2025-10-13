<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Payment History - Parking Management System</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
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
    .payment-status {
      display: inline-block;
      padding: 6px 12px;
      border-radius: 20px;
      font-size: 0.85rem;
      font-weight: 600;
      text-transform: capitalize;
    }

    .status-pending {
      background-color: #fef3c7;
      color: #92400e;
    }

    .status-approved {
      background-color: #dcfce7;
      color: #15803d;
    }

    .status-rejected {
      background-color: #fee2e2;
      color: #991b1b;
    }

    .status-failed {
      background-color: #fecaca;
      color: #991b1b;
    }

    .payment-method {
      display: flex;
      align-items: center;
      gap: 5px;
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

    .btn-outline-info {
      border-color: var(--secondary-color);
      color: var(--secondary-color);
    }

    .btn-outline-info:hover {
      background-color: var(--secondary-color);
      color: white;
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
    }

    .btn-outline-success {
      border-color: var(--success-color);
      color: var(--success-color);
    }

    .btn-outline-success:hover {
      background-color: var(--success-color);
      color: white;
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(39, 174, 96, 0.3);
    }

    .btn-outline-warning {
      border-color: var(--warning-color);
      color: var(--warning-color);
    }

    .btn-outline-warning:hover {
      background-color: var(--warning-color);
      color: white;
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(243, 156, 18, 0.3);
    }

    .btn-outline-secondary {
      border-color: #6c757d;
      color: #6c757d;
    }

    .btn-outline-secondary:hover {
      background-color: #6c757d;
      color: white;
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(108, 117, 125, 0.3);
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
          <i class="bi bi-credit-card me-2"></i>Payment History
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

  <!-- Header with Download Button -->
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h4 class="mb-0">Payment History</h4>
  </div>

  <!-- Payments Table -->
  <div class="bookings-table">
    <div class="table-responsive">
      <table class="table">
        <thead>
        <tr>
          <th>Payment ID</th>
          <th>Booking ID</th>
          <th>Amount</th>
          <th>Payment Date</th>
          <th>Payment Time</th>
          <th>Payment Method</th>
          <th>Status</th>
          <th>Receipt</th>
          <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="payment" items="${userPayments}">
          <tr>
            <td><strong>#${payment.paymentId}</strong></td>
            <td><strong>#${payment.reservationId}</strong></td>
            <td><strong>Rs. ${payment.amount}</strong></td>
            <td>${payment.date}</td>
            <td>${payment.time}</td>
            <td>
              <span class="payment-method">
                <i class="bi bi-receipt"></i> Slip Upload
              </span>
            </td>
            <td>
              <span class="payment-status status-${payment.status.toLowerCase()}">${payment.status}</span>
            </td>
            <td>
                <a href="${pageContext.request.contextPath}/view-receipt?id=${payment.paymentId}" class="btn btn-sm btn-outline-info">
                  <i class="bi bi-eye"></i> View Slip
                </a>
            </td>
            <td>
              <form action="${pageContext.request.contextPath}/user-payments" method="post">
                <input type="hidden" name="action" value="delete">
                <input type="hidden" name="paymentId" value="${payment.paymentId}">
                <input type="hidden" name="reservationId" value="${payment.reservationId}">
                <button type="submit" class="btn btn-danger"
                        onclick="return confirm('Deleting payment record will also delete the Reservation automatically. Are you sure you want to delete the payment?')">
                  <i class="bi bi-x-circle"></i> Delete
                </button>
              </form>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
    </div>
  </div>

  <!-- Empty state if no payments -->
  <c:if test="${empty userPayments}">
    <div class="empty-state">
      <i class="bi bi-credit-card-2-front"></i>
      <h4>No Payments Found</h4>
      <p>Your payment history will appear here once you make your first reservation.</p>
      <a href="${pageContext.request.contextPath}/user-dashboard" class="btn btn-primary">
        <i class="bi bi-plus-circle me-2"></i>Make a Booking
      </a>
    </div>
  </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>