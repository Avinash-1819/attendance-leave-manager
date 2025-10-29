-- Create database
CREATE DATABASE IF NOT EXISTS attendance_db;
USE attendance_db;

-- Create students table
CREATE TABLE IF NOT EXISTS students (
    student_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    contact_no VARCHAR(20),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create attendance_records table
CREATE TABLE IF NOT EXISTS attendance_records (
    attendance_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('PRESENT', 'ABSENT', 'LATE', 'EXCUSED')),
    marked_by VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- Create leave_requests table
CREATE TABLE IF NOT EXISTS leave_requests (
    leave_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    leave_start_date DATE NOT NULL,
    leave_end_date DATE NOT NULL,
    reason TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
    requested_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approved_by VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- Insert sample data
INSERT INTO students (name, email, contact_no) VALUES
('John Doe', 'john.doe@example.com', '1234567890'),
('Jane Smith', 'jane.smith@example.com', '0987654321'),
('Mike Johnson', 'mike.johnson@example.com', '5555555555');

-- Insert sample attendance records
INSERT INTO attendance_records (student_id, attendance_date, status, marked_by) VALUES
(1, '2024-01-15', 'PRESENT', 'Teacher A'),
(2, '2024-01-15', 'ABSENT', 'Teacher A'),
(3, '2024-01-15', 'LATE', 'Teacher A'),
(1, '2024-01-16', 'PRESENT', 'Teacher B'),
(2, '2024-01-16', 'PRESENT', 'Teacher B'),
(3, '2024-01-16', 'EXCUSED', 'Teacher B');

-- Insert sample leave requests
INSERT INTO leave_requests (student_id, leave_start_date, leave_end_date, reason, status) VALUES
(1, '2024-01-20', '2024-01-22', 'Family vacation', 'PENDING'),
(2, '2024-01-25', '2024-01-26', 'Medical appointment', 'APPROVED'),
(3, '2024-01-30', '2024-01-31', 'Personal reasons', 'REJECTED');