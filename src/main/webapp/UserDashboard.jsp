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

        /* Slot Details Modal Styles */
        .slot-image {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 3rem;
            color: white;
        }

        .slot-image.car { background: var(--secondary-color); }
        .slot-image.bike { background: var(--success-color); }
        .slot-image.truck { background: var(--warning-color); }
        .slot-image.van { background: var(--info-color); }

        .slot-features {
            margin-top: 20px;
        }

        .feature-item {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
            padding: 10px;
            background: rgba(52, 152, 219, 0.05);
            border-radius: 8px;
        }

        .feature-icon {
            width: 35px;
            height: 35px;
            background: var(--secondary-color);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            margin-right: 15px;
        }

        .specialty-badge {
            display: inline-block;
            background: rgba(52, 152, 219, 0.1);
            color: var(--secondary-color);
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.85rem;
            margin: 0 8px 8px 0;
            font-weight: 500;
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

        .btn-reserve {
            background: linear-gradient(135deg, var(--success-color), #2ecc71);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 10px;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s ease;
            font-size: 1.1rem;
        }

        .btn-reserve:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(39, 174, 96, 0.3);
            color: white;
        }

        .btn-reserve:disabled {
            background: #6c757d;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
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

        /* Responsive */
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

            .modal-body {
                padding: 20px;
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
            <li class="nav-item">
                <button class="nav-link" id="support-tab" data-bs-toggle="tab" data-bs-target="#support-pane">
                    <i class="bi bi-headset me-2"></i>Support
                    <c:if test="${not empty openTicketsCount && openTicketsCount > 0}">
                        <span class="badge bg-warning rounded-pill ms-2">${openTicketsCount}</span>
                    </c:if>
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
                    <c:forEach var="slot" items="${allSlots}" varStatus="loop">
                        <div class="slot-card ${slot.status.toLowerCase()}" data-bs-toggle="modal" data-bs-target="#slotModal${loop.index}">
                            <div class="slot-header">
                                <div class="slot-id">Slot ${slot.slotId}</div>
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
                                    <span class="slot-detail-value">${slot.location}</span>
                                </div>
                                <div class="slot-detail-row">
                                    <span class="slot-detail-label">Rate:</span>
                                    <span class="slot-detail-value">$${slot.rate}/hour</span>
                                </div>
                            </div>
                        </div>

                        <!-- Slot Detail Modal -->
                        <div class="modal fade" id="slotModal${loop.index}" tabindex="-1" aria-labelledby="slotModalLabel${loop.index}" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5 class="modal-title" id="slotModalLabel${loop.index}">
                                            <i class="bi bi-p-square me-2"></i>Parking Slot Details
                                        </h5>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body">
                                        <div class="row">
                                            <div class="col-md-4 text-center">
                                                <div class="slot-image ${slot.vehicleType.toLowerCase()} mb-3">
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
                                                <h4>Slot ${slot.slotId}</h4>
                                                <span class="slot-status status-${slot.status.toLowerCase()} mb-3 d-inline-block">
                                                        ${slot.status}
                                                </span>

                                                <c:choose>
                                                    <c:when test="${slot.status == 'AVAILABLE'}">
                                                        <button class="btn btn-reserve" data-bs-toggle="modal" data-bs-target="#createReservationModal"
                                                                onclick="setReservationDetails(${slot.slotId}, '${slot.vehicleType}', '${slot.status}', ${slot.rate})">
                                                            <i class="bi bi-calendar-plus me-2"></i>Create Reservation
                                                        </button>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <button class="btn btn-reserve" disabled>
                                                            <i class="bi bi-x-circle me-2"></i>Not Available
                                                        </button>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="col-md-8">
                                                <div class="mb-4">
                                                    <h5><i class="bi bi-info-circle me-2"></i>Slot Information</h5>
                                                    <div class="row mb-3">
                                                        <div class="col-6">
                                                            <div class="d-flex align-items-center mb-2">
                                                                <i class="bi bi-car-front me-2 text-primary"></i>
                                                                <div>
                                                                    <small class="text-muted">Vehicle Type</small>
                                                                    <div class="fw-bold">${slot.vehicleType}</div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-6">
                                                            <div class="d-flex align-items-center mb-2">
                                                                <i class="bi bi-geo-alt me-2 text-primary"></i>
                                                                <div>
                                                                    <small class="text-muted">Location</small>
                                                                    <div class="fw-bold">${slot.location}</div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-6">
                                                            <div class="d-flex align-items-center mb-2">
                                                                <i class="bi bi-currency-dollar me-2 text-primary"></i>
                                                                <div>
                                                                    <small class="text-muted">Hourly Rate</small>
                                                                    <div class="fw-bold">$${slot.rate}/hour</div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-6">
                                                            <div class="d-flex align-items-center mb-2">
                                                                <i class="bi bi-shield-check me-2 text-primary"></i>
                                                                <div>
                                                                    <small class="text-muted">Security Level</small>
                                                                    <div class="fw-bold">High</div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="mb-3">
                                                    <h5><i class="bi bi-star me-2"></i>Features</h5>
                                                    <div class="slot-features">
                                                        <span class="specialty-badge">
                                                            <i class="bi bi-shield-fill-check me-1"></i>Secure
                                                        </span>
                                                        <span class="specialty-badge">
                                                            <i class="bi bi-camera-fill me-1"></i>CCTV Monitored
                                                        </span>
                                                        <span class="specialty-badge">
                                                            <i class="bi bi-lamp-fill me-1"></i>Well Lit
                                                        </span>
                                                        <c:if test="${slot.vehicleType == 'CAR'}">
                                                            <span class="specialty-badge">
                                                                <i class="bi bi-lightning-charge-fill me-1"></i>EV Charging
                                                            </span>
                                                        </c:if>
                                                        <span class="specialty-badge">
                                                            <i class="bi bi-droplet-fill me-1"></i>Covered
                                                        </span>
                                                        <span class="specialty-badge">
                                                            <i class="bi bi-clock-fill me-1"></i>24/7 Access
                                                        </span>
                                                    </div>
                                                </div>

                                                <div class="mb-3">
                                                    <h5><i class="bi bi-info-circle me-2"></i>Additional Information</h5>
                                                    <div class="alert alert-info mb-0">
                                                        <small>
                                                            <strong>Note:</strong> This parking slot is suitable for ${slot.vehicleType.toLowerCase()} vehicles.
                                                            The location is easily accessible with clear markings.
                                                            <c:if test="${slot.status == 'AVAILABLE'}">
                                                                You can create a reservation for this slot using the button above.
                                                            </c:if>
                                                            <c:if test="${slot.status != 'AVAILABLE'}">
                                                                This slot is currently ${slot.status.toLowerCase()} and not available for new reservations.
                                                            </c:if>
                                                        </small>
                                                    </div>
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
                                    <td><strong>${booking.totalAmount}</strong></td>
                                    <td>
                                        <c:if test="${booking.status == 'ACTIVE' || booking.status == 'UPCOMING'}">
                                            <form action="${pageContext.request.contextPath}/user-reservations" method="post">
                                                <input type="hidden" name="reservationActionType" value="edit">
                                                <input type="hidden" name="editReservationId" value=${booking.id}>
                                                <button type="submit" class="btn btn-action btn-edit">
                                                    <i class="bi bi-pencil"></i> Edit
                                                </button>
                                            </form>
                                            <form action="${pageContext.request.contextPath}/user-reservations" method="post">
                                                <input type="hidden" name="reservationActionType" value="cancel">
                                                <input type="hidden" name="cancelReservationID" value=${booking.id}>
                                                <button type="submit" class="btn btn-action btn-delete"
                                                        onclick="return confirm('Are you sure you want to cancel this booking?')">
                                                    <i class="bi bi-trash"></i> Cancel
                                                </button>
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

            <!-- Other tabs remain the same as in original code -->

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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Set reservation details when Create Reservation button is clicked
    function setReservationDetails(slotId, vehicleType, status, rate) {
        document.getElementById('reservationSlotId').value = slotId;
        document.getElementById('reservationSlotIdDisplay').value = 'Slot ' + slotId;
        document.getElementById('reservationSlotType').value = vehicleType;
        document.getElementById('reservationSlotStatus').value = status;

        // Store rate for cost calculation
        window.currentSlotRate = rate;

        // Update estimated cost when times change
        updateEstimatedCost();
    }

    // Calculate and update estimated cost
    function updateEstimatedCost() {
        const startTime = document.getElementById('startTime').value;
        const endTime = document.getElementById('endTime').value;
        const costElement = document.getElementById('estimatedCost');

        if (startTime && endTime && window.currentSlotRate) {
            const start = new Date(startTime);
            const end = new Date(endTime);
            const hours = Math.max(1, Math.ceil((end - start) / (1000 * 60 * 60))); // Minimum 1 hour
            const cost = hours * window.currentSlotRate;

            if (hours > 0) {
                costElement.innerHTML = `<strong>${cost.toFixed(2)}</strong> (${hours} hour${hours > 1 ? 's' : ''} × ${window.currentSlotRate}/hour)`;
            } else {
                costElement.innerHTML = 'Please select valid start and end times';
            }
        } else {
            costElement.innerHTML = 'Cost will be calculated based on selected time';
        }
    }

    // Add event listeners for time inputs
    document.addEventListener('DOMContentLoaded', function() {
        const startTimeInput = document.getElementById('startTime');
        const endTimeInput = document.getElementById('endTime');

        if (startTimeInput && endTimeInput) {
            startTimeInput.addEventListener('change', updateEstimatedCost);
            endTimeInput.addEventListener('change', updateEstimatedCost);

            // Set minimum start time to current time
            const now = new Date();
            const currentDateTime = now.toISOString().slice(0, 16);
            startTimeInput.min = currentDateTime;

            // Update end time minimum when start time changes
            startTimeInput.addEventListener('change', function() {
                endTimeInput.min = this.value;
                updateEstimatedCost();
            });
        }
    });

    // Form validation for reservation creation
    document.querySelector('#createReservationModal form').addEventListener('submit', function(e) {
        const startTime = document.getElementById('startTime').value;
        const endTime = document.getElementById('endTime').value;
        const vehicleNumber = document.getElementById('vehicleNumber').value.trim();
        const paymentSlip = document.getElementById('paymentSlip').files.length;

        if (!startTime || !endTime || !vehicleNumber || !paymentSlip) {
            e.preventDefault();
            alert('Please fill in all required fields and upload payment slip.');
            return false;
        }

        const start = new Date(startTime);
        const end = new Date(endTime);

        if (end <= start) {
            e.preventDefault();
            alert('End time must be after start time.');
            return false;
        }

        const now = new Date();
        if (start <= now) {
            e.preventDefault();
            alert('Start time must be in the future.');
            return false;
        }
    });
</script>
</body>
</html>