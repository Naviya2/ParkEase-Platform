<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Support Tickets - Parking Management System</title>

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
        .ticket-status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: capitalize;
        }

        .status-open {
            background-color: #dbeafe;
            color: #1e40af;
        }

        .status-in-progress {
            background-color: #fef3c7;
            color: #92400e;
        }

        .status-resolved {
            background-color: #dcfce7;
            color: #15803d;
        }

        .status-closed {
            background-color: #f1f5f9;
            color: #475569;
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

        .btn-view {
            background-color: var(--secondary-color);
            color: white;
        }

        .btn-view:hover:not(:disabled) {
            background-color: #2980b9;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
        }

        .btn-update {
            background-color: var(--warning-color);
            color: white;
        }

        .btn-update:hover:not(:disabled) {
            background-color: #e67e22;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(243, 156, 18, 0.3);
        }

        .btn-close {
            background-color: var(--danger-color);
            color: white;
        }

        .btn-close:hover:not(:disabled) {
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

        /* Description Text */
        .ticket-description {
            max-width: 300px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .description-full {
            white-space: normal;
            max-width: none;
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

            .ticket-description {
                max-width: 200px;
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
                    <i class="bi bi-headset me-2"></i>Support Tickets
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

    <!-- Header with Create Ticket Button -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h4 class="mb-0">My Support Tickets</h4>
        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#createTicketModal">
            <i class="bi bi-plus-circle me-2"></i>Create New Ticket
        </button>
    </div>

    <!-- Tickets Table -->
    <div class="bookings-table">
        <div class="table-responsive">
            <table class="table">
                <thead>
                <tr>
                    <th>Ticket ID</th>
                    <th>Description</th>
                    <th>Status</th>
                    <th>Date Created</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="ticket" items="${userTickets}">
                    <tr>
                        <td><strong>${ticket.ticketId}</strong></td>
                        <td>
                            <div class="ticket-description" id="desc-${ticket.ticketId}">
                                    ${ticket.description}
                            </div>
                            <c:if test="${fn:length(ticket.description) > 100}">
                                <button class="btn btn-sm btn-link p-0 mt-1" onclick="toggleDescription('${ticket.ticketId}')">
                                    Show More
                                </button>
                            </c:if>
                        </td>
                        <td>
              <span class="ticket-status status-${ticket.status.toLowerCase().replace(' ', '-')}">
                      ${ticket.status}
              </span>
                        </td>
                        <td>${ticket.date}</td>
                        <td>
                            <button type="button" class="btn btn-action btn-view"
                                    data-bs-toggle="modal"
                                    data-bs-target="#viewTicketModal${ticket.ticketId}">
                                <i class="bi bi-eye"></i> View
                            </button>

                            <c:if test="${ticket.status == 'OPEN' || ticket.status == 'IN_PROGRESS'}">
                                <button type="button" class="btn btn-action btn-update"
                                        data-bs-toggle="modal"
                                        data-bs-target="#updateTicketModal${ticket.ticketId}">
                                    <i class="bi bi-pencil"></i> Update
                                </button>

                                <form action="${pageContext.request.contextPath}/close-ticket" method="post" style="display: inline;">
                                    <input type="hidden" name="ticketId" value="${ticket.ticketId}">
                                    <button type="submit" class="btn btn-action btn-close"
                                            onclick="return confirm('Are you sure you want to close this ticket?')">
                                        <i class="bi bi-x-circle"></i> Close
                                    </button>
                                </form>
                            </c:if>

                            <c:if test="${ticket.status == 'RESOLVED' || ticket.status == 'CLOSED'}">
                                <button class="btn btn-action btn-update" disabled>
                                    <i class="bi bi-pencil"></i> Update
                                </button>
                                <button class="btn btn-action btn-close" disabled>
                                    <i class="bi bi-x-circle"></i> Close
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
    <c:if test="${empty userTickets}">
        <div class="empty-state">
            <i class="bi bi-headset"></i>
            <h4>No Support Tickets Found</h4>
            <p>You haven't created any support tickets yet. Create your first ticket to get help!</p>
            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#createTicketModal">
                <i class="bi bi-plus-circle me-2"></i>Create New Ticket
            </button>
        </div>
    </c:if>
</div>

<!-- Create Ticket Modal -->
<div class="modal fade" id="createTicketModal" tabindex="-1" aria-labelledby="createTicketModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="createTicketModalLabel">
                    <i class="bi bi-plus-circle me-2"></i>Create New Support Ticket
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="${pageContext.request.contextPath}/create-ticket" method="post">
                <div class="modal-body">
                    <input type="hidden" name="createdUser" value="${sessionScope.user.id}">

                    <div class="mb-3">
                        <label for="ticketDescription" class="form-label">
                            <i class="bi bi-chat-text me-2"></i>Issue Description *
                        </label>
                        <textarea class="form-control" id="ticketDescription" name="description"
                                  rows="5" placeholder="Please describe the issue you're experiencing in detail..."
                                  required></textarea>
                        <div class="form-text">Provide as much detail as possible to help us resolve your issue quickly.</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">
                            <i class="bi bi-tag me-2"></i>Issue Type *
                        </label>
                        <div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="issueType" id="systemIssue" value="SYSTEM" checked>
                                <label class="form-check-label" for="systemIssue">
                                    System Error
                                </label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="issueType" id="staffIssue" value="STAFF">
                                <label class="form-check-label" for="staffIssue">
                                    Staff Related
                                </label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="issueType" id="billingIssue" value="BILLING">
                                <label class="form-check-label" for="billingIssue">
                                    Billing/Payment
                                </label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="issueType" id="otherIssue" value="OTHER">
                                <label class="form-check-label" for="otherIssue">
                                    Other
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="relatedSlot" class="form-label">
                            <i class="bi bi-p-square me-2"></i>Related Parking Slot (Optional)
                        </label>
                        <select class="form-select" id="relatedSlot" name="relatedSlot">
                            <option value="">Select a parking slot (if applicable)</option>
                            <option value="NONE">Not related to any specific slot</option>
                            <c:forEach var="booking" items="${userBookings}">
                                <option value="${booking.slotId}">Slot ${booking.slotId} - ${booking.vehicleType}</option>
                            </c:forEach>
                        </select>
                        <div class="form-text">Select a parking slot if this issue is related to a specific booking.</div>
                    </div>

                    <div class="mb-3">
                        <label for="priority" class="form-label">
                            <i class="bi bi-exclamation-triangle me-2"></i>Priority Level
                        </label>
                        <select class="form-select" id="priority" name="priority">
                            <option value="LOW">Low - General inquiry or minor issue</option>
                            <option value="MEDIUM" selected>Medium - Standard support request</option>
                            <option value="HIGH">High - Urgent issue affecting service</option>
                            <option value="CRITICAL">Critical - System down or major functionality broken</option>
                        </select>
                    </div>

                    <div class="alert alert-info">
                        <i class="bi bi-info-circle me-2"></i>
                        <strong>Note:</strong> Our support team typically responds within 24 hours.
                        For urgent issues, please call our support hotline.
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="bi bi-x-circle me-2"></i>Cancel
                    </button>
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-send me-2"></i>Submit Ticket
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- View Ticket Modals -->
<c:forEach var="ticket" items="${userTickets}">
    <div class="modal fade" id="viewTicketModal${ticket.ticketId}" tabindex="-1" aria-labelledby="viewTicketModalLabel${ticket.ticketId}" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="viewTicketModalLabel${ticket.ticketId}">
                        <i class="bi bi-ticket-detailed me-2"></i>Ticket Details - ${ticket.ticketId}
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <strong>Ticket ID:</strong> ${ticket.ticketId}
                        </div>
                        <div class="col-md-6">
                            <strong>Status:</strong>
                            <span class="ticket-status status-${ticket.status.toLowerCase().replace(' ', '-')}">
                                    ${ticket.status}
                            </span>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <strong>Created By:</strong> ${user.firstName} ${user.lastName}
                        </div>
                        <div class="col-md-6">
                            <strong>Date Created:</strong> ${ticket.date}
                        </div>
                    </div>
                    <div class="mb-3">
                        <strong>Description:</strong>
                        <div class="card mt-2">
                            <div class="card-body">
                                <p class="card-text">${ticket.description}</p>
                            </div>
                        </div>
                    </div>

                    <!-- Response Section (Would be populated from backend) -->
                    <div class="mb-3">
                        <strong>Support Response:</strong>
                        <div class="card mt-2">
                            <div class="card-body">
                                <c:if test="${ticket.status == 'OPEN'}">
                                    <p class="card-text text-muted">No response yet. Our team will respond shortly.</p>
                                </c:if>
                                <c:if test="${ticket.status == 'IN_PROGRESS'}">
                                    <p class="card-text text-muted">Your ticket is being reviewed by our support team.</p>
                                </c:if>
                                <c:if test="${ticket.status == 'RESOLVED' || ticket.status == 'CLOSED'}">
                                    <p class="card-text">
                                        Thank you for reporting this issue. The problem has been resolved.
                                        If you're still experiencing issues, please create a new ticket.
                                    </p>
                                    <small class="text-muted">Resolved by Support Team</small>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <c:if test="${ticket.status == 'OPEN' || ticket.status == 'IN_PROGRESS'}">
                        <form action="${pageContext.request.contextPath}/close-ticket" method="post" style="display: inline;">
                            <input type="hidden" name="ticketId" value="${ticket.ticketId}">
                            <button type="submit" class="btn btn-danger"
                                    onclick="return confirm('Are you sure you want to close this ticket?')">
                                <i class="bi bi-x-circle me-2"></i>Close Ticket
                            </button>
                        </form>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</c:forEach>

<!-- Update Ticket Modals -->
<c:forEach var="ticket" items="${userTickets}">
    <div class="modal fade" id="updateTicketModal${ticket.ticketId}" tabindex="-1" aria-labelledby="updateTicketModalLabel${ticket.ticketId}" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="updateTicketModalLabel${ticket.ticketId}">
                        <i class="bi bi-pencil-square me-2"></i>Update Ticket - ${ticket.ticketId}
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="${pageContext.request.contextPath}/update-ticket" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="ticketId" value="${ticket.ticketId}">

                        <div class="mb-3">
                            <label for="updateDescription${ticket.ticketId}" class="form-label">
                                Additional Information
                            </label>
                            <textarea class="form-control" id="updateDescription${ticket.ticketId}"
                                      name="additionalInfo" rows="4"
                                      placeholder="Add any additional information or updates about this issue..."></textarea>
                            <div class="form-text">Provide any new information that might help resolve your issue.</div>
                        </div>

                        <div class="alert alert-warning">
                            <i class="bi bi-exclamation-triangle me-2"></i>
                            <strong>Note:</strong> Adding updates will reopen the ticket if it was closed and
                            notify our support team about the new information.
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="bi bi-x-circle me-2"></i>Cancel
                        </button>
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-check-circle me-2"></i>Update Ticket
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</c:forEach>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Function to toggle description visibility
    function toggleDescription(ticketId) {
        const descElement = document.getElementById('desc-' + ticketId);
        const button = descElement.nextElementSibling;

        if (descElement.classList.contains('description-full')) {
            descElement.classList.remove('description-full');
            descElement.style.whiteSpace = 'nowrap';
            descElement.style.overflow = 'hidden';
            descElement.style.textOverflow = 'ellipsis';
            button.textContent = 'Show More';
        } else {
            descElement.classList.add('description-full');
            descElement.style.whiteSpace = 'normal';
            descElement.style.overflow = 'visible';
            descElement.style.textOverflow = 'clip';
            button.textContent = 'Show Less';
        }
    }

    // Auto-expand descriptions that are initially truncated
    document.addEventListener('DOMContentLoaded', function() {
        const descriptions = document.querySelectorAll('.ticket-description');
        descriptions.forEach(desc => {
            if (desc.scrollWidth > desc.clientWidth) {
                const ticketId = desc.id.replace('desc-', '');
                const button = desc.nextElementSibling;
                if (button && button.tagName === 'BUTTON') {
                    button.style.display = 'inline';
                }
            }
        });
    });
</script>
</body>
</html>