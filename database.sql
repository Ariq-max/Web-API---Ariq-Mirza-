-- =============================================
-- STUDENT CLUB PORTAL DATABASE
-- Version: No Authentication
-- =============================================

DROP DATABASE IF EXISTS student_club_db;
CREATE DATABASE student_club_db;
USE student_club_db;

-- =============================================
-- CLUBS TABLE
-- =============================================

CREATE TABLE clubs (
    club_id INT PRIMARY KEY AUTO_INCREMENT,
    club_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    description TEXT,
    advisor_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample Clubs Data
INSERT INTO clubs (club_name, category, description, advisor_name) VALUES
('Chess Club', 'Academic', 'Strategic thinking and competitive chess tournaments', 'Dr. Sarah Johnson'),
('Basketball Team', 'Sports', 'University basketball team competing in inter-college leagues', 'Coach Mike Wilson'),
('Drama Society', 'Arts & Culture', 'Theater productions and dramatic arts performances', 'Prof. Emily Chen'),
('Environmental Club', 'Community Service', 'Campus sustainability and environmental awareness initiatives', 'Dr. Robert Green'),
('Coding Club', 'Technology', 'Programming workshops and hackathon participation', 'Prof. David Lee');

-- =============================================
-- MEMBERS TABLE
-- =============================================

CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    club_id INT NOT NULL,
    membership_type ENUM('Regular', 'Committee', 'President') DEFAULT 'Regular',
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (club_id) REFERENCES clubs(club_id) ON DELETE CASCADE
);

-- Sample Members Data
INSERT INTO members (student_id, full_name, email, phone_number, club_id, membership_type) VALUES
('S001', 'Alice Wong', 'alice.wong@university.edu', '012-3456789', 1, 'President'),
('S002', 'Bob Smith', 'bob.smith@university.edu', '012-9876543', 1, 'Committee'),
('S003', 'Charlie Brown', 'charlie.brown@university.edu', '013-1234567', 2, 'President'),
('S004', 'Diana Prince', 'diana.prince@university.edu', '014-2345678', 2, 'Regular'),
('S005', 'Ethan Hunt', 'ethan.hunt@university.edu', '015-3456789', 3, 'President'),
('S006', 'Fiona Green', 'fiona.green@university.edu', '016-4567890', 4, 'Committee'),
('S007', 'George Liu', 'george.liu@university.edu', '017-5678901', 5, 'President'),
('S008', 'Hannah Kim', 'hannah.kim@university.edu', '018-6789012', 5, 'Committee');

-- =============================================
-- VIEWS FOR REPORTING
-- =============================================

CREATE VIEW club_member_count AS
SELECT 
    c.club_id,
    c.club_name,
    c.category,
    c.advisor_name,
    COUNT(m.member_id) as member_count
FROM clubs c
LEFT JOIN members m ON c.club_id = m.club_id
GROUP BY c.club_id, c.club_name, c.category, c.advisor_name;

-- =============================================
-- DATABASE READY
-- =============================================

SELECT 'Database created successfully!' as Status;
