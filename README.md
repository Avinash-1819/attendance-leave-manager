# Attendance and Leave Management System

A full-stack web application for managing student attendance and leave requests built with Spring Boot (Java 24) and React.js.

## Features

- **Student Management**: Add and view students with unique email validation
- **Attendance Tracking**: Mark daily attendance with status (Present, Absent, Late, Excused)
- **Leave Management**: Submit, approve, and reject leave requests with overlap validation
- **Admin Dashboard**: Centralized view for managing all leave requests
- **Reports**: Generate attendance and leave reports

## Tech Stack

### Backend
- Java 24
- Spring Boot 3.2.0
- Spring Data JPA
- MySQL Database
- Maven

### Frontend
- React.js 18
- Tailwind CSS
- Axios for API calls
- React Router for navigation

## Database Schema

### Students Table
- `student_id` (PK, Auto-increment)
- `name` (VARCHAR(50))
- `email` (VARCHAR(100), Unique)
- `contact_no` (VARCHAR(20))
- `join_date` (TIMESTAMP)

### Attendance Records Table
- `attendance_id` (PK, Auto-increment)
- `student_id` (FK)
- `attendance_date` (DATE)
- `status` (ENUM: PRESENT, ABSENT, LATE, EXCUSED)
- `marked_by` (VARCHAR(50))

### Leave Requests Table
- `leave_id` (PK, Auto-increment)
- `student_id` (FK)
- `leave_start_date` (DATE)
- `leave_end_date` (DATE)
- `reason` (TEXT)
- `status` (ENUM: PENDING, APPROVED, REJECTED)
- `requested_on` (TIMESTAMP)
- `approved_by` (VARCHAR(50))

## Setup Instructions

### Prerequisites
- Java 24
- Node.js 16+
- MySQL 8.0+
- Maven 3.6+

### Backend Setup

1. **Database Setup**
   ```sql
   CREATE DATABASE attendance_db;
   ```

2. **Configure Database**
   Update `src/main/resources/application.properties`:
   ```properties
   spring.datasource.username=your_username
   spring.datasource.password=your_password
   ```

3. **Run Backend**
   ```bash
   mvn spring-boot:run
   ```
   Backend will start on `http://localhost:8080`

### Frontend Setup

1. **Install Dependencies**
   ```bash
   cd frontend
   npm install
   ```

2. **Start Frontend**
   ```bash
   npm start
   ```
   Frontend will start on `http://localhost:3000`

## API Endpoints

### Students
- `POST /api/students` - Add new student
- `GET /api/students` - Get all students
- `GET /api/students/{id}` - Get student by ID

### Attendance
- `POST /api/attendance` - Mark attendance
- `GET /api/attendance/student/{studentId}` - Get student attendance
- `GET /api/attendance/date/{date}` - Get attendance by date

### Leave Requests
- `POST /api/leave-requests` - Submit leave request
- `GET /api/leave-requests/student/{studentId}` - Get student leave requests
- `PUT /api/leave-requests/{leaveId}/approve` - Approve leave
- `PUT /api/leave-requests/{leaveId}/reject` - Reject leave
- `GET /api/leave-requests/pending` - Get pending leaves
- `GET /api/leave-requests` - Get all leave requests

### Reports
- `GET /api/reports/attendance?date={date}` - Attendance report
- `GET /api/reports/leave` - Leave report

## Key Features

### Leave Overlap Validation
The system prevents overlapping leave requests by checking existing PENDING or APPROVED leaves for the same student.

### CORS Configuration
Backend is configured to accept requests from `http://localhost:3000` for seamless frontend-backend communication.

### Responsive Design
Frontend uses Tailwind CSS for a modern, responsive user interface that works on all devices.

## Usage

1. **Add Students**: Use the "Add Student" button on the main page
2. **Mark Attendance**: Navigate to "Mark Attendance" to record daily attendance
3. **Student Profiles**: Click "View Profile" on any student to see their attendance and leave history
4. **Request Leave**: From a student's profile, click "Request New Leave"
5. **Admin Dashboard**: Use "Admin Dashboard" to approve/reject leave requests

## Example API Usage

### Add Student (POST /api/students)
```javascript
const response = await axios.post('http://localhost:8080/api/students', {
  name: 'John Doe',
  email: 'john@example.com',
  contactNo: '1234567890'
});
```

### Mark Attendance (POST /api/attendance)
```javascript
const response = await axios.post('http://localhost:8080/api/attendance', {
  student: { studentId: 1 },
  attendanceDate: '2024-01-15',
  status: 'PRESENT',
  markedBy: 'Teacher Name'
});
```

## Project Structure

```
attendance-leave-manager/
├── src/main/java/com/attendanceportal/
│   ├── model/              # Entity classes
│   ├── repository/         # JPA repositories
│   ├── service/           # Business logic
│   ├── controller/        # REST controllers
│   └── AttendancePortalApplication.java
├── src/main/resources/
│   └── application.properties
├── frontend/
│   ├── src/
│   │   ├── components/    # React components
│   │   ├── pages/         # Page components
│   │   ├── api/           # API service layer
│   │   └── App.js
│   └── package.json
├── pom.xml
└── README.md
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License.