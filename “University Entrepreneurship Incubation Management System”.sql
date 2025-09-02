-- 1. Startups
CREATE TABLE Startups (
startup_id INT PRIMARY KEY IDENTITY(1,1), name VARCHAR(100) NOT NULL,
industry VARCHAR(100),
phase VARCHAR(50) NOT NULL CHECK (phase IN ('Ideation', 'Development', 'Growth'))
);

-- 2. Students
CREATE TABLE Students (
 
student_id INT PRIMARY KEY IDENTITY(1,1), name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
role VARCHAR(30) DEFAULT 'Student', -- 'Student' or 'ResearchAssistant' startup_id INT,
FOREIGN KEY (startup_id) REFERENCES Startups(startup_id)
);

-- 3. Mentors
CREATE TABLE Mentors (
mentor_id INT PRIMARY KEY IDENTITY(1,1), name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL
);

-- 4. Mentor Assignments (mentor - startup relationship) CREATE TABLE Mentor_Assignments (
assignment_id INT PRIMARY KEY IDENTITY(1,1), mentor_id INT NOT NULL,
startup_id INT NOT NULL,
FOREIGN KEY (mentor_id) REFERENCES Mentors(mentor_id), FOREIGN KEY (startup_id) REFERENCES Startups(startup_id), UNIQUE (mentor_id, startup_id)
);

-- 5. Evaluation Reports
CREATE TABLE Evaluation_Reports (
report_id INT PRIMARY KEY IDENTITY(1,1),
startup_id INT NOT NULL,
 
mentor_id INT NOT NULL,
score INT CHECK (score BETWEEN 1 AND 10),
evaluation_date DATE,
FOREIGN KEY (startup_id) REFERENCES Startups(startup_id), FOREIGN KEY (mentor_id) REFERENCES Mentors(mentor_id)
);

-- 6. Funding Rounds
CREATE TABLE Funding_Rounds (
funding_id INT PRIMARY KEY IDENTITY(1,1),
startup_id INT NOT NULL, amount DECIMAL(12, 2), approved BIT DEFAULT 0, report_id INT,
FOREIGN KEY (startup_id) REFERENCES Startups(startup_id), FOREIGN KEY (report_id) REFERENCES Evaluation_Reports(report_id)
);

-- 7. Infrastructure (Labs and Offices) CREATE TABLE Infrastructure (
infra_id INT PRIMARY KEY IDENTITY(1,1),
type VARCHAR(20) CHECK (type IN ('Office', 'Lab')), location VARCHAR(100),
availability BIT DEFAULT 1
);

-- 8. Infrastructure Allocations CREATE TABLE Infra_Allocations (
allocation_id INT PRIMARY KEY IDENTITY(1,1),
 
startup_id INT, infra_id INT,
allocation_date DATE,
FOREIGN KEY (startup_id) REFERENCES Startups(startup_id), FOREIGN KEY (infra_id) REFERENCES Infrastructure(infra_id)
);

-- 9. Training Sessions
CREATE TABLE Training_Sessions (
session_id INT PRIMARY KEY IDENTITY(1,1), title VARCHAR(100),
session_date DATE
);

-- 10. Attendance (for training sessions) CREATE TABLE Attendance (
student_id INT, session_id INT,
PRIMARY KEY (student_id, session_id),
FOREIGN KEY (student_id) REFERENCES Students(student_id), FOREIGN KEY (session_id) REFERENCES Training_Sessions(session_id)
);

-- 11. Domains (Mentor's areas of expertise) CREATE TABLE Domains (
domain_id INT PRIMARY KEY IDENTITY(1,1),
domain_name VARCHAR(100)
);

-- 12. Mentor-Domain Relationship
 
CREATE TABLE Mentor_Domains ( mentor_id INT,
domain_id INT,
PRIMARY KEY (mentor_id, domain_id),
FOREIGN KEY (mentor_id) REFERENCES Mentors(mentor_id), FOREIGN KEY (domain_id) REFERENCES Domains(domain_id)
);

-- 13. Startup Industries (multivalued) CREATE TABLE Startup_Industries (
startup_id INT,
industry_name VARCHAR(100),
PRIMARY KEY (startup_id, industry_name),
FOREIGN KEY (startup_id) REFERENCES Startups(startup_id)
);

-- 14. Investors (Admin-only access) CREATE TABLE Investors (
investor_id INT PRIMARY KEY IDENTITY(1,1), name VARCHAR(100),
email VARCHAR(100),
investment_focus VARCHAR(100)
);

Insert Queries
-- Insert Startups
INSERT INTO Startups (name, industry, phase) VALUES ('EcoTech Solutions', 'Green Energy', 'Ideation'),
('MediAI Health', 'Healthcare', 'Development'),
 
