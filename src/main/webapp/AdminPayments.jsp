<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Payments - ParkEase Admin</title>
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

        .status-paid { background: rgba(39, 174, 96, 0.1); color: var(--success-color); }
        .status-unpaid { background: rgba(231, 76, 60, 0.1); color: var(--danger-color); }
        .status-refunded { background: rgba(149, 165, 166, 0.1); color: #95a5a6; }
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

        .payment-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            border-left: 4px solid var(--success-color);
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .payment-card.paid { border-left-color: var(--success-color); }
        .payment-card.unpaid { border-left-color: var(--danger-color); }
        .payment-card.refunded { border-left-color: #95a5a6; }
        .payment-card.pending { border-left-color: var(--warning-color); }

        .payment-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
        }

        .payment-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }

        .payment-id {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .payment-amount {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--success-color);
        }

        .payment-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-bottom: 15px;
        }

        .payment-detail {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.9rem;
        }

        .payment-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .payment-date {
            font-size: 0.85rem;
            color: #6c757d;
        }

        .status-selector {
            padding: 6px 12px;
            border-radius: 8px;
            border: 2px solid #e9ecef;
            font-size: 0.85rem;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .status-selector:focus {
            border-color: var(--admin-gold);
            box-shadow: 0 0 0 0.25rem rgba(243, 156, 18, 0.15);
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
            .payment-details {
                grid-template-columns: 1fr;
            }
            .payment-header {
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
                <h3 class="mb-0">Payment Management</h3>
            </div>
        </div>

        <!-- Payment Statistics -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="admin-card text-center">
                    <h4 class="text-success">${confirmedPaymentsCount}</h4>
                    <p class="mb-0">Approved</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="admin-card text-center">
                    <h4 class="text-warning">${pendingPaymentsCount}</h4>
                    <p class="mb-0">Pending</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="admin-card text-center">
                    <h4 class="text-danger">${refundedPaymentsCount}</h4>
                    <p class="mb-0">Refunded</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="admin-card text-center">
                    <h4 class="text-primary">${rejectedPaymentsCount}</h4>
                    <p class="mb-0">Rejected</p>
                </div>
            </div>
        </div>

        <!-- Filter Section -->
        <div class="filter-section">
            <div class="row">
                <div class="col-12">
                    <form action="${pageContext.request.contextPath}/admin/payments" method="get">
                        <div class="row g-3 align-items-end">
                            <div class="col-md-4">
                                <label for="statusFilter" class="form-label">Payment Status</label>
                                <select class="form-select" id="statusFilter" name="statusFilter">
                                    <option value="">All Statuses</option>
                                    <option value="Approved" ${param.statusFilter == 'Approved' ? 'selected' : ''}>Approved</option>
                                    <option value="Pending" ${param.statusFilter == 'Pending' ? 'selected' : ''}>Pending</option>
                                    <option value="Rejected" ${param.statusFilter == 'Rejected' ? 'selected' : ''}>Rejected</option>
                                    <option value="Refunded" ${param.statusFilter == 'Refunded' ? 'selected' : ''}>Refunded</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label for="dateFilter" class="form-label">Date</label>
                                <input type="date" class="form-control" id="dateFilter" name="dateFilter" value="${param.dateFilter}">
                            </div>
                            <div class="col-md-4">
                                <div class="d-grid gap-2 d-md-4">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="bi bi-funnel me-2"></i>Apply Filters
                                    </button>
                                    <a href="${pageContext.request.contextPath}/admin/payments" class="btn btn-outline-secondary">
                                        <i class="bi bi-arrow-clockwise me-2"></i>Reset
                                    </a>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Payments Table -->
        <div class="admin-table">
            <div class="table-responsive">
                <table class="table">
                    <thead>
                    <tr>
                        <th>Payment ID</th>
                        <th>User</th>
                        <th>Reservation ID</th>
                        <th>Amount</th>
                        <th>Method</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Receipt</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="payment" items="${allPayments}">
                        <tr>
                            <td><strong>#${payment.paymentId}</strong></td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <div class="me-2">
                                        <i class="bi bi-person-circle"></i>
                                    </div>
                                    <div>
                                        <div>${payment.userId}</div>
                                    </div>
                                </div>
                            </td>
                            <td>#${payment.reservationId}</td>
                            <td>
                                <strong class="text-success">
                                    Rs. ${payment.amount}
                                </strong>
                            </td>
                            <td>
                                <span class="text-capitalize">Bank Transfer</span>
                            </td>
                            <td>${payment.date}</td>
                            <td>${payment.time}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/view-receipt?id=${payment.paymentId}" class="btn btn-sm btn-outline-info">
                                    <i class="bi bi-eye"></i> View Receipt
                                </a>
                            </td>
                            <td>
                                <form action="${pageContext.request.contextPath}/admin/payments" method="post" class="d-inline">
                                    <input type="hidden" name="paymentId" value="${payment.paymentId}">
                                    <select name="newStatus" class="form-select form-select-sm status-select" onchange="this.form.submit()">
                                        <option value="">Change Status</option>
                                        <option value="Pending" ${payment.status == 'Pending' ? 'selected' : ''}>Pending</option>
                                        <option value="Approved" ${payment.status == 'Approved' ? 'selected' : ''}>Approved</option>
                                        <option value="Rejected" ${payment.status == 'Rejected' ? 'selected' : ''}>Rejected</option>
                                        <option value="Refunded" ${payment.status == 'Refunded' ? 'selected' : ''}>Refunded</option>
                                    </select>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <c:if test="${empty allPayments}">
            <div class="empty-state">
                <i class="bi bi-credit-card"></i>
                <h4>No Payments Found</h4>
                <p>No payment records have been created yet.</p>
            </div>
        </c:if>
    </div>
</div>

<!-- Export Modal
<div class="modal fade" id="exportModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Export Payments</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/export-payments" method="post">
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Export Format</label>
                        <select class="form-select" name="exportFormat" required>
                            <option value="csv">CSV</option>
                            <option value="excel">Excel</option>
                            <option value="pdf">PDF</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Date Range</label>
                        <div class="row">
                            <div class="col-md-6">
                                <input type="date" class="form-control" name="startDate">
                            </div>
                            <div class="col-md-6">
                                <input type="date" class="form-control" name="endDate">
                            </div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Payment Status</label>
                        <select class="form-select" name="status">
                            <option value="all">All Statuses</option>
                            <option value="approved">Approved</option>
                            <option value="rejected">Rejected</option>
                            <option value="refunded">Refunded</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-admin">Export Payments</button>
                </div>
            </form>
        </div>
    </div>
</div>

-->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function printReceipt() {
        const receiptContent = document.getElementById('receiptContent').innerHTML;
        const originalContent = document.body.innerHTML;

        document.body.innerHTML = receiptContent;
        window.print();
        document.body.innerHTML = originalContent;
        location.reload();
    }

</script>
</body>
</html>