-- ADD THIS TO YOUR DATABASE (Run in phpMyAdmin)
-- Academic Events/Calendar Table
CREATE TABLE IF NOT EXISTS academic_events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    event_date DATE NOT NULL,
    event_time VARCHAR(100),
    event_type ENUM('Exam', 'Holiday', 'Activity', 'Meeting', 'Sports', 'Cultural', 'Other') DEFAULT 'Other',
    location VARCHAR(255),
    pdf_file VARCHAR(255),
    is_featured BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_date (event_date),
    INDEX idx_active (is_active),
    INDEX idx_featured (is_featured)
);

-- Curriculum Subjects Table
CREATE TABLE IF NOT EXISTS curriculum_subjects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(255) NOT NULL,
    category ENUM('Core', 'Vocational', 'Languages', 'Elective') DEFAULT 'Core',
    class_level ENUM('JSS1', 'JSS2', 'JSS3', 'SSS1', 'SSS2', 'SSS3', 'All') DEFAULT 'All',
    description TEXT,
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category),
    INDEX idx_level (class_level),
    INDEX idx_active (is_active)
);

-- Academic Departments Table
CREATE TABLE IF NOT EXISTS academic_departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    description TEXT,
    subjects_covered TEXT,
    featured_image VARCHAR(255),
    icon_type VARCHAR(50),
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_active (is_active)
);

-- Sample Academic Events
INSERT INTO academic_events (title, description, event_date, event_time, event_type, location, is_featured, is_active) VALUES
('Inter-House Sports Festival 2025', 'Annual athletic competition featuring track and field events across all houses', '2025-02-24', '8:00 AM - 4:00 PM', 'Sports', 'School Sports Complex', TRUE, TRUE),
('Mid-Term Parent/Teacher Consultation', 'Meet with teachers to discuss your child\'s progress and development', '2025-03-02', '10:00 AM - 2:00 PM', 'Meeting', 'School Hall', TRUE, TRUE),
('Annual Leadership Symposium', 'Featuring keynote speakers from business, government, and civil society', '2025-03-15', '9:00 AM - 3:00 PM', 'Cultural', 'Main Auditorium', TRUE, TRUE),
('First Term Begins', 'Resumption for 2024/2025 Academic Session', '2024-09-16', '8:00 AM', 'Other', 'All Classes', FALSE, TRUE),
('Mid-Term Break', 'One week mid-term break', '2024-10-28', 'All Day', 'Holiday', 'N/A', FALSE, TRUE),
('First Term Exams', 'First term examination period', '2024-12-02', '8:00 AM', 'Exam', 'Examination Halls', FALSE, TRUE),
('First Term Ends', 'End of first term academic activities', '2024-12-20', '2:00 PM', 'Other', 'All Classes', FALSE, TRUE),
('Second Term Begins', 'Resumption for second term', '2025-01-13', '8:00 AM', 'Other', 'All Classes', FALSE, TRUE),
('WAEC Registration', 'Registration for WAEC examinations', '2025-02-10', '9:00 AM - 3:00 PM', 'Activity', 'Admin Block', FALSE, TRUE),
('Cultural Day Celebration', 'Celebrating Nigeria\'s rich cultural diversity', '2025-04-20', '10:00 AM - 4:00 PM', 'Cultural', 'School Grounds', TRUE, TRUE),
('Science Fair & Exhibition', 'Students showcase innovative science projects', '2025-05-05', '9:00 AM - 2:00 PM', 'Activity', 'STEM Laboratory', TRUE, TRUE),
('Graduation Ceremony 2025', 'Celebrating the success of our graduating students', '2025-06-15', '10:00 AM - 1:00 PM', 'Other', 'Main Hall', TRUE, TRUE);

