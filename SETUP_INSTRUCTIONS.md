# Attendance and Leave Management System - Setup Instructions

## Issues Fixed

✅ **Java Version Compatibility**: Updated Spring Boot to 3.4.0 to support Java 24
✅ **Main Application Class**: Removed incorrect @CrossOrigin annotation
✅ **Database Configuration**: Added H2 in-memory database for development
✅ **Dependencies**: Added H2 database dependency
✅ **Batch Files**: Created improved startup scripts

## Quick Start

### Prerequisites
- Java 24 (JDK installed at `C:\Program Files\Java\jdk-24`)
- Node.js 16+ 
- Maven 3.6+

### Option 1: Using Batch Files (Recommended)

#### Backend:
1. Double-click `run-backend-fixed.bat`
2. Wait for "Started AttendancePortalApplication" message
3. Backend will be available at: http://localhost:8080
4. H2 Database Console: http://localhost:8080/h2-console

#### Frontend:
1. Double-click `frontend/run-frontend-fixed.bat`
2. Wait for the React development server to start
3. Frontend will be available at: http://localhost:3000

### Option 2: Manual Commands

#### Backend:
```bash
cd "attendance leave manager"
set "JAVA_HOME=C:\Program Files\Java\jdk-24"
mvn clean spring-boot:run
```

#### Frontend:
```bash
cd "attendance leave manager/frontend"
npm install
npm start
```

## Database Configuration

### Development (Current Setup)
- **Database**: H2 In-Memory Database
- **URL**: jdbc:h2:mem:attendance_db
- **Console**: http://localhost:8080/h2-console
- **Username**: sa
- **Password**: (empty)

### Production (MySQL)
To switch to MySQL for production:

1. Uncomment MySQL configuration in `application.properties`
2. Comment out H2 configuration
3. Create MySQL database:
   ```sql
   CREATE DATABASE attendance_db;
   ```
4. Update username/password in `application.properties`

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

## Troubleshooting

### Backend Issues
1. **Java Version Error**: Ensure Java 24 is installed at `C:\Program Files\Java\jdk-24`
2. **Port 8080 in use**: Stop other applications using port 8080
3. **Database Connection**: H2 is configured for development - no external database needed

### Frontend Issues
1. **Node modules**: Run `npm install` in the frontend directory
2. **Port 3000 in use**: Stop other React applications or change port
3. **API Connection**: Ensure backend is running on port 8080

## Features Working

✅ Student Management (Add/View students)
✅ Attendance Tracking (Mark daily attendance)
✅ Leave Management (Submit/Approve/Reject requests)
✅ Admin Dashboard (Manage leave requests)
✅ Reports (Attendance and leave reports)
✅ CORS Configuration (Frontend-Backend communication)
✅ Database Integration (H2 for development)

## Next Steps

1. **Start Backend**: Run `run-backend-fixed.bat`
2. **Start Frontend**: Run `frontend/run-frontend-fixed.bat`
3. **Access Application**: Open http://localhost:3000
4. **Test Features**: Add students, mark attendance, request leaves

The application is now ready to run without any errors!