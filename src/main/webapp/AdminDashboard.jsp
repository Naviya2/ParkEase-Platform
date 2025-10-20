<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>ParkEase - Admin Dashboard</title>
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
        .admin-details p { margin: 0; opacity: 0.9; font-size: 0.6rem;  margin-top: 4px;}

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

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 800;
            display: block;
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: 0.9rem;
            opacity: 0.9;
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

        .card-header-custom {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f1f3f4;
        }

        .card-title {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--primary-color);
            margin: 0;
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

        .status-open { background: rgba(52, 152, 219, 0.1); color: #3498DB; }
        .status-closed { background: rgba(149, 165, 166, 0.1); color: #95a5a6; }
        .status-resolved { background: rgba(39, 174, 96, 0.1); color: var(--success-color); }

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

        @media (max-width: 768px) {
            .dashboard-content { padding: 20px 15px; }
            .admin-info {
                flex-direction: column;
                gap: 10px;
                text-align: center;
            }
            .stats-grid { grid-template-columns: 1fr; }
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
        <div class="stats-grid">
            <div class="stat-card">
                <span class="stat-number">${stats.totalUsers}</span>
                <div class="stat-label">Total Users</div>
            </div>
            <div class="stat-card">
                <span class="stat-number">${stats.totalReservations}</span>
                <div class="stat-label">Total Reservations</div>
            </div>
            <div class="stat-card">
                <span class="stat-number">${stats.activeReservations}</span>
                <div class="stat-label">Active Reservations</div>
            </div>
            <div class="stat-card">
                <span class="stat-number">Rs. ${stats.totalRevenue}</span>
                <div class="stat-label">Total Revenue</div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6">
                <div class="admin-card">
                    <div class="card-header-custom">
                        <h5 class="card-title">Recent Users</h5>
                    </div>
                    <div class="table-responsive">
                        <table class="table">
                            <thead>
                            <tr>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Date Joined</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="user" items="${recentUsers}" end="4">
                                <tr>
                                    <td>${user.firstName} ${user.lastName}</td>
                                    <td>${user.email}</td>
                                    <td><fmt:formatDate value="${user.date}" pattern="MMM dd, yyyy"/></td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="admin-card">
                    <div class="card-header-custom">
                        <h5 class="card-title">Open Support Tickets</h5>
                    </div>
                    <div class="table-responsive">
                        <table class="table">
                            <thead>
                            <tr>
                                <th>Ticket ID</th>
                                <th>User</th>
                                <th>Status</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="ticket" items="${openTickets}" end="4">
                                <tr>
                                    <td>#${ticket.ticketId}</td>
                                    <td>${ticket.createdUser}</td>
                                    <td><span class="status-badge status-${ticket.status.toLowerCase()}">${ticket.status}</span></td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>