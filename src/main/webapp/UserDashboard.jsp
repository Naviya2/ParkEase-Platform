<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>ParkEase - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-color: #2C3E50;
            --secondary-color: #3498DB;
            --success-color: #27AE60;
            --warning-color: #F39C12;
            --danger-color: #E74C3C;
            --info-color: #8E44AD;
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
        .dashboard-header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            padding: 15px 0;
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-avatar {
            width: 50px;
            height: 50px;
            background: rgba(255,255,255,0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            font-weight: 600;
        }

        .user-details h5 {
            margin: 0;
            font-weight: 600;
        }

        .user-details p {
            margin: 0;
            opacity: 0.9;
            font-size: 0.9rem;
        }

        .brand-title {
            font-size: 1.8rem;
            font-weight: 800;
            color: white;
            text-decoration: none;
        }

        .brand-title:hover {
            color: white;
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

        /* Navigation Tabs */
        .nav-tabs-custom {
            background: white;
            border-bottom: 1px solid #dee2e6;
            padding: 0 20px;
        }

        .nav-tabs-custom .nav-link {
            border: none;
            color: var(--dark-text);
            font-weight: 500;
            padding: 15px 20px;
            border-radius: 0;
            position: relative;
            transition: all 0.3s ease;
        }

        .nav-tabs-custom .nav-link.active {
            background: none;
            color: var(--secondary-color);
            border-bottom: 3px solid var(--secondary-color);
        }

        .nav-tabs-custom .nav-link:hover:not(.active) {
            color: var(--secondary-color);
            background: rgba(52, 152, 219, 0.05);
        }

        /* Main Content */
        .dashboard-content {
            padding: 30px;
            min-height: calc(100vh - 120px);
        }

        /* Filters */
        .filters-section {
            background: white;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            margin-bottom: 25px;
        }

        .filter-group {
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .filter-select {
            min-width: 200px;
            border-radius: 10px;
            border: 2px solid #e9ecef;
            padding: 10px 15px;
            transition: all 0.3s ease;
        }

        .filter-select:focus {
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 0.25rem rgba(52, 152, 219, 0.15);
        }

        /* Parking Slots Grid */
        .slots-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .slot-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            cursor: pointer;
            border-left: 5px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .slot-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            transition: all 0.3s ease;
        }

        .slot-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.12);
        }

        .slot-card.available {
            border-left-color: var(--success-color);
        }

        .slot-card.available::before {
            background: var(--success-color);
        }

        .slot-card.occupied {
            border-left-color: var(--danger-color);
        }

        .slot-card.occupied::before {
            background: var(--danger-color);
        }

        .slot-card.reserved {
            border-left-color: var(--warning-color);
        }

        .slot-card.reserved::before {
            background: var(--warning-color);
        }

        .slot-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }

        .slot-id {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--dark-text);
        }

        .slot-status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .status-available {
            background: rgba(39, 174, 96, 0.1);
            color: var(--success-color);
        }

        .status-occupied {
            background: rgba(231, 76, 60, 0.1);
            color: var(--danger-color);
        }

        .status-reserved {
            background: rgba(243, 156, 18, 0.1);
            color: var(--warning-color);
        }

        .slot-details {
            margin-bottom: 15px;
        }

        .slot-detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 0.9rem;
        }

        .slot-detail-label {
            color: #6c757d;
            font-weight: 500;
        }

        .slot-detail-value {
            font-weight: 600;
            color: var(--dark-text);
        }

        .vehicle-type-icon {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.9rem;
            color: white;
            margin-left: 10px;
        }

        .vehicle-car { background: var(--secondary-color); }
        .vehicle-bike { background: var(--success-color); }
        .vehicle-truck { background: var(--warning-color); }
        .vehicle-van { background: var(--info-color); }

        /* Modal Styles */
        .modal-content {
            border-radius: 20px;
            border: none;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }

        .modal-header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            border-radius: 20px 20px 0 0;
            border-bottom: none;
            padding: 25px 30px;
            position: relative;
        }

        .modal-title {
            font-weight: 700;
            font-size: 1.3rem;
        }

        .btn-close {
            filter: invert(1);
            position: absolute;
            right: 20px;
            top: 20px;
        }

        .modal-body {
            padding: 30px;
        }

        /* Booking Table */
        .bookings-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        }

        .table {
            margin-bottom: 0;
        }

        .table th {
            background: var(--light-bg);
            border: none;
            font-weight: 600;
            color: var(--dark-text);
            padding: 20px 15px;
            font-size: 0.9rem;
        }

        .table td {
            padding: 20px 15px;
            border: none;
            border-top: 1px solid #f1f3f4;
            vertical-align: middle;
        }

        .booking-status {
            padding: 6px 12px;
            border-radius: 15px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .status-active {
            background: rgba(39, 174, 96, 0.1);
            color: var(--success-color);
        }

        .status-upcoming {
            background: rgba(52, 152, 219, 0.1);
            color: var(--secondary-color);
        }

        .status-expired {
            background: rgba(149, 165, 166, 0.1);
            color: #95a5a6;
        }

        .status-cancelled {
            background: rgba(231, 76, 60, 0.1);
            color: var(--danger-color);
        }

        /* Action Buttons */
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
            background: var(--secondary-color);
            color: white;
        }

        .btn-edit:hover {
            background: #2980b9;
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

        .btn-reserve {
            background: linear-gradient(135deg, var(--success-color), #2ecc71);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 10px;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s ease;
        }

        .btn-reserve:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(39, 174, 96, 0.3);
            color: white;
        }

        /* Form Styling */
        .form-control, .form-select {
            border-radius: 10px;
            border: 2px solid #e9ecef;
            padding: 12px 15px;
            margin-bottom: 15px;
            transition: all 0.3s ease;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 0.25rem rgba(52, 152, 219, 0.15);
        }

        .form-label {
            font-weight: 600;
            color: var(--dark-text);
            margin-bottom: 8px;
        }

        /* Empty State */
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

        /* Notifications */
        .notifications-container {
            max-width: 800px;
        }

        .notification-item {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            display: flex;
            align-items: flex-start;
            gap: 15px;
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
        }

        .notification-item.unread {
            border-left-color: var(--secondary-color);
            background: rgba(52, 152, 219, 0.02);
        }

        .notification-item.read {
            opacity: 0.8;
            border-left-color: #dee2e6;
        }

        .notification-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.1rem;
            flex-shrink: 0;
        }

        .notification-booking { background: var(--success-color); }
        .notification-payment { background: var(--secondary-color); }
        .notification-system { background: var(--info-color); }
        .notification-warning { background: var(--warning-color); }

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
            color: var(--dark-text);
            margin: 0;
        }

        .notification-time {
            color: #6c757d;
            font-size: 0.85rem;
        }

        .notification-message {
            color: #6c757d;
            margin: 0 0 10px 0;
            line-height: 1.5;
        }

        /* Reviews */
        .reviews-container {
            max-width: 900px;
        }

        .review-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
        }

        .review-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
        }

        .review-card.user-review {
            border-left: 4px solid var(--secondary-color);
            background: rgba(52, 152, 219, 0.02);
        }

        .review-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }

        .reviewer-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .reviewer-avatar {
            width: 45px;
            height: 45px;
            background: linear-gradient(135deg, var(--secondary-color), var(--success-color));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 1.1rem;
        }

        .reviewer-name {
            font-weight: 600;
            color: var(--dark-text);
            margin: 0 0 5px 0;
        }

        .review-rating {
            display: flex;
            align-items: center;
            gap: 3px;
        }

        .review-rating .star {
            color: #ffc107;
            font-size: 0.9rem;
        }

        .rating-text {
            margin-left: 8px;
            font-weight: 600;
            color: var(--dark-text);
            font-size: 0.9rem;
        }

        .review-actions {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .review-date {
            color: #6c757d;
        }

        .review-content {
            margin-top: 10px;
        }

        .review-text {
            color: #495057;
            line-height: 1.6;
            margin: 0;
        }

        /* Star Rating Input */
        .rating-input {
            display: flex;
            align-items: center;
            gap: 5px;
            margin-bottom: 10px;
            justify-content: center;
        }

        .rating-input input {
            display: none;
        }

        .rating-input label {
            cursor: pointer;
            color: #dee2e6;
            font-size: 1.8rem;
            transition: all 0.2s ease;
            margin: 0;
        }

        .rating-input label:hover,
        .rating-input label:hover ~ label,
        .rating-input input:checked ~ label,
        .rating-input input:checked ~ label ~ label {
            color: #ffc107;
        }

        .rating-input:hover label {
            color: #ffc107;
        }

        .rating-input label:hover ~ label {
            color: #dee2e6;
        }

        /* Payment Status */
        .payment-status {
            padding: 6px 12px;
            border-radius: 15px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .payment-status.status-completed {
            background: rgba(39, 174, 96, 0.1);
            color: var(--success-color);
        }

        .payment-status.status-pending {
            background: rgba(243, 156, 18, 0.1);
            color: var(--warning-color);
        }

        .payment-status.status-rejected {
            background: rgba(231, 76, 60, 0.1);
            color: var(--danger-color);
        }

        .payment-method {
            display: flex;
            align-items: center;
            gap: 5px;
            color: var(--dark-text);
            font-weight: 500;
        }

        .payment-section {
            background: rgba(52, 152, 219, 0.05);
            border-radius: 12px;
            padding: 20px;
            margin: 20px 0;
            border-left: 4px solid var(--secondary-color);
        }

        .payment-instructions {
            margin-top: 15px;
        }

        .payment-instructions ul {
            padding-left: 20px;
            margin-bottom: 0;
        }

        .payment-instructions li {
            margin-bottom: 5px;
        }

        /* File Upload Styling */
        .form-control[type="file"] {
            padding: 10px;
            border: 2px dashed #dee2e6;
            background: #f8f9fa;
            transition: all 0.3s ease;
        }

        .form-control[type="file"]:hover {
            border-color: var(--secondary-color);
            background: rgba(52, 152, 219, 0.05);
        }

        .form-control[type="file"]:focus {
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 0.25rem rgba(52, 152, 219, 0.15);
            background: white;
        }

        /* Badge for notification count */
        .badge {
            font-size: 0.7rem;
        }

        /* Star rating styling for review modal */
        .star-rating {
            display: flex;
            flex-direction: row-reverse;
            justify-content: center;
            gap: 5px;
            margin: 15px 0;
        }

        .star-rating input {
            display: none;
        }

        .star-rating label {
            cursor: pointer;
            color: #dee2e6;
            font-size: 2rem;
            transition: all 0.2s ease;
        }

        .star-rating label:hover,
        .star-rating label:hover ~ label,
        .star-rating input:checked ~ label {
            color: #ffc107;
        }

        /* Slot Details Modal Styles */
        .slot-image {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 2.5rem;
            color: white;
        }

        .slot-image.car { background: var(--secondary-color); }
        .slot-image.bike { background: var(--success-color); }
        .slot-image.truck { background: var(--warning-color); }
        .slot-image.van { background: var(--info-color); }

        .specialty-badge {
            display: inline-block;
            background: rgba(52, 152, 219, 0.1);
            color: var(--secondary-color);
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.85rem;
            margin: 0 5px 5px 0;
        }

        .slot-features {
            margin-top: 20px;
        }

        .feature-item {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
        }

        .feature-icon {
            width: 30px;
            height: 30px;
            background: rgba(52, 152, 219, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--secondary-color);
            margin-right: 10px;
        }

        @media (max-width: 768px) {
            .dashboard-content {
                padding: 20px 15px;
            }

            .filter-group {
                flex-direction: column;
                align-items: stretch;
            }

            .filter-select {
                min-width: auto;
            }

            .slots-grid {
                grid-template-columns: 1fr;
            }

            .user-info {
                flex-direction: column;
                gap: 10px;
                text-align: center;
            }

            .table-responsive {
                font-size: 0.85rem;
            }

            .notification-item {
                flex-direction: column;
                text-align: center;
            }

            .notification-header {
                flex-direction: column;
                gap: 5px;
            }

            .review-header {
                flex-direction: column;
                gap: 10px;
                align-items: flex-start;
            }

            .review-actions {
                justify-content: flex-start;
            }

            .reviewer-info {
                align-self: center;
            }

            .star-rating label {
                font-size: 1.8rem;
            }
        }
    </style>
</head>
<body>
<!-- Header -->
<div class="dashboard-header">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-4">
                <div class="user-info">
                    <div class="user-avatar">
                        ${user.firstName.toUpperCase().charAt(0)}
                    </div>
                    <div class="user-details">
                        <h5>Welcome, ${user.firstName} ${user.lastName}</h5>
                        <p class="text-muted small"> User ID : ${user.userId}</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 text-center">
                <a href="#" class="brand-title text-decoration-none">
                    <i class="bi bi-car-front-fill me-2"></i>ParkEase
                </a>
            </div>
            <div class="col-md-4 text-end">
                <a href="${pageContext.request.contextPath}/user-login" class="btn logout-btn">
                    <i class="bi bi-box-arrow-right me-2"></i>Logout
                </a>
            </div>
        </div>
    </div>
</div>

<!-- Navigation Tabs -->
<div class="nav-tabs-custom">
    <div class="container">
        <ul class="nav nav-tabs" id="dashboardTabs">
            <li class="nav-item">
                <button class="nav-link active" id="slots-tab" data-bs-toggle="tab" data-bs-target="#slots-pane">
                    <i class="bi bi-grid-3x3-gap me-2"></i>Available Slots
                </button>
            </li>
            <li class="nav-item">
                <button class="nav-link" id="bookings-tab" data-bs-toggle="tab" data-bs-target="#bookings-pane">
                    <i class="bi bi-calendar-check me-2"></i>My Bookings
                </button>
            </li>
            <li class="nav-item">
                <button class="nav-link" id="notifications-tab" data-bs-toggle="tab" data-bs-target="#notifications-pane">
                    <i class="bi bi-bell me-2"></i>Notifications
                    <span class="badge bg-danger rounded-pill ms-2">3</span>
                </button>
            </li>
            <li class="nav-item">
                <button class="nav-link" id="reviews-tab" data-bs-toggle="tab" data-bs-target="#reviews-pane">
                    <i class="bi bi-star me-2"></i>Reviews
                </button>
            </li>
            <li class="nav-item">
                <button class="nav-link" id="payments-tab" data-bs-toggle="tab" data-bs-target="#payments-pane">
                    <i class="bi bi-credit-card me-2"></i>Payments
                </button>
            </li>
        </ul>
    </div>
</div>

<!-- Main Content -->
<div class="dashboard-content">
    <div class="container">
        <div class="tab-content" id="dashboardTabsContent">

            <!-- Parking Slots Tab -->
            <div class="tab-pane fade show active" id="slots-pane">
                <!-- Filters -->
                <div class="filters-section">
                    <form action="${pageContext.request.contextPath}/user-dashboard" method="get">
                        <div class="row align-items-center">
                            <div class="col-md-8">
                                <div class="filter-group">
                                    <label class="form-label mb-0"><i class="bi bi-funnel me-2"></i>Filter by:</label>
                                    <select class="form-select filter-select" name="vehicleType" onchange="this.form.submit()">
                                        <option value="">All Vehicle Types</option>
                                        <option value="CAR" ${param.vehicleType == 'CAR' ? 'selected' : ''}>Car</option>
                                        <option value="BIKE" ${param.vehicleType == 'BIKE' ? 'selected' : ''}>Bike</option>
                                        <option value="TRUCK" ${param.vehicleType == 'TRUCK' ? 'selected' : ''}>Truck</option>
                                        <option value="VAN" ${param.vehicleType == 'VAN' ? 'selected' : ''}>Van</option>
                                    </select>
                                    <select class="form-select filter-select" name="status" onchange="this.form.submit()">
                                        <option value="">All Status</option>
                                        <option value="AVAILABLE" ${param.status == 'AVAILABLE' ? 'selected' : ''}>Available</option>
                                        <option value="OCCUPIED" ${param.status == 'OCCUPIED' ? 'selected' : ''}>Occupied</option>
                                        <option value="RESERVED" ${param.status == 'RESERVED' ? 'selected' : ''}>Reserved</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-4 text-end">
                                <a href="${pageContext.request.contextPath}/user-dashboard" class="btn btn-outline-secondary">
                                    <i class="bi bi-arrow-clockwise me-2"></i>Reset Filters
                                </a>
                            </div>
                        </div>
                    </form>
                </div>

                <!-- Parking Slots Grid -->
                <div class="slots-grid" id="slotsGrid">
                    <c:forEach var="slot" items="${allSlots}">
                        <div class="slot-card ${slot.status.toLowerCase()}" onclick="showSlotDetails(${slot.id}, '${slot.vehicleType}', '${slot.status}', ${slot.hourlyRate}, '${slot.floor}', '${slot.zone}')">
                            <div class="slot-header">
                                <div class="slot-id">Slot ${slot.id}</div>
                                <div class="d-flex align-items-center">
                                    <span class="slot-status status-${slot.status.toLowerCase()}">${slot.status}</span>
                                    <div class="vehicle-type-icon vehicle-${slot.vehicleType.toLowerCase()}">
                                        <c:choose>
                                            <c:when test="${slot.vehicleType == 'CAR'}">
                                                <i class="bi bi-car-front"></i>
                                            </c:when>
                                            <c:when test="${slot.vehicleType == 'BIKE'}">
                                                <i class="bi bi-bicycle"></i>
                                            </c:when>
                                            <c:when test="${slot.vehicleType == 'TRUCK'}">
                                                <i class="bi bi-truck"></i>
                                            </c:when>
                                            <c:otherwise>
                                                <i class="bi bi-bus-front"></i>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                            <div class="slot-details">
                                <div class="slot-detail-row">
                                    <span class="slot-detail-label">Vehicle Type:</span>
                                    <span class="slot-detail-value">${slot.vehicleType}</span>
                                </div>
                                <div class="slot-detail-row">
                                    <span class="slot-detail-label">Location:</span>
                                    <span class="slot-detail-value">Floor ${slot.floor}, Zone ${slot.zone}</span>
                                </div>
                                <div class="slot-detail-row">
                                    <span class="slot-detail-label">Rate:</span>
                                    <span class="slot-detail-value">$${slot.hourlyRate}/hour</span>
                                </div>
                            </div>
                        </div>
                    </c:forEach>

                    <!-- Empty state if no slots -->
                    <c:if test="${empty allSlots}">
                        <div class="empty-state">
                            <i class="bi bi-parking"></i>
                            <h4>No Parking Slots Available</h4>
                            <p>There are currently no parking slots matching your criteria.</p>
                        </div>
                    </c:if>
                </div>
            </div>

            <!-- My Bookings Tab -->
            <div class="tab-pane fade" id="bookings-pane">
                <div class="bookings-table">
                    <div class="table-responsive">
                        <table class="table">
                            <thead>
                            <tr>
                                <th>Booking ID</th>
                                <th>Slot</th>
                                <th>Vehicle Type</th>
                                <th>Start Time</th>
                                <th>End Time</th>
                                <th>Status</th>
                                <th>Amount</th>
                                <th>Actions</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="booking" items="${userBookings}">
                                <tr>
                                    <td><strong>#${booking.id}</strong></td>
                                    <td>${booking.slotId}</td>
                                    <td>${booking.vehicleType}</td>
                                    <td><fmt:formatDate value="${booking.startTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                    <td><fmt:formatDate value="${booking.endTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                    <td><span class="booking-status status-${booking.status.toLowerCase()}">${booking.status}</span></td>
                                    <td><strong>$${booking.totalAmount}</strong></td>
                                    <td>
                                        <c:if test="${booking.status == 'ACTIVE' || booking.status == 'UPCOMING'}">
                                            <form action="${pageContext.request.contextPath}/user-reservations" method="post">
                                                <input type="hidden" name="reservationActionType" value="edit">
                                                <input type="hidden" name="editReservationId" value=${booking.id}>
                                                <button type="submit" class="btn btn-action btn-edit">
                                                    <i class="bi bi-pencil"></i> Edit
                                                </button>>
                                            </form>
                                            <form action="${pageContext.request.contextPath}/user-reservations" method="post">
                                                <input type="hidden" name="reservationActionType" value="cancel}">
                                                <input type="hidden" name="cancelReservationID" value=${booking.id}>
                                                <button type="submit" class="btn btn-action btn-delete"
                                                   onclick="return confirm('Are you sure you want to cancel this booking?')">
                                                    <i class="bi bi-trash"></i> Cancel
                                                </button>>
                                            </form>
                                        </c:if>
                                        <c:if test="${booking.status == 'COMPLETED' || booking.status == 'CANCELLED'}">
                                            <button class="btn btn-action btn-edit" disabled>
                                                <i class="bi bi-pencil"></i> Edit
                                            </button>
                                            <button class="btn btn-action btn-delete" disabled>
                                                <i class="bi bi-trash"></i> Cancel
                                            </button>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Empty state if no bookings -->
                <c:if test="${empty userBookings}">
                    <div class="empty-state">
                        <i class="bi bi-calendar-x"></i>
                        <h4>No Bookings Found</h4>
                        <p>You haven't made any reservations yet. Book a parking slot to get started!</p>
                    </div>
                </c:if>
            </div>

            <!-- Notifications Tab -->
            <div class="tab-pane fade" id="notifications-pane">
                <div class="row">
                    <div class="col-12">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h4 class="mb-0">Notifications</h4>
                            <div>
                                <form action="${pageContext.request.contextPath}/user-notifications" method="post">
                                    <input type="hidden" name="NotificationActionType" value="mark-all-read">
                                    <button type="submit" class="btn btn-outline-secondary btn-sm me-2">
                                        <i class="bi bi-check-all me-1"></i>Mark All Read
                                    </button>
                                </form>
                                <form action="${pageContext.request.contextPath}/user-notifications" method="post">
                                    <input type="hidden" name="NotificationActionType" value="clearAll">
                                    <button type="submit" class="btn btn-outline-danger btn-sm">
                                        <i class="bi bi-trash me-1"></i>Clear All
                                    </button>>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Notifications List -->
                <div class="notifications-container">
                    <c:forEach var="notification" items="${notifications}">
                        <div class="notification-item ${notification.isRead ? 'read' : 'unread'}">
                            <div class="notification-icon notification-${notification.type}">
                                <c:choose>
                                    <c:when test="${notification.type == 'booking'}">
                                        <i class="bi bi-calendar-check"></i>
                                    </c:when>
                                    <c:when test="${notification.type == 'payment'}">
                                        <i class="bi bi-credit-card"></i>
                                    </c:when>
                                    <c:when test="${notification.type == 'system'}">
                                        <i class="bi bi-gear"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="bi bi-info-circle"></i>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="notification-content">
                                <div class="notification-header">
                                    <h6 class="notification-title">${notification.title}</h6>
                                    <small class="notification-time">${notification.timeAgo}</small>
                                </div>
                                <p class="notification-message">${notification.message}</p>
                                <c:if test="${not notification.isRead}">
                                    <a href="${pageContext.request.contextPath}/mark-read/${notification.id}" class="btn btn-sm btn-outline-primary">
                                        Mark as Read
                                    </a>
                                </c:if>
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

            <!-- Reviews Tab -->
            <div class="tab-pane fade" id="reviews-pane">
                <div class="row">
                    <div class="col-12">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h4 class="mb-0">System Reviews</h4>
                            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addReviewModal">
                                <i class="bi bi-plus-circle me-2"></i>Add Review
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Current User Reviews -->
                <div class="reviews-section mb-5">
                    <h5 class="mb-3">
                        <i class="bi bi-person-circle me-2"></i>My Reviews
                    </h5>

                    <div class="reviews-container">
                        <c:forEach var="review" items="${userReviews}">
                            <div class="review-card user-review">
                                <div class="review-header">
                                    <div class="reviewer-info">
                                        <div class="reviewer-avatar">
                                                ${user.firstName.toUpperCase().charAt(0)}
                                        </div>
                                        <div>
                                            <h6 class="reviewer-name">${user.firstName} ${user.lastName}</h6>
                                            <div class="review-rating">
                                                <c:forEach begin="1" end="5" var="star">
                                                    <i class="bi ${star <= review.rating ? 'bi-star-fill' : 'bi-star'} star"></i>
                                                </c:forEach>
                                                <span class="rating-text">${review.rating}/5</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="review-actions">
                                        <small class="review-date">${review.dateFormatted}</small>
                                        <form action="${pageContext.request.contextPath}/user-reviews" method="post" style="display: inline;">
                                            <input type="hidden" name="reviewActionType" value="edit">
                                            <input type="hidden" name="reviewId" value="${review.id}">
                                            <button class="btn btn-sm btn-outline-primary ms-2" onclick="this.form.submit()">
                                                <i class="bi bi-pencil"></i> Edit
                                            </button>
                                        </form>
                                        <form action="${pageContext.request.contextPath}/user-reviews" method="post" style="display: inline;">
                                            <input type="hidden" name="reviewId" value="${review.id}">
                                            <input type="hidden" name="reviewActionType" value="delete">
                                            <button type="submit" class="btn btn-sm btn-outline-danger ms-1"
                                                    onclick="return confirm('Are you sure you want to delete this review?')">
                                                <i class="bi bi-trash"></i> Delete
                                            </button>
                                        </form>
                                    </div>
                                </div>
                                <div class="review-content">
                                    <h6 class="review-title">${review.title}</h6>
                                    <p class="review-text">${review.comment}</p>
                                    <c:if test="${not empty review.slotId}">
                                        <small class="text-muted">For Slot: ${review.slotId}</small>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
                <!-- All Reviews -->
                <div class="reviews-section">
                    <h5 class="mb-3">
                        <i class="bi bi-chat-square-text me-2"></i>All User Reviews
                    </h5>

                    <div class="reviews-container">
                        <c:forEach var="review" items="${allReviews}">
                            <div class="review-card">
                                <div class="review-header">
                                    <div class="reviewer-info">
                                        <div class="reviewer-avatar">
                                                ${review.userName.toUpperCase().charAt(0)}
                                        </div>
                                        <div>
                                            <h6 class="reviewer-name">${review.userName}</h6>
                                            <div class="review-rating">
                                                <c:forEach begin="1" end="5" var="star">
                                                    <i class="bi ${star <= review.rating ? 'bi-star-fill' : 'bi-star'} star"></i>
                                                </c:forEach>
                                                <span class="rating-text">${review.rating}/5</span>
                                            </div>
                                        </div>
                                    </div>
                                    <small class="review-date"><fmt:formatDate value="${review.dateCreated}" pattern="MMMM dd, yyyy"/></small>
                                </div>
                                <div class="review-content">
                                    <h6 class="review-title">${review.title}</h6>
                                    <p class="review-text">${review.comment}</p>
                                    <c:if test="${not empty review.slotId}">
                                        <small class="text-muted">For Slot: ${review.slotId}</small>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Payments Tab -->
            <div class="tab-pane fade" id="payments-pane">
                <div class="row">
                    <div class="col-12">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h4 class="mb-0">Payment History</h4>
                        </div>
                    </div>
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
                                <th>Payment Method</th>
                                <th>Status</th>
                                <th>Receipt</th>
                                <th>Actions</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="payment" items="${userPayments}">
                                <tr>
                                    <td><strong>#${payment.id}</strong></td>
                                    <td><strong>#${payment.bookingId}</strong></td>
                                    <td><strong>$${payment.amount}</strong></td>
                                    <td><fmt:formatDate value="${payment.paymentDate}" pattern="yyyy-MM-dd HH:mm"/></td>
                                    <td>
                                        <span class="payment-method">
                                            <i class="bi bi-receipt"></i> Slip Upload
                                        </span>
                                    </td>
                                    <td>
                                        <span class="payment-status status-${payment.status.toLowerCase()}">${payment.status}</span>
                                    </td>
                                    <td>
                                        <c:if test="${not empty payment.receiptPath}">
                                            <a href="${pageContext.request.contextPath}/download-receipt/${payment.id}" class="btn btn-sm btn-outline-secondary">
                                                <i class="bi bi-download"></i> Download
                                            </a>
                                        </c:if>
                                        <c:if test="${empty payment.receiptPath}">
                                            <span class="text-muted">N/A</span>
                                        </c:if>
                                    </td>
                                    <td>
                                        <c:if test="${payment.status == 'PENDING'}">
                                            <a href="${pageContext.request.contextPath}/view-payment-slip/${payment.id}" class="btn btn-sm btn-outline-info">
                                                <i class="bi bi-eye"></i> View Slip
                                            </a>
                                        </c:if>
                                        <c:if test="${payment.status == 'COMPLETED'}">
                                            <a href="${pageContext.request.contextPath}/payment-details/${payment.id}" class="btn btn-sm btn-outline-success">
                                                <i class="bi bi-check-circle"></i> Details
                                            </a>
                                        </c:if>
                                        <c:if test="${payment.status == 'REJECTED'}">
                                            <a href="${pageContext.request.contextPath}/resubmit-payment/${payment.id}" class="btn btn-sm btn-outline-warning">
                                                <i class="bi bi-arrow-repeat"></i> Resubmit
                                            </a>
                                        </c:if>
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
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</div>

<!-- Create Reservation Modal -->
<div class="modal fade" id="createReservationModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="bi bi-calendar-plus me-2"></i>Create Reservation
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form action="${pageContext.request.contextPath}/user-reservations" method="post" enctype="multipart/form-data">
                <div class="modal-body">
                    <input type="hidden" id="createReservation" name="createReservation">
                    <input type="hidden" id="reservationSlotId" name="slotId">
                    <div class="mb-3">
                        <label class="form-label">Slot ID</label>
                        <input type="text" class="form-control" id="reservationSlotIdDisplay" name="slotIdDisplay" readonly>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Vehicle Type</label>
                        <input type="text" class="form-control" id="reservationSlotType" name="slotType" readonly>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Slot Status</label>
                        <input type="text" class="form-control" id="reservationSlotStatus" name="slotStatus" readonly>
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="startTime" class="form-label">Start Time</label>
                                <input type="datetime-local" class="form-control" id="startTime" name="startTime" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="endTime" class="form-label">End Time</label>
                                <input type="datetime-local" class="form-control" id="endTime" name="endTime" required>
                            </div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label for="vehicleNumber" class="form-label">Vehicle Number</label>
                        <input type="text" class="form-control" id="vehicleNumber" name="vehicleNumber" placeholder="Enter your vehicle number" required>
                    </div>

                    <!-- Payment Section -->
                    <div class="payment-section">
                        <h6 class="mb-3"><i class="bi bi-credit-card me-2"></i>Payment Information</h6>
                        <div class="mb-3">
                            <label class="form-label">Estimated Cost</label>
                            <div class="alert alert-info">
                                <i class="bi bi-info-circle me-2"></i>
                                <span id="estimatedCost">Cost will be calculated based on selected time</span>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="paymentSlip" class="form-label">Payment Slip <span class="text-danger">*</span></label>
                            <input type="file" class="form-control" id="paymentSlip" name="paymentSlip"
                                   accept=".pdf,.jpg,.jpeg,.png,.gif" required>
                            <div class="form-text">
                                Upload your payment slip as PDF or image (JPG, PNG, GIF). Maximum file size: 5MB
                            </div>
                        </div>

                        <div class="payment-instructions">
                            <div class="alert alert-warning">
                                <h6><i class="bi bi-exclamation-triangle me-2"></i>Payment Instructions:</h6>
                                <ul class="mb-0">
                                    <li>Make payment to Bank Account: <strong>123-456-789</strong></li>
                                    <li>Bank Name: <strong>ParkEase Banking</strong></li>
                                    <li>Account Holder: <strong>ParkEase Parking Solutions</strong></li>
                                    <li>Reference: Use your booking ID once generated</li>
                                    <li>Upload the payment slip or screenshot after payment</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-reserve">
                        <i class="bi bi-check-circle me-2"></i>Confirm Reservation & Payment
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Add Review Modal -->
<div class="modal fade" id="addReviewModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="bi bi-star me-2"></i>Add Your Review
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form action="${pageContext.request.contextPath}/user-reviews" method="post">
                <div class="modal-body">
                    <!-- Hidden user information -->
                    <input type="hidden" name="reviewActionType" value="create">
                    <input type="hidden" name="userId" value="${user.userId}">
                    <input type="hidden" name="userName" value="${user.firstName}">

                    <div class="mb-4 text-center">
                        <h5>How would you rate your experience with ParkEase?</h5>
                        <div class="star-rating">
                            <input type="radio" id="star5" name="rating" value="5" required>
                            <label for="star5" title="5 stars"><i class="bi bi-star-fill"></i></label>

                            <input type="radio" id="star4" name="rating" value="4">
                            <label for="star4" title="4 stars"><i class="bi bi-star-fill"></i></label>

                            <input type="radio" id="star3" name="rating" value="3">
                            <label for="star3" title="3 stars"><i class="bi bi-star-fill"></i></label>

                            <input type="radio" id="star2" name="rating" value="2">
                            <label for="star2" title="2 stars"><i class="bi bi-star-fill"></i></label>

                            <input type="radio" id="star1" name="rating" value="1">
                            <label for="star1" title="1 star"><i class="bi bi-star-fill"></i></label>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Review Title</label>
                        <input type="text" class="form-control" name="title" placeholder="Summarize your experience" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Your Review*</label>
                        <textarea class="form-control" name="comment" rows="5" placeholder="Share details of your experience with ParkEase" required></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Select Parking Slot</label>
                        <select class="form-select" name="slotId" required>
                            <option value="">Select a parking slot</option>
                            <c:forEach var="booking" items="${userBookings}">
                                <c:if test="${booking.status == 'COMPLETED'}">
                                    <option value="${booking.slotId}">Slot ${booking.slotId} (${booking.vehicleType})</option>
                                </c:if>
                            </c:forEach>
                        </select>
                        <div class="form-text">Only completed bookings are available for review</div>
                    </div>

                    <div class="form-check mb-3">
                        <input class="form-check-input" type="checkbox" id="recommend" name="wouldRecommend" checked>
                        <label class="form-check-label" for="recommend">
                            I would recommend ParkEase to others
                        </label>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-circle me-2"></i>Submit Review
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Show slot details modal
    function showSlotDetails(slotId, vehicleType, status, hourlyRate, floor, zone) {
        // Update modal content with slot details
        document.getElementById('modalSlotId').textContent = 'Slot ' + slotId;
        document.getElementById('modalVehicleType').textContent = vehicleType;
        document.getElementById('modalLocation').textContent = 'Floor ' + floor + ', Zone ' + zone;
        document.getElementById('modalRate').textContent = '$' + hourlyRate + '/hour';
        document.getElementById('modalStatus').textContent = status;

        // Update the slot image based on vehicle type
        const slotImage = document.getElementById('modalSlotImage');
        slotImage.className = 'slot-image ' + vehicleType.toLowerCase() + ' mb-3';

        // Set appropriate icon based on vehicle type
        let iconClass = 'bi bi-car-front';
        if (vehicleType === 'BIKE') iconClass = 'bi bi-bicycle';
        if (vehicleType === 'TRUCK') iconClass = 'bi bi-truck';
        if (vehicleType === 'VAN') iconClass = 'bi bi-bus-front';

        slotImage.innerHTML = '<i class="' + iconClass + '"></i>';

        // Store the current slot ID for reservation
        document.getElementById('reservationSlotId').value = slotId;
        document.getElementById('reservationSlotIdDisplay').value = 'Slot ' + slotId;
        document.getElementById('reservationSlotType').value = vehicleType;
        document.getElementById('reservationSlotStatus').value = status;

        const modal = new bootstrap.Modal(document.getElementById('slotDetailsModal'));
        modal.show();
    }
</script>
</body>
</html>