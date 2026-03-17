-- ============================================
-- Smart Campus Service Portal - Database Script
-- ============================================

-- Create and use the database
CREATE DATABASE IF NOT EXISTS campus_portal;
USE campus_portal;

-- ============================================
-- Table: users
-- ============================================
CREATE TABLE IF NOT EXISTS users (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50)  NOT NULL,
    password VARCHAR(50)  NOT NULL,
    role     VARCHAR(20)  NOT NULL
);

-- ============================================
-- Table: complaints
-- ============================================
CREATE TABLE IF NOT EXISTS complaints (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(50)  NOT NULL,
    department   VARCHAR(50)  NOT NULL,
    issue_type   VARCHAR(50)  NOT NULL,
    description  TEXT         NOT NULL,
    status       VARCHAR(20)  DEFAULT 'Pending'
);

-- ============================================
-- Default Users
-- ============================================
INSERT INTO users (username, password, role) VALUES
    ('admin',   'admin123',   'admin'),
    ('student1','student123', 'student');

-- ============================================
-- Sample Complaints (Optional - for testing)
-- ============================================
INSERT INTO complaints (student_name, department, issue_type, description, status) VALUES
    ('John Doe',  'Computer Science', 'WiFi',      'WiFi not working in Lab 3.',          'Pending'),
    ('Jane Smith','Electronics',      'Classroom', 'Projector broken in Room 204.',       'Pending'),
    ('Sam Wilson','Mechanical',       'Hostel',    'Hot water not available in Hostel B.','Pending');
