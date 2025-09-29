<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Reviews - Parking Management System</title>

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
      max-width: 1200px;
      margin: 0 auto;
      padding: 0 20px 40px;
    }

    /* Reviews Section */
    .reviews-section {
      background: white;
      border-radius: 15px;
      box-shadow: 0 5px 20px rgba(0,0,0,0.05);
      overflow: hidden;
      padding: 25px;
      margin-bottom: 25px;
    }

    .reviews-section h5 {
      color: var(--primary-color);
      font-weight: 600;
      padding-bottom: 15px;
      border-bottom: 2px solid #f1f3f5;
    }

    .review-card {
      border: 1px solid #e9ecef;
      border-radius: 10px;
      padding: 20px;
      margin-bottom: 20px;
      transition: all 0.3s ease;
    }

    .review-card:hover {
      box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    .review-card.user-review {
      border-left: 4px solid var(--secondary-color);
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
    }

    .reviewer-avatar {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: 600;
      margin-right: 15px;
    }

    .reviewer-name {
      margin: 0;
      font-weight: 600;
      color: var(--dark-text);
    }

    .review-rating {
      display: flex;
      align-items: center;
      margin-top: 5px;
    }

    .star {
      color: #ffc107;
      margin-right: 2px;
    }

    .rating-text {
      margin-left: 8px;
      font-weight: 500;
      color: #6c757d;
    }

    .review-actions {
      display: flex;
      align-items: center;
    }

    .review-date {
      color: #6c757d;
    }

    .review-content {
      margin-top: 10px;
    }

    .review-title {
      font-weight: 600;
      margin-bottom: 8px;
      color: var(--dark-text);
    }

    .review-text {
      color: #495057;
      line-height: 1.6;
    }

    /* Star Rating in Modal */
    .star-rating {
      display: flex;
      flex-direction: row-reverse;
      justify-content: center;
      gap: 5px;
      margin: 20px 0;
    }

    .star-rating input {
      display: none;
    }

    .star-rating label {
      font-size: 2rem;
      color: #ddd;
      cursor: pointer;
      transition: color 0.2s;
    }

    .star-rating input:checked ~ label,
    .star-rating label:hover,
    .star-rating label:hover ~ label {
      color: #ffc107;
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

    /* Read-only fields */
    .read-only-field {
      background-color: #f8f9fa;
      border: 1px solid #e9ecef;
      border-radius: 0.375rem;
      padding: 0.75rem;
      color: #6c757d;
    }

    /* Responsive */
    @media (max-width: 768px) {
      .page-title {
        font-size: 1.5rem;
      }

      .review-header {
        flex-direction: column;
        align-items: flex-start;
      }

      .review-actions {
        margin-top: 10px;
        flex-wrap: wrap;
        gap: 5px;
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
          <i class="bi bi-chat-square-text me-2"></i>Reviews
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

  <!-- Header with Add Review Button -->
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h4 class="mb-0">System Reviews</h4>
    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addReviewModal">
      <i class="bi bi-plus-circle me-2"></i>Add Review
    </button>
  </div>

  <!-- Current User Reviews -->
  <div class="reviews-section">
    <h5 class="mb-3">
      <i class="bi bi-person-circle me-2"></i>My Reviews
    </h5>

    <div class="reviews-container">
      <c:forEach var="review" items="${userReviews}">
        <div class="review-card user-review">
          <div class="review-header">
            <div class="reviewer-info">
              <div class="reviewer-avatar">
                  ${firstName.toUpperCase().charAt(0)}
              </div>
              <div>
                <h6 class="reviewer-name">${firstName} ${lastName}</h6>
                <div class="review-rating">
                  <c:forEach begin="1" end="5" var="star">
                    <i class="bi ${star <= review.rating ? 'bi-star-fill' : 'bi-star'} star"></i>
                  </c:forEach>
                  <span class="rating-text">${review.rating}/5</span>
                </div>
              </div>
            </div>
            <div class="review-actions">
              <small class="review-date">${review.date}</small>
              <button type="button" class="btn btn-sm btn-outline-primary ms-2"
                      data-bs-toggle="modal" data-bs-target="#editReviewModal${review.reviewId}">
                <i class="bi bi-pencil"></i> Edit
              </button>
              <form action="${pageContext.request.contextPath}/user-reviews" method="post" style="display: inline;">
                <input type="hidden" name="reviewId" value="${review.reviewId}">
                <button type="submit" name="reviewActionType" value="delete" class="btn btn-sm btn-outline-danger ms-1"
                        onclick="return confirm('Are you sure you want to delete this review?')">
                  <i class="bi bi-trash"></i> Delete
                </button>
              </form>
            </div>
          </div>
          <div class="review-content">
            <h6 class="review-title">${review.title}</h6>
            <p class="review-text">${review.content}</p>
            <c:if test="${not empty review.slotId}">
              <small class="text-muted">For Slot: ${review.slotId}</small>
            </c:if>
          </div>
        </div>
      </c:forEach>
    </div>

    <!-- Empty state for user reviews -->
    <c:if test="${empty userReviews}">
      <div class="empty-state">
        <i class="bi bi-chat-square-text"></i>
        <h4>No Reviews Yet</h4>
        <p>You haven't submitted any reviews yet. Share your experience with ParkEase!</p>
      </div>
    </c:if>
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
                <h6 class="reviewer-name">${review.firstName}</h6>
                <div class="review-rating">
                  <c:forEach begin="1" end="5" var="star">
                    <i class="bi ${star <= review.rating ? 'bi-star-fill' : 'bi-star'} star"></i>
                  </c:forEach>
                  <span class="rating-text">${review.rating}/5</span>
                </div>
              </div>
            </div>
            <small class="review-date">${review.date}</small>
          </div>
          <div class="review-content">
            <h6 class="review-title">${review.title}</h6>
            <p class="review-text">${review.content}</p>
            <c:if test="${not empty review.slotId}">
              <small class="text-muted">For Slot: ${review.slotId}</small>
            </c:if>
          </div>
        </div>
      </c:forEach>
    </div>

    <!-- Empty state for all reviews -->
    <c:if test="${empty allReviews}">
      <div class="empty-state">
        <i class="bi bi-chat-square-text"></i>
        <h4>No Reviews Available</h4>
        <p>Be the first to share your experience with ParkEase!</p>
      </div>
    </c:if>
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
            <textarea class="form-control" name="content" rows="5" placeholder="Share details of your experience with ParkEase" required></textarea>
          </div>

          <div class="mb-3">
            <label class="form-label">Select Parking Slot</label>
            <select class="form-select" name="slotId">
              <option value="">Select a parking slot</option>
              <c:forEach var="booking" items="${userBookings}">
                <c:if test="${booking.status == 'Completed'}">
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
          <button type="submit" class="btn btn-primary" name="reviewActionType" value="create">
            <i class="bi bi-check-circle me-2"></i>Submit Review
          </button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- Edit Review Modals -->
<c:forEach var="review" items="${userReviews}">
  <div class="modal fade" id="editReviewModal${review.reviewId}" tabindex="-1" aria-labelledby="editReviewModalLabel${review.reviewId}" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="editReviewModalLabel${review.reviewId}">
            <i class="bi bi-pencil-square me-2"></i>Edit Your Review
          </h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <form action="${pageContext.request.contextPath}/user-reviews" method="post">
          <div class="modal-body">
            <input type="hidden" name="reviewId" value="${review.reviewId}">

            <!-- Read-only fields -->
            <div class="mb-3">
              <label class="form-label">Review Title</label>
              <div class="read-only-field">${review.title}</div>
              <input type="hidden" name="title" value="${review.title}">
            </div>

            <div class="mb-3">
              <label class="form-label">Parking Slot</label>
              <div class="read-only-field">
                <c:choose>
                  <c:when test="${not empty review.slotId}">
                    Slot ${review.slotId}
                  </c:when>
                  <c:otherwise>
                    Not specified
                  </c:otherwise>
                </c:choose>
              </div>
              <input type="hidden" name="slotId" value="${review.slotId}">
            </div>

            <!-- Editable fields -->
            <div class="mb-4 text-center">
              <h5>Update Your Rating</h5>
              <div class="star-rating">
                <input type="radio" id="editStar5-${review.reviewId}" name="rating" value="5" ${review.rating == 5 ? 'checked' : ''}>
                <label for="editStar5-${review.reviewId}" title="5 stars"><i class="bi bi-star-fill"></i></label>

                <input type="radio" id="editStar4-${review.reviewId}" name="rating" value="4" ${review.rating == 4 ? 'checked' : ''}>
                <label for="editStar4-${review.reviewId}" title="4 stars"><i class="bi bi-star-fill"></i></label>

                <input type="radio" id="editStar3-${review.reviewId}" name="rating" value="3" ${review.rating == 3 ? 'checked' : ''}>
                <label for="editStar3-${review.reviewId}" title="3 stars"><i class="bi bi-star-fill"></i></label>

                <input type="radio" id="editStar2-${review.reviewId}" name="rating" value="2" ${review.rating == 2 ? 'checked' : ''}>
                <label for="editStar2-${review.reviewId}" title="2 stars"><i class="bi bi-star-fill"></i></label>

                <input type="radio" id="editStar1-${review.reviewId}" name="rating" value="1" ${review.rating == 1 ? 'checked' : ''}>
                <label for="editStar1-${review.reviewId}" title="1 star"><i class="bi bi-star-fill"></i></label>
              </div>
            </div>

            <div class="mb-3">
              <label class="form-label">Your Review*</label>
              <textarea class="form-control" name="content" rows="5" placeholder="Update your review content" required>${review.content}</textarea>
            </div>

            <div class="alert alert-info">
              <i class="bi bi-info-circle me-2"></i>
              <strong>Note:</strong> You can only update the star rating and review content.
              Title and parking slot cannot be changed.
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-primary" name="reviewActionType" value="edit">
              <i class="bi bi-check-circle me-2"></i>Update Review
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