# 🅿️ ParkEase - Automated Parking Reservation & Management System

[![Java](https://img.shields.io/badge/Java-21%20LTS-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://www.oracle.com/java/)
[![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-10%20(Servlet%206.1)-F39C12?style=for-the-badge&logo=eclipseide&logoColor=white)](https://jakarta.ee/)
[![Apache Tomcat](https://img.shields.io/badge/Apache%20Tomcat-10.1+-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)](https://tomcat.apache.org/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)](https://getbootstrap.com/)
[![Maven](https://img.shields.io/badge/Maven-3.9+-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)](https://maven.apache.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

**ParkEase** is an enterprise-grade, web-based automated parking reservation and management platform built on **Jakarta EE (Servlet 6.1 / JSP / JSTL)** and **MySQL**. It bridges the gap between drivers seeking hassle-free parking and facility operators managing complex parking real estate.

The platform features automated time-based slot allocation and release algorithms, proof-of-payment receipt verification, role-based administrative dashboards, real-time analytics, user support ticketing, ratings/reviews, and an instant notification engine.

---

## 📑 Table of Contents

- [Core Features](#-core-features)
  - [Driver / User Portal](#-driver--user-portal)
  - [Administrative Back-Office](#-administrative-back-office)
  - [Smart Automation Engine](#-smart-automation-engine)
- [System Architecture & Design Patterns](#-system-architecture--design-patterns)
- [Role-Based Access Control (RBAC)](#-role-based-access-control-rbac)
- [Technology Stack](#-technology-stack)
- [Database Architecture & Schema](#-database-architecture--schema)
- [Project Directory Structure](#-project-directory-structure)
- [Prerequisites](#-prerequisites)
- [Installation & Local Setup](#-installation--local-setup)
- [Servlet URL Routing Reference](#-servlet-url-routing-reference)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🌟 Core Features

### 🚗 Driver / User Portal
- **Interactive Slot Discovery:** Filter and search real-time available slots by vehicle type (`CAR`, `BIKE`, `TRUCK`, `VAN`), hourly rates, and floor zones.
- **Dynamic Cost Calculation:** Calculates parking fees automatically down to the minute based on reservation start/end times and slot rates.
- **Slip / Receipt Upload:** Upload proof-of-payment receipts (JPEG, PNG, PDF) directly during booking via multipart file streams.
- **Reservation Management:** View active, pending, and past bookings; update reservation time windows or cancel reservations with immediate slot release.
- **Payment History & Receipt Preview:** Complete audit trail of past payments with status indicators (`Pending`, `Approved`, `Rejected`, `Refunded`) and inline receipt viewing.
- **Support Ticketing System:** Submit incident tickets (e.g., slot obstructions, payment queries) with priority tags (`LOW`, `MEDIUM`, `HIGH`) and track administrative replies.
- **Rating & Feedback:** Leave 1-to-5 star reviews and written experiences on completed parking sessions; edit or delete user-authored reviews.
- **Real-Time Notification Inbox:** Instant alerts for reservation confirmations, payment approvals, and support ticket answers with read/unread statuses.

### 🏢 Administrative Back-Office
- **Executive Analytics Dashboard:** High-level metrics tracking total users, total reservations, active sessions, and cumulative revenue.
- **Parking Slot Management:** Add, edit, or decommission parking slots, modify pricing models, and monitor real-time capacity statistics.
- **Reservation Oversight:** Search and filter bookings by reservation ID or status (`On Payment Verification`, `Active`, `Completed`, `Cancelled`); manually create reservations on behalf of drivers.
- **Financial & Payment Verification:** Review customer payment slips in high resolution, approve/reject payment submissions, issue refunds, and track financial aggregates.
- **User & Staff Administration:** Create, update, or deactivate customer accounts and manage administrative staff roles across departments.
- **Customer Helpdesk / Ticket Resolution:** Review open support tickets, draft administrative responses, and transition tickets from `OPEN` to `RESOLVED` or `CLOSED`.
- **System-Wide Broadcast Notifications:** Dispatch system alerts and maintenance announcements targeted either to all users or specific customer IDs.
- **Public Feedback Moderation:** View feedback analytics including average customer satisfaction ratings, 5-star distribution, and individual customer reviews.

### ⚙️ Smart Automation Engine
- **Automated Slot Release & Status Updater (`slotStatusUpdater`):**
  - Evaluates active booking time intervals against the server's real-time clock.
  - Automatically transitions slot statuses:
    - Sets slot to `OCCUPIED` when the current time enters the reserved slot window.
    - Sets slot back to `AVAILABLE` and marks booking as `Completed` once the expiration threshold passes or if prior reservations expire.
  - Seamlessly triggers during dashboard interactions without requiring manual operator intervention.

---

## 📐 System Architecture & Design Patterns

The platform adheres to industry-standard architectural best practices:

```
┌────────────────────────────────────────────────────────┐
│                   Presentation Layer                   │
│   JSP Pages (JSTL 3.0 / Bootstrap 5.3 / FontAwesome)   │
└───────────────────────────▲────────────────────────────┘
                            │ (HTTP / Multipart Request)
┌───────────────────────────▼────────────────────────────┐
│                    Controller Layer                    │
│   Jakarta EE Servlets (@WebServlet / @MultipartConfig) │
└───────────────────────────▲────────────────────────────┘
                            │ (Model Binding & Orchestration)
┌───────────────────────────▼────────────────────────────┐
│                  Business Logic & DAO                  │
│   Database Handlers (PreparedStatements / Transactions)│
└───────────────────────────▲────────────────────────────┘
                            │ (JDBC Connection)
┌───────────────────────────▼────────────────────────────┐
│               Data Access / Database Layer             │
│       Database Singleton (MySQL Connector/J 8.0)       │
│           MySQL Database (automated_parking...)        │
└────────────────────────────────────────────────────────┘
```

- **Model-View-Controller (MVC):** Strict separation of presentation (`.jsp`), business and request orchestration (`servlets`), and domain entities (`models`).
- **Data Access Object (DAO) / Handler Pattern:** Encapsulated SQL logic in dedicated database handlers (`ParkingSlotHandler`, `ReservationHandler`, `PaymentHandler`, etc.) preventing SQL leaks into controllers.
- **Database Connection Singleton:** Thread-safe, centralized JDBC driver initialization via `Database.getInstance().getConnection()`.
- **Streaming Binary BLOB Handling:** Direct streaming of receipt files (`InputStream` / `Blob`) between client browsers and the MySQL database avoiding filesystem storage overhead.

---

## 🔐 Role-Based Access Control (RBAC)

ParkEase enforces granular access controls across four specialized administrative roles and a standard customer user role:

| Module / Route | System Administrator | Parking Area Supervisor | Finance Officer | Customer Support Executive | Standard User |
|:---|:---:|:---:|:---:|:---:|:---:|
| **Public Landing Page** (`/`) | ✅ | ✅ | ✅ | ✅ | ✅ |
| **User Dashboard & Booking** (`/user-dashboard`) | ❌ | ❌ | ❌ | ❌ | ✅ |
| **User Payments & Reservations** | ❌ | ❌ | ❌ | ❌ | ✅ |
| **Admin Overview Metrics** (`/admin-dashboard`) | ✅ | ✅ | ✅ | ✅ | ❌ |
| **Slot Management** (`/admin/parking-slots`) | ✅ | ✅ | ❌ | ❌ | ❌ |
| **Booking Management** (`/admin/reservations`) | ✅ | ✅ | ❌ | ❌ | ❌ |
| **User Directory** (`/admin/users`) | ✅ | ✅ | ❌ | ❌ | ❌ |
| **Payment Verification** (`/admin/payments`) | ✅ | ❌ | ✅ | ❌ | ❌ |
| **Support Helpdesk** (`/admin/support`) | ✅ | ❌ | ❌ | ✅ | ❌ |
| **System Notifications** (`/admin/notifications`) | ✅ | ❌ | ❌ | ❌ | ❌ |
| **Staff & Admin Management** (`/admin/admins`) | ✅ | ❌ | ❌ | ❌ | ❌ |
| **Review & Ratings Oversight** (`/admin/reviews`)| ✅ | ✅ | ❌ | ❌ | ❌ |

---

## 💻 Technology Stack

### Backend
- **Language:** Java 21 LTS (`source: 21`, `target: 21`)
- **Web Specification:** Jakarta EE 10 / Jakarta Servlet API 6.1.0
- **Templating:** Jakarta Standard Tag Library (JSTL) 3.0.0 (API) / 3.0.1 (GlassFish Implementation)
- **Database Driver:** MySQL Connector/J 8.0.33
- **Testing:** JUnit Jupiter 5.11.0

### Frontend
- **Markup & Layout:** HTML5, CSS3, JSP
- **CSS Framework:** Bootstrap 5.3.0
- **Icons & Typography:** Bootstrap Icons 1.11+, FontAwesome 6.4.0, Google Fonts (Inter)
- **Scripting:** Vanilla JavaScript (ES6+), Bootstrap Bundle

### DevOps & Build Tools
- **Build Tool:** Apache Maven 3.9+ (includes `mvnw` wrapper)
- **Packaging:** Java Web Archive (`WAR` 3.4.0)
- **Servlet Container:** Apache Tomcat 10.1+ / 11.0+ or Eclipse GlassFish 7+

> [!IMPORTANT]
> Because ParkEase uses **Jakarta EE 10** (`jakarta.servlet.*`), you **must** deploy on **Apache Tomcat 10.1+** or compatible containers. Legacy Tomcat 9 and older (`javax.servlet.*`) are **not** supported.

---

## 🗄️ Database Architecture & Schema

The relational schema is configured under the database name `automated_parking_management_system`.

### Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    users ||--o{ booking : "places"
    users ||--o{ payment : "submits"
    users ||--o{ notification : "receives"
    users ||--o{ feedback : "writes"
    users ||--o{ supportticket : "files"
    parkingslot ||--o{ booking : "allocated_to"
    parkingslot ||--o{ feedback : "reviewed_in"
    parkingslot ||--o{ supportticket : "referenced_in"
    booking ||--o| payment : "paid_for"

    users {
        varchar userId PK "USR-XXXXXXXX"
        varchar firstName "First Name"
        varchar lastName "Last Name"
        varchar email "Unique Email"
        varchar password "Hashed Password"
        varchar contactNumber "Phone Number"
        date regDate "Registration Date"
    }

    admins {
        varchar adminId PK "ADM-XXXXXXXX"
        varchar firstName "First Name"
        varchar lastName "Last Name"
        varchar email "Unique Email"
        varchar password "Password"
        varchar contactNumber "Phone Number"
        varchar role "Admin Role"
        date regDate "Registration Date"
    }

    parkingslot {
        varchar slotId PK "e.g. A-01"
        varchar vehicleType "CAR, BIKE, TRUCK, VAN"
        decimal rate "Hourly Rate"
        varchar slotLocation "Zone / Floor"
        varchar status "AVAILABLE, OCCUPIED, etc."
    }

    booking {
        varchar bookingID PK "RSV-XXXXXXXX"
        varchar userId FK "Reference to users"
        varchar slotId FK "Reference to parkingslot"
        date reservationDate "Booking Date"
        time startTime "Start Time"
        time endTime "End Time"
        varchar vehicleType "Vehicle Type"
        varchar vehicleNumber "Plate Number"
        decimal cost "Calculated Total Cost"
        varchar status "Active, Completed, etc."
    }

    payment {
        varchar paymentId PK "Payment - XXXXXXXX"
        varchar userId FK "Reference to users"
        varchar bookingId FK "Reference to booking"
        longblob receipt "Slip binary data"
        varchar receiptMIMEType "File MIME Type"
        date date "Payment Date"
        time time "Payment Time"
        decimal amount "Paid Amount"
        varchar status "Pending, Approved, etc."
    }

    notification {
        varchar notificationID PK "Notify - XXXXXXXX"
        varchar userID FK "users.userId or ALL"
        text message "Notification text"
        date date "Sent Date"
        varchar type "Notification Category"
        varchar status "unread or read"
    }

    feedback {
        varchar feedbackId PK "Review - XXXXXXXX"
        varchar submittedUser FK "Reference to users"
        varchar slotId FK "Reference to parkingslot"
        varchar feedbackTitle "Review Title"
        text description "Feedback Content"
        date submittedDate "Submission Date"
        int rating "1 to 5 Stars"
    }

    supportticket {
        varchar ticketID PK "Ticket - XXXXXXXX"
        varchar createdUser FK "Reference to users"
        varchar relatedSlotId FK "Reference to parkingslot"
        varchar issueType "Category"
        varchar status "OPEN, RESOLVED, etc."
        varchar priority "LOW, MEDIUM, HIGH"
        text description "Issue Description"
        text response "Staff Resolution Reply"
        date date "Created Date"
    }
```

#### Visual Relational Schema (Text Fallback)

```text
 ┌─────────────────────────┐           1:N           ┌─────────────────────────┐
 │          users          │────────────────────────<│         booking         │
 │─────────────────────────│                         │─────────────────────────│
 │ PK  userId              │                         │ PK  bookingID           │
 │     firstName           │                         │ FK  userId              │
 │     lastName            │                         │ FK  slotId              │
 │     email (UNIQUE)      │                         │     reservationDate     │
 │     password            │                         │     startTime / endTime │
 │     contactNumber       │                         │     cost / status       │
 │     regDate             │                         └────────────┬────────────┘
 └────────────┬────────────┘                                      │
              │                                                   │ 1:1
              │ 1:N                                               ▼
              ├─────────────────> [ payment ] <───────────────────┘
              │                   ├─ PK  paymentId
              │                   ├─ FK  userId
              │                   ├─ FK  bookingId
              │                   ├─     receipt (BLOB) & MIME
              │                   └─     amount, status, date, time
              │
              │ 1:N
              ├─────────────────> [ notification ]
              │                   ├─ PK  notificationID
              │                   ├─ FK  userID ("ALL" or user ID)
              │                   └─     message, type, status, date
              │
              │ 1:N
              ├─────────────────> [ feedback ]
              │                   ├─ PK  feedbackId
              │                   ├─ FK  submittedUser
              │                   ├─ FK  slotId
              │                   └─     rating (1-5), description, date
              │
              │ 1:N
              └─────────────────> [ supportticket ]
                                  ├─ PK  ticketID
                                  ├─ FK  createdUser
                                  ├─ FK  relatedSlotId
                                  └─     issueType, priority, status, response

 ┌─────────────────────────┐           1:N
 │       parkingslot       │────────────────────────< [ booking ]
 │─────────────────────────│
 │ PK  slotId              │
 │     vehicleType         │
 │     rate                │
 │     slotLocation        │
 │     status              │
 └─────────────────────────┘

 ┌─────────────────────────┐
 │         admins          │  (Role-Based Staff Directory:
 │─────────────────────────│   Super Admin, Finance, Support, Supervisor)
 │ PK  adminId             │
 │     email / password    │
 │     role, contact, date │
 └─────────────────────────┘
```

### Table Specifications

1. **`users`**: Customer credentials and profiles (`userId`, `firstName`, `lastName`, `email`, `password`, `contactNumber`, `regDate`).
2. **`admins`**: Administrative staff credentials and department designations (`adminId`, `firstName`, `lastName`, `email`, `password`, `contactNumber`, `role`, `regDate`).
3. **`parkingslot`**: Parking space inventory (`slotId`, `vehicleType`, `rate`, `slotLocation`, `status`).
4. **`booking`**: Parking reservation records (`bookingID`, `userId`, `slotId`, `reservationDate`, `startTime`, `endTime`, `vehicleType`, `vehicleNumber`, `cost`, `status`).
5. **`payment`**: Proof-of-payment receipts and audit logs (`paymentId`, `userId`, `receipt` [BLOB], `receiptMIMEType`, `bookingId`, `date`, `time`, `amount`, `status`).
6. **`notification`**: User notices and broadcast alerts (`notificationID`, `userID`, `message`, `date`, `type`, `status`).
7. **`feedback`**: Customer reviews and satisfaction ratings (`feedbackId`, `feedbackTitle`, `submittedUser`, `slotId`, `description`, `submittedDate`, `rating`).
8. **`supportticket`**: Customer assistance tickets and resolution transcripts (`ticketID`, `createdUser`, `description`, `date`, `issueType`, `relatedSlotId`, `status`, `priority`, `response`).

---

## 📂 Project Directory Structure

```text
ParkEase-Platform/
├── .mvn/wrapper/                  # Maven wrapper binaries and configuration
├── src/
│   └── main/
│       ├── java/org/example/automatedparkingreservationandmanagementsystem/
│       │   ├── DatabaseHandlers/  # DAO / Business logic & JDBC query handlers
│       │   │   ├── AdminDashboardHandler.java
│       │   │   ├── AdminManagementHandler.java
│       │   │   ├── AdminUserManagementHandler.java
│       │   │   ├── Database.java              # Database Singleton connection pool
│       │   │   ├── LoginHandler.java
│       │   │   ├── NotificationHandler.java
│       │   │   ├── ParkingSlotHandler.java    # Slot CRUD & automated release logic
│       │   │   ├── PaymentHandler.java
│       │   │   ├── RegistrationHandler.java
│       │   │   ├── ReservationHandler.java
│       │   │   ├── ReviewHandler.java
│       │   │   └── SupportTicketsHandler.java
│       │   ├── models/            # Entity POJOs with UUID generators
│       │   │   ├── Admin.java
│       │   │   ├── Notification.java
│       │   │   ├── ParkingSlot.java
│       │   │   ├── Payment.java
│       │   │   ├── Reservation.java
│       │   │   ├── Review.java
│       │   │   ├── SupportTicket.java
│       │   │   └── User.java
│       │   └── servlets/          # Jakarta @WebServlet controllers
│       │       ├── AdminDashboardServlet.java
│       │       ├── AdminLoginServlet.java
│       │       ├── AdminManagementServlet.java
│       │       ├── AdminNotificationServlet.java
│       │       ├── AdminPaymentsServlet.java
│       │       ├── AdminReservationsServlet.java
│       │       ├── AdminReviewsServlet.java
│       │       ├── AdminSupportServlet.java
│       │       ├── AdminUsersServlet.java
│       │       ├── ParkingSlotManagementServlet.java
│       │       ├── UserDashboardServlet.java
│       │       ├── UserLoginServlet.java
│       │       ├── UserNotificationsServlet.java
│       │       ├── UserPaymentsServlet.java
│       │       ├── UserReservationsServlet.java
│       │       ├── UserReviewsServlet.java
│       │       ├── UserSignupServlet.java
│       │       ├── UserSupportServlet.java
│       │       └── ViewReceiptServlet.java
│       └── webapp/                # Presentation tier (JSP) & assets
│           ├── WEB-INF/
│           │   └── web.xml        # Jakarta Web App 6.0 descriptor
│           ├── AdminDashboard.jsp
│           ├── AdminLogin.jsp
│           ├── AdminManagement.jsp
│           ├── AdminNotifications.jsp
│           ├── AdminParkingSlotManagement.jsp
│           ├── AdminPayments.jsp
│           ├── AdminReservations.jsp
│           ├── AdminReviews.jsp
│           ├── AdminSupport.jsp
│           ├── AdminUserManagement.jsp
│           ├── index.jsp          # Landing page
│           ├── UserDashboard.jsp
│           ├── UserLogin.jsp
│           ├── UserNotifications.jsp
│           ├── UserPayments.jsp
│           ├── UserReservations.jsp
│           ├── UserReviews.jsp
│           ├── UserSignup.jsp
│           └── UserSupport.jsp
├── database.sql                   # Complete MySQL DDL schema and seed data
├── mvnw / mvnw.cmd                # Maven Wrapper shell scripts
├── pom.xml                        # Maven dependencies & build configuration
└── README.md                      # Project documentation
```

---

## ⚙️ Prerequisites

Before setting up the project, ensure you have the following installed:

1. **Java Development Kit (JDK):** Version 21 LTS or newer.
   - Verify: `java -version`
2. **Apache Maven:** Version 3.9+ (or use the repository's `./mvnw` / `mvnw.cmd`).
   - Verify: `mvn -version`
3. **Database Server:** MySQL 8.0+ or MariaDB 10.4+ (e.g., standalone MySQL, XAMPP, or WampServer).
4. **Servlet Container:** Apache Tomcat 10.1.x or 11.0.x.

---

## 🚀 Installation & Local Setup

### Step 1: Clone the Repository
```bash
git clone https://github.com/Naviya2/ParkEase-Platform.git
cd ParkEase-Platform
```

### Step 2: Database Initialization
1. Start your local MySQL server (via MySQL CLI, MySQL Workbench, or XAMPP).
2. Execute the provided [`database.sql`](file:///d:/Github%20Projects/ParkEase-Platform/database.sql) script:

```bash
# Using MySQL CLI
mysql -u root -p < database.sql
```
*Alternatively, open [database.sql](file:///d:/Github%20Projects/ParkEase-Platform/database.sql) in **phpMyAdmin** or **MySQL Workbench** and execute all queries.*

### Step 3: Configure Database Credentials
Open `src/main/java/org/example/automatedparkingreservationandmanagementsystem/DatabaseHandlers/Database.java` and adjust credentials if your MySQL password or port differs:

```java
private static final String URL = "jdbc:mysql://localhost:3306/automated_parking_management_system";
private static final String USER = "root";
private static final String PASSWORD = ""; // Set your MySQL password here
```

### Step 4: Build the Application
Use Maven or the Maven Wrapper to build the deployable `.war` archive:

```bash
# Windows
.\mvnw.cmd clean package

# Linux / macOS
./mvnw clean package
```

Upon successful compilation, the WAR file will be generated at:
```
target/AutomatedParkingReservationAndManagementSystem-1.0-SNAPSHOT.war
```

### Step 5: Deploy to Apache Tomcat

#### Option A: Running in IntelliJ IDEA / Eclipse
1. Open the project as a Maven project.
2. Add a new **Tomcat Server (Local)** Run/Debug Configuration.
3. Select **Tomcat 10.1+** installation directory.
4. In the **Deployment** tab, add artifact: `AutomatedParkingReservationAndManagementSystem:war exploded`.
5. Set the Application Context to `/` or `/ParkEase`.
6. Click **Run**.

#### Option B: Standalone Apache Tomcat 10.1+
1. Copy the generated WAR file into your Tomcat `webapps/` folder:
   ```bash
   cp target/AutomatedParkingReservationAndManagementSystem-1.0-SNAPSHOT.war /path/to/tomcat/webapps/parkease.war
   ```
2. Start Tomcat:
   ```bash
   # Windows
   /path/to/tomcat/bin/startup.bat

   # Linux / macOS
   /path/to/tomcat/bin/startup.sh
   ```
3. Open your browser and navigate to:
   ```
   http://localhost:8080/parkease/
   ```

---

## 🗺️ Servlet URL Routing Reference

| URL Pattern | Servlet Class | Supported HTTP Methods | Functionality |
|:---|:---|:---:|:---|
| `/` | `index.jsp` | `GET` | Public landing page, platform overview, features, and call-to-action |
| `/user-signup` | `UserSignupServlet` | `GET`, `POST` | Customer registration with validation |
| `/user-login` | `UserLoginServlet` | `GET`, `POST` | Customer authentication & session creation |
| `/user-dashboard` | `UserDashboardServlet` | `GET`, `POST` | Slot browsing, real-time filtering, automated reservation & payment upload |
| `/user-reservations` | `UserReservationsServlet` | `GET`, `POST` | View active bookings, modify reservation slots/times, cancel bookings |
| `/user-payments` | `UserPaymentsServlet` | `GET`, `POST` | View past transaction records, delete cancelled payments |
| `/user-notifications` | `UserNotificationsServlet` | `GET`, `POST` | Notification center; mark as read or delete alerts |
| `/user-reviews` | `UserReviewsServlet` | `GET`, `POST` | Submit star ratings & comments for completed slots; edit/delete reviews |
| `/user-support` | `UserSupportServlet` | `GET`, `POST` | Open new support tickets, add updates, delete tickets |
| `/admin-login` | `AdminLoginServlet` | `GET`, `POST` | Administrative staff authentication with role verification |
| `/admin-dashboard` | `AdminDashboardServlet` | `GET` | Executive dashboard; overview statistics and recent user registrations |
| `/admin/parking-slots` | `ParkingSlotManagementServlet` | `GET`, `POST` | Slot inventory CRUD operations, capacity stats |
| `/admin/reservations` | `AdminReservationsServlet` | `GET`, `POST` | Reservation lookup, manual booking creation, status modification |
| `/admin/payments` | `AdminPaymentsServlet` | `GET`, `POST` | Audit submitted payment slips, approve/reject/refund payments |
| `/admin/users` | `AdminUsersServlet` | `GET`, `POST` | Customer user account management (create, edit, delete, search) |
| `/admin/admins` | `AdminManagementServlet` | `GET`, `POST` | Admin staff credentials and role assignments |
| `/admin/support` | `AdminSupportServlet` | `GET`, `POST` | Helpdesk ticket queue; send responses to customers |
| `/admin/notifications` | `AdminNotificationServlet` | `GET`, `POST` | Dispatch system alerts (broadcast or user-specific) |
| `/admin/reviews` | `AdminReviewsServlet` | `GET` | Review analytics, average satisfaction score, review logs |
| `/view-receipt` | `ViewReceiptServlet` | `GET` | Inline binary streaming of payment slips (PDF/JPEG/PNG) by payment ID |

---

## 🤝 Contributing

Contributions, feedback, and pull requests are welcome!

1. Fork the Project repository.
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`).
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the Branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.

---

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