-- Sample Curriculum Subjects (JSS - Junior Secondary)
INSERT INTO curriculum_subjects (subject_name, category, class_level, description, display_order) VALUES
-- Core Subjects (All Levels)
('Mathematics', 'Core', 'All', 'Fundamental mathematical concepts and problem-solving', 1),
('English Language', 'Core', 'All', 'Reading, writing, grammar, and communication skills', 2),
('Basic Science', 'Core', 'All', 'Introduction to Physics, Chemistry, and Biology', 3),
('Basic Technology', 'Core', 'All', 'Technical drawing and basic technology concepts', 4),
('Civic Education', 'Core', 'All', 'Citizenship, rights, and civic responsibilities', 5),
('Physical & Health Education', 'Core', 'All', 'Sports, fitness, and health awareness', 6),

-- Vocational & Creative
('Cultural & Creative Arts', 'Vocational', 'All', 'Music, drama, and visual arts', 7),
('Home Economics', 'Vocational', 'All', 'Nutrition, clothing, and home management', 8),
('Agricultural Science', 'Vocational', 'All', 'Crop production, animal husbandry, and farming', 9),
('Business Studies', 'Vocational', 'All', 'Basic business concepts and entrepreneurship', 10),

-- Languages
('French Language', 'Languages', 'All', 'French grammar, vocabulary, and conversation', 11),
('Yoruba Language', 'Languages', 'All', 'Yoruba language and culture', 12),
('Igbo Language', 'Languages', 'All', 'Igbo language and culture', 13),
('Hausa Language', 'Languages', 'All', 'Hausa language and culture', 14),

-- ICT & Leadership
('Computer Studies', 'Core', 'All', 'Basic computing, coding, and digital literacy', 15),
('Leadership Development', 'Core', 'All', 'Leadership skills, ethics, and character building', 16);

-- SSS Specialized Subjects
INSERT INTO curriculum_subjects (subject_name, category, class_level, description, display_order) VALUES
-- Science Stream
('Physics', 'Core', 'SSS1', 'Mechanics, electricity, and modern physics', 20),
('Chemistry', 'Core', 'SSS1', 'Chemical reactions, organic and inorganic chemistry', 21),
('Biology', 'Core', 'SSS1', 'Life sciences, ecology, and human biology', 22),
('Further Mathematics', 'Elective', 'SSS1', 'Advanced mathematics for science students', 23),

-- Arts/Humanities Stream
('Literature in English', 'Elective', 'SSS1', 'Poetry, prose, and drama analysis', 24),
('Government', 'Elective', 'SSS1', 'Political systems, democracy, and governance', 25),
('History', 'Elective', 'SSS1', 'World history and African history', 26),
('CRS/IRS', 'Elective', 'SSS1', 'Christian/Islamic Religious Studies', 27),

-- Commercial Stream
('Economics', 'Elective', 'SSS1', 'Micro and macroeconomics principles', 28),
('Accounting', 'Elective', 'SSS1', 'Financial accounting and bookkeeping', 29),
('Commerce', 'Elective', 'SSS1', 'Trade, marketing, and business operations', 30);

-- Sample Departments
INSERT INTO academic_departments (department_name, slug, description, subjects_covered, icon_type, display_order) VALUES
('Sciences', 'sciences', 'Nurturing future scientists, engineers, and medical professionals through rigorous STEM education.', 'Physics, Chemistry, Biology, Further Mathematics, Computer Science', 'science', 1),
('Humanities & Arts', 'humanities-arts', 'Developing critical thinking, creativity, and cultural awareness through literature and social sciences.', 'Literature, History, Government, CRS/IRS, Visual Arts', 'menu_book', 2),
('Commercials', 'commercials', 'Preparing business leaders and entrepreneurs with essential financial and management skills.', 'Economics, Accounting, Commerce, Business Studies', 'business_center', 3),
('Leadership Center', 'leadership', 'Building character, ethics, and leadership qualities for tomorrow\'s change-makers.', 'Leadership Development, Civic Education, Public Speaking, Ethics', 'group', 4);