('Farm2Home', 'AgriTech', 'Growth'),
('SmartEd', 'EdTech', 'Development'), ('UrbanMobilityX', 'Transportation', 'Ideation');

-- Insert Students (1 Research Assistant included)
INSERT INTO Students (name, email, role, startup_id) VALUES ('Ravi Kumar', 'ravi@example.com', 'Student', 1),
('Anita Sharma', 'anita@example.com', 'ResearchAssistant', 2), ('Karan Mehta', 'karan@example.com', 'Student', 3),
('Pooja Nair', 'pooja@example.com', 'Student', 4), ('Ali Hassan', 'ali@example.com', 'Student', 5);

-- Insert Mentors
INSERT INTO Mentors (name, email) VALUES ('Dr. Seema Roy', 'seema.roy@example.com'), ('Mr. Arjun Desai', 'arjun.desai@example.com'), ('Ms. Nisha Patel', 'nisha.patel@example.com');
-- Insert Mentor Assignments (mentors assigned to startups) INSERT INTO Mentor_Assignments (mentor_id, startup_id) VALUES (1, 1),
(1, 2),
(1, 3),
(2, 4),
(2, 5),
(3, 1);

-- Insert Evaluation Reports
INSERT INTO Evaluation_Reports (startup_id, mentor_id, score, evaluation_date) VALUES
 
(1, 1, 9, '2025-05-01'),
(2, 1, 7, '2025-05-02'),
(3, 1, 8, '2025-05-03'),
(4, 2, 6, '2025-05-04'),
(5, 2, 9, '2025-05-05');

-- Insert Funding Rounds (based on evaluations)
INSERT INTO Funding_Rounds (startup_id, amount, approved, report_id) VALUES (1, 100000, 1, 1),
(2, 50000, 0, 2),
(3, 120000, 1, 3),
(4, 60000, 0, 4),
(5, 150000, 1, 5);

-- Insert Infrastructure
INSERT INTO Infrastructure (type, location, availability) VALUES ('Office', 'Block A - 101', 1),
('Lab', 'Tech Lab - 202', 1),
('Office', 'Block B - 103', 1),
('Lab', 'Bio Lab - 204', 1);

-- Insert Infrastructure Allocations
INSERT INTO Infra_Allocations (startup_id, infra_id, allocation_date) VALUES (1, 1, '2025-05-10'),
(2, 2, '2025-05-11'),
(3, 3, '2025-05-12'),
(5, 4, '2025-05-13');

-- Insert Training Sessions
INSERT INTO Training_Sessions (title, session_date) VALUES
 
('Pitching 101', '2025-05-01'),
('Business Model Canvas', '2025-05-03'), ('Funding Strategy', '2025-05-05');

-- Insert Attendance
INSERT INTO Attendance (student_id, session_id) VALUES (1, 1),
(1, 2),
(2, 1),
(3, 1),
(3, 2),
(4, 3),
(5, 2);

-- Insert Domains
INSERT INTO Domains (domain_name) VALUES ('Artificial Intelligence'),
('Sustainable Tech'), ('Biotechnology'),
('Agriculture Innovation');

-- Insert Mentor-Domain relationships
INSERT INTO Mentor_Domains (mentor_id, domain_id) VALUES (1, 1),
(1, 2),
(2, 3),
(3, 1),
(3, 4);

-- Insert Startup Industries (multi-valued)
 
INSERT INTO Startup_Industries (startup_id, industry_name) VALUES (1, 'Green Energy'),
(1, 'Clean Tech'),
(2, 'Health AI'),
(3, 'Agritech'),
(3, 'Supply Chain'),
(4, 'EdTech'),
(5, 'Urban Transport'),
(5, 'Smart Cities');

-- Insert Investors
INSERT INTO Investors (name, email, investment_focus) VALUES ('VC Alpha', 'alpha@invest.com', 'Clean Tech'),
('Beta Ventures', 'beta@invest.com', 'AI C Health'),
('GreenFund', 'green@invest.com', 'Sustainable Startups');
Select Queries to Run All Queries
SELECT * FROM Startups; SELECT * FROM Students; SELECT * FROM Mentors;
SELECT * FROM Mentor_Assignments; SELECT * FROM Evaluation_Reports; SELECT * FROM Funding_Rounds; SELECT * FROM Infrastructure; SELECT * FROM Infra_Allocations; SELECT * FROM Training_Sessions; SELECT * FROM Attendance;
SELECT * FROM Domains;
 
SELECT * FROM Mentor_Domains; SELECT * FROM Startup_Industries; SELECT * FROM Investors;
