<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Reviews Management - ParkEase Admin</title>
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

        .rating-display {
            display: flex;
            gap: 3px;
            align-items: center;
        }

        .rating-star {
            color: #ffc107;
            font-size: 0.9rem;
        }

        .rating-text {
            margin-left: 8px;
            font-weight: 600;
            color: var(--dark-text);
            font-size: 0.9rem;
        }

        .review-content {
            max-width: 300px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .review-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            border: 2px solid #e9ecef;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .review-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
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
            gap: 10px;
        }

        .reviewer-avatar {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            color: white;
            font-size: 0.9rem;
        }

        .review-title {
            font-weight: 600;
            color: var(--dark-text);
            margin-bottom: 8px;
        }

        .review-text {
            color: #495057;
            line-height: 1.5;
        }

        .review-meta {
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
            .review-header {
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
                <a class="nav-link active" href="${pageContext.request.contextPath}/admin/reviews">
                    <i class="bi bi-star me-2"></i>Reviews
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/tickets">
                    <i class="bi bi-ticket me-2"></i>Support Tickets
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/admin/notifications">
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
                <h3 class="mb-0">User Reviews Management</h3>
            </div>
            <div class="d-flex gap-2">
                <select class="form-select" style="width: auto;" onchange="filterReviews(this.value)">
                    <option value="">All Ratings</option>
                    <option value="5">5 Stars</option>
                    <option value="4">4 Stars</option>
                    <option value="3">3 Stars</option>
                    <option value="2">2 Stars</option>
                    <option value="1">1 Star</option>
                </select>
            </div>
        </div>

        <!-- Reviews Statistics -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="admin-card text-center">
                    <h4 class="text-warning">${totalReviews}</h4>
                    <p class="mb-0">Total Reviews</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="admin-card text-center">
                    <h4 class="text-success">${averageRating}</h4>
                    <p class="mb-0">Average Rating</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="admin-card text-center">
                    <h4 class="text-primary">${fiveStarReviews}</h4>
                    <p class="mb-0">5-Star Reviews</p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="admin-card text-center">
                    <h4 class="text-info">${reviewsThisMonth}</h4>
                    <p class="mb-0">This Month</p>
                </div>
            </div>
        </div>

        <!-- Reviews Grid View -->
        <div class="row mb-4">
            <c:forEach var="review" items="${allReviews}">
                <div class="col-md-6 col-lg-4">
                    <div class="review-card">
                        <div class="review-header">
                            <div class="reviewer-info">
                                <div class="reviewer-avatar">
                                        ${review.reviewCreatedUser.charAt(0).toUpperCase()}
                                </div>
                                <div>
                                    <div class="reviewer-name">${review.reviewCreatedUser}</div>
                                    <div class="rating-display">
                                        <c:forEach begin="1" end="5" var="i">
                                            <i class="bi ${i <= review.rating ? 'bi-star-fill' : 'bi-star'} rating-star"></i>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>
                            <div class="review-meta">
                                <fmt:formatDate value="${review.date}" pattern="MMM dd, yyyy"/>
                            </div>
                        </div>
                        <div class="review-title">${review.reviewTitle}</div>
                        <p class="review-text">${review.reviewContent.length() > 100 ? review.reviewContent.substring(0, 100).concat('...') : review.reviewContent}</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <small class="text-muted">#${review.reviewId}</small>
                            <div>
                                <button class="btn btn-action btn-view" onclick="viewReview('${review.reviewId}', '${review.reviewTitle}', '${review.reviewContent}', '${review.reviewCreatedUser}', '${review.rating}', '${review.date}')">
                                    <i class="bi bi-eye"></i>
                                </button>
                                <a href="${pageContext.request.contextPath}/admin/delete-review?reviewId=${review.reviewId}" class="btn btn-action btn-delete"
                                   onclick="return confirm('Are you sure you want to delete this review?')">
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
                        <th>Review ID</th>
                        <th>User</th>
                        <th>Title</th>
                        <th>Rating</th>
                        <th>Date</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="review" items="${allReviews}">
                        <tr>
                            <td><strong>#${review.reviewId}</strong></td>
                            <td>${review.reviewCreatedUser}</td>
                            <td>${review.reviewTitle}</td>
                            <td>
                                <div class="rating-display">
                                    <c:forEach begin="1" end="5" var="i">
                                        <i class="bi ${i <= review.rating ? 'bi-star-fill' : 'bi-star'} rating-star"></i>
                                    </c:forEach>
                                    <span class="rating-text">${review.rating}/5</span>
                                </div>
                            </td>
                            <td><fmt:formatDate value="${review.date}" pattern="yyyy-MM-dd"/></td>
                            <td>
                                <button class="btn btn-action btn-view" onclick="viewReview('${review.reviewId}', '${review.reviewTitle}', '${review.reviewContent}', '${review.reviewCreatedUser}', '${review.rating}', '${review.date}')">
                                    <i class="bi bi-eye"></i>
                                </button>
                                <a href="${pageContext.request.contextPath}/admin/delete-review?reviewId=${review.reviewId}" class="btn btn-action btn-delete"
                                   onclick="return confirm('Are you sure you want to delete this review?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <c:if test="${empty allReviews}">
            <div class="empty-state">
                <i class="bi bi-star"></i>
                <h4>No Reviews Found</h4>
                <p>No user reviews available at the moment.</p>
            </div>
        </c:if>
    </div>
</div>

<!-- View Review Modal -->
<div class="modal fade" id="viewReviewModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Review Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="row mb-3">
                    <div class="col-md-6">
                        <strong>Review ID:</strong> <span id="reviewId"></span>
                    </div>
                    <div class="col-md-6">
                        <strong>User:</strong> <span id="reviewUser"></span>
                    </div>
                </div>
                <div class="row mb-3">
                    <div class="col-md-6">
                        <strong>Rating:</strong> <span id="reviewRating"></span>
                    </div>
                    <div class="col-md-6">
                        <strong>Date:</strong> <span id="reviewDate"></span>
                    </div>
                </div>
                <div class="mb-3">
                    <strong>Title:</strong>
                    <p id="reviewTitle" class="mt-2 fw-semibold"></p>
                </div>
                <div class="mb-3">
                    <strong>Review Content:</strong>
                    <div class="card mt-2">
                        <div class="card-body">
                            <p id="reviewContent" class="card-text"></p>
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
    function viewReview(reviewId, title, content, user, rating, date) {
        document.getElementById('reviewId').textContent = '#' + reviewId;
        document.getElementById('reviewUser').textContent = user;
        document.getElementById('reviewTitle').textContent = title;
        document.getElementById('reviewContent').textContent = content;

        // Create rating stars
        let ratingHtml = '';
        for (let i = 1; i <= 5; i++) {
            ratingHtml += '<i class="bi ' + (i <= rating ? 'bi-star-fill' : 'bi-star') + ' rating-star"></i>';
        }
        ratingHtml += '<span class="rating-text ms-2">' + rating + '/5</span>';
        document.getElementById('reviewRating').innerHTML = ratingHtml;

        document.getElementById('reviewDate').textContent = new Date(date).toLocaleDateString('en-US', {
            year: 'numeric',
            month: 'long',
            day: 'numeric'
        });

        new bootstrap.Modal(document.getElementById('viewReviewModal')).show();
    }

    function filterReviews(rating) {
        // This would filter reviews by rating
        console.log('Filter reviews by rating:', rating);
        // You would typically make an AJAX call or form submission here
        if (rating) {
            window.location.href = '${pageContext.request.contextPath}/admin/reviews?rating=' + rating;
        } else {
            window.location.href = '${pageContext.request.contextPath}/admin/reviews';
        }
    }
</script>
</body>
</html>