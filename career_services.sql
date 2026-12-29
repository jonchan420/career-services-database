DROP DATABASE IF EXISTS BaruchCareerServices;
CREATE DATABASE BaruchCareerServices;
USE BaruchCareerServices;

CREATE TABLE Program (
    ProgramID INT NOT NULL,
    ProgramName VARCHAR(100) NOT NULL,
    DegreeType VARCHAR(50) NOT NULL
);

CREATE TABLE Student (
    StudentID INT NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    BaruchEmail VARCHAR(100) NOT NULL,
    ProgramID INT NOT NULL
);

CREATE TABLE CareerEvent (
    EventID INT NOT NULL,
    EventName VARCHAR(150) NOT NULL,
    EventType VARCHAR(50) NOT NULL,
    EventDate DATE NOT NULL,
    Location VARCHAR(150),
    Platform VARCHAR(50)
);

CREATE TABLE EventRegistration (
    StudentID INT NOT NULL,
    EventID INT NOT NULL,
    RegistrationDate DATE NOT NULL
);

CREATE TABLE EventAttendance (
    StudentID INT NOT NULL,
    EventID INT NOT NULL,
    CheckInTime TIME NOT NULL
);

CREATE TABLE CareerAdvisor (
    AdvisorID INT NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    PhoneNumber VARCHAR(20),
    Email VARCHAR(100) NOT NULL,
    Speciality VARCHAR(100)
);

CREATE TABLE CareerAppointment (
    AppointmentID INT NOT NULL,
    StudentID INT NOT NULL,
    AdvisorID INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    AppointmentType VARCHAR(50) NOT NULL,
    Location VARCHAR(150),
    Status VARCHAR(30) NOT NULL
);


CREATE TABLE Industry (
    IndustryID INT NOT NULL,
    IndustryName VARCHAR(100) NOT NULL
);

CREATE TABLE Employer (
    EmployerID INT NOT NULL,
    EmployerName VARCHAR(100) NOT NULL,
    IndustryID INT NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE Recruiter (
    RecruiterID INT NOT NULL,
    EmployerID INT NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    JobTitle VARCHAR(100)
);

CREATE TABLE JobPosting (
    JobPostingID INT NOT NULL,
    EmployerID INT NOT NULL,
    JobTitle VARCHAR(100) NOT NULL,
    JobType VARCHAR(50) NOT NULL,
    PostingDate DATE NOT NULL,
    ClosingDate DATE,
    Status VARCHAR(30) NOT NULL,
    SourcePlatform VARCHAR(50)
);

CREATE TABLE Application (
    ApplicationID INT NOT NULL,
    StudentID INT NOT NULL,
    JobPostingID INT NOT NULL,
    ApplicationDate DATE NOT NULL,
    ApplicationStatus VARCHAR(30) NOT NULL
);

CREATE TABLE Interview (
    InterviewID INT NOT NULL,
    ApplicationID INT NOT NULL,
    RoundNumber INT NOT NULL,
    InterviewDate DATE NOT NULL,
    InterviewLocation VARCHAR(150),
    InterviewType VARCHAR(50) NOT NULL,
    InterviewStatus VARCHAR(30) NOT NULL
);

CREATE TABLE JobOffer (
    OfferID INT NOT NULL,
    ApplicationID INT NOT NULL,
    OfferDate DATE NOT NULL,
    OfferStatus VARCHAR(30) NOT NULL,
    ProposedStartDate DATE
);

CREATE TABLE JobDecision (
    DecisionID INT NOT NULL,
    OfferID INT NOT NULL,
    DecisionStatus VARCHAR(30) NOT NULL,
    DecisionDate DATE NOT NULL
);

CREATE TABLE RecruiterJobPosting (
    RecruiterID INT NOT NULL,
    JobPostingID INT NOT NULL
);

CREATE TABLE RecruiterEvent (
    RecruiterID INT NOT NULL,
    EventID INT NOT NULL
);

SHOW TABLES;

-- Primary Key Constraints:

ALTER TABLE Program
ADD CONSTRAINT PK_Program PRIMARY KEY (ProgramID);

ALTER TABLE Student
ADD CONSTRAINT PK_Student PRIMARY KEY (StudentID);

ALTER TABLE CareerEvent
ADD CONSTRAINT PK_CareerEvent PRIMARY KEY (EventID);

ALTER TABLE EventRegistration
ADD CONSTRAINT PK_EventRegistration PRIMARY KEY (StudentID, EventID);

ALTER TABLE EventAttendance
ADD CONSTRAINT PK_EventAttendance PRIMARY KEY (StudentID, EventID);

ALTER TABLE CareerAdvisor
ADD CONSTRAINT PK_CareerAdvisor PRIMARY KEY (AdvisorID);

ALTER TABLE CareerAppointment
ADD CONSTRAINT PK_CareerAppointment PRIMARY KEY (AppointmentID);

ALTER TABLE Industry
ADD CONSTRAINT PK_Industry PRIMARY KEY (IndustryID);

ALTER TABLE Employer
ADD CONSTRAINT PK_Employer PRIMARY KEY (EmployerID);

ALTER TABLE Recruiter
ADD CONSTRAINT PK_Recruiter PRIMARY KEY (RecruiterID);

ALTER TABLE JobPosting
ADD CONSTRAINT PK_JobPosting PRIMARY KEY (JobPostingID);

ALTER TABLE Application
ADD CONSTRAINT PK_Application PRIMARY KEY (ApplicationID);

ALTER TABLE Interview
ADD CONSTRAINT PK_Interview PRIMARY KEY (InterviewID);

ALTER TABLE JobOffer
ADD CONSTRAINT PK_JobOffer PRIMARY KEY (OfferID);

ALTER TABLE JobDecision
ADD CONSTRAINT PK_JobDecision PRIMARY KEY (DecisionID);

ALTER TABLE RecruiterJobPosting
ADD CONSTRAINT PK_RecruiterJobPosting PRIMARY KEY (RecruiterID, JobPostingID);

ALTER TABLE RecruiterEvent
ADD CONSTRAINT PK_RecruiterEvent PRIMARY KEY (RecruiterID, EventID);


-- FOREIGN KEY CONSTRAINTS

-- Student
ALTER TABLE Student
ADD CONSTRAINT FK_Student_Program FOREIGN KEY (ProgramID) REFERENCES Program(ProgramID);

-- EventRegistration
ALTER TABLE EventRegistration
ADD CONSTRAINT FK_EventRegistration_Student FOREIGN KEY (StudentID) REFERENCES Student(StudentID);

ALTER TABLE EventRegistration
ADD CONSTRAINT FK_EventRegistration_Event FOREIGN KEY (EventID) REFERENCES CareerEvent(EventID);

-- EventAttendance
ALTER TABLE EventAttendance
ADD CONSTRAINT FK_EventAttendance_Student FOREIGN KEY (StudentID) REFERENCES Student(StudentID);

ALTER TABLE EventAttendance
ADD CONSTRAINT FK_EventAttendance_Event FOREIGN KEY (EventID) REFERENCES CareerEvent(EventID);

-- CareerAppointment
ALTER TABLE CareerAppointment
ADD CONSTRAINT FK_CareerAppointment_Student FOREIGN KEY (StudentID) REFERENCES Student(StudentID);

ALTER TABLE CareerAppointment
ADD CONSTRAINT FK_CareerAppointment_Advisor FOREIGN KEY (AdvisorID) REFERENCES CareerAdvisor(AdvisorID);

-- Employer
ALTER TABLE Employer
ADD CONSTRAINT FK_Employer_Industry FOREIGN KEY (IndustryID) REFERENCES Industry(IndustryID);

-- Recruiter
ALTER TABLE Recruiter
ADD CONSTRAINT FK_Recruiter_Employer FOREIGN KEY (EmployerID) REFERENCES Employer(EmployerID);

-- JobPosting
ALTER TABLE JobPosting
ADD CONSTRAINT FK_JobPosting_Employer FOREIGN KEY (EmployerID) REFERENCES Employer(EmployerID);

-- Application
ALTER TABLE Application
ADD CONSTRAINT FK_Application_Student FOREIGN KEY (StudentID) REFERENCES Student(StudentID);

ALTER TABLE Application
ADD CONSTRAINT FK_Application_JobPosting FOREIGN KEY (JobPostingID) REFERENCES JobPosting(JobPostingID);

-- Interview
ALTER TABLE Interview
ADD CONSTRAINT FK_Interview_Application FOREIGN KEY (ApplicationID) REFERENCES Application(ApplicationID);

-- JobOffer
ALTER TABLE JobOffer
ADD CONSTRAINT FK_JobOffer_Application FOREIGN KEY (ApplicationID) REFERENCES Application(ApplicationID);

-- JobDecision
ALTER TABLE JobDecision
ADD CONSTRAINT FK_JobDecision_Offer FOREIGN KEY (OfferID) REFERENCES JobOffer(OfferID);

-- RecruiterJobPosting
ALTER TABLE RecruiterJobPosting
ADD CONSTRAINT FK_RecruiterJobPosting_Recruiter FOREIGN KEY (RecruiterID) REFERENCES Recruiter(RecruiterID);

ALTER TABLE RecruiterJobPosting
ADD CONSTRAINT FK_RecruiterJobPosting_JobPosting FOREIGN KEY (JobPostingID) REFERENCES JobPosting(JobPostingID);

-- RecruiterEvent
ALTER TABLE RecruiterEvent
ADD CONSTRAINT FK_RecruiterEvent_Recruiter FOREIGN KEY (RecruiterID) REFERENCES Recruiter(RecruiterID);

ALTER TABLE RecruiterEvent
ADD CONSTRAINT FK_RecruiterEvent_Event FOREIGN KEY (EventID) REFERENCES CareerEvent(EventID);

ALTER TABLE JobOffer
ADD CONSTRAINT UQ_JobOffer_ApplicationID UNIQUE (ApplicationID);

ALTER TABLE JobDecision
ADD CONSTRAINT UQ_JobDecision_OfferID UNIQUE (OfferID);
-- ----------------------------------------------------------------------------------------------------
-- Fictional DATA:


INSERT INTO Program
VALUES
(1, 'Business Analytics', 'MS'),
(2, 'Finance', 'MS'),
(3, 'Marketing', 'MS'),
(4, 'Accountancy', 'MS'),
(5, 'Information Systems', 'MS'),
(6, 'Public Administration', 'MPA');


INSERT INTO CareerAdvisor
VALUES
(101, 'Laura', 'Bennett', '212-555-0101', 'laura.bennett@example.com', 'Resume Development'),
(102, 'Michael', 'Reed', '212-555-0102', 'michael.reed@example.com', 'Interview Preparation'),
(103, 'Sophia', 'Martinez', '212-555-0103', 'sophia.martinez@example.com', 'Career Exploration'),
(104, 'Daniel', 'Brooks', '212-555-0104', 'daniel.brooks@example.com', 'Finance Careers'),
(105, 'Emily', 'Carter', '212-555-0105', 'emily.carter@example.com', 'Technology Careers'),
(106, 'James', 'Wilson', '212-555-0106', 'james.wilson@example.com', 'Networking Strategies'),
(107, 'Olivia', 'Turner', '212-555-0107', 'olivia.turner@example.com', 'Marketing Careers'),
(108, 'David', 'Parker', '212-555-0108', 'david.parker@example.com', 'International Student Career Support');


INSERT INTO Industry
VALUES
(201, 'Financial Services'),
(202, 'Technology'),
(203, 'Consulting'),
(204, 'Healthcare'),
(205, 'Marketing and Advertising'),
(206, 'Accounting'),
(207, 'Government and Public Administration'),
(208, 'Retail and Consumer Goods');


INSERT INTO CareerEvent
VALUES
(301, 'Fall Career Fair', 'Career Fair', '2025-09-18', 'Vertical Campus, Baruch College', 'Handshake'),
(302, 'Resume and LinkedIn Workshop', 'Workshop', '2025-09-25', 'Room 14-220, Baruch College', 'In Person'),
(303, 'Finance Industry Networking Night', 'Networking', '2025-10-08', 'Vertical Campus, Baruch College', 'Handshake'),
(304, 'Technology Career Opportunities', 'Employer Presentation', '2025-10-16', 'Online', 'Zoom'),
(305, 'Interview Preparation Workshop', 'Workshop', '2025-10-23', 'Room 14-250, Baruch College', 'In Person'),
(306, 'Consulting Careers Panel', 'Panel Discussion', '2025-11-05', 'Vertical Campus, Baruch College', 'Handshake'),
(307, 'Marketing and Advertising Networking', 'Networking', '2025-11-13', 'Room 14-220, Baruch College', 'In Person'),
(308, 'Spring Internship Information Session', 'Information Session', '2025-12-03', 'Online', 'Zoom'),
(309, 'Spring Career Fair', 'Career Fair', '2026-02-05', 'Vertical Campus, Baruch College', 'Handshake'),
(310, 'Data Analytics Career Workshop', 'Workshop', '2026-02-12', 'Room 14-250, Baruch College', 'In Person'),
(311, 'Accounting and Finance Recruiting Event', 'Networking', '2026-02-26', 'Vertical Campus, Baruch College', 'Handshake'),
(312, 'Consulting Employer Information Session', 'Employer Presentation', '2026-03-10', 'Online', 'Zoom'),
(313, 'Government and Public Service Careers', 'Panel Discussion', '2026-03-19', 'Room 14-220, Baruch College', 'In Person'),
(314, 'Summer Internship Preparation Workshop', 'Workshop', '2026-04-09', 'Online', 'Zoom'),
(315, 'Technology and Innovation Career Fair', 'Career Fair', '2026-04-23', 'Vertical Campus, Baruch College', 'Handshake'),
(316, 'Graduate Student Networking Reception', 'Networking', '2026-05-07', 'Baruch College, Newman Vertical Campus', 'In Person');


INSERT INTO Student
VALUES
(1001, 'Isabella', 'Garcia', 'isabella.garcia@example.com', 1),
(1002, 'Liam', 'Johnson', 'liam.johnson@example.com', 1),
(1003, 'Sofia', 'Rodriguez', 'sofia.rodriguez@example.com', 1),
(1004, 'Noah', 'Williams', 'noah.williams@example.com', 1),
(1005, 'Valentina', 'Lopez', 'valentina.lopez@example.com', 1),
(1006, 'Ethan', 'Brown', 'ethan.brown@example.com', 1),
(1007, 'Camila', 'Martinez', 'camila.martinez@example.com', 1),
(1008, 'Lucas', 'Davis', 'lucas.davis@example.com', 1),
(1009, 'Mia', 'Wilson', 'mia.wilson@example.com', 1),
(1010, 'Gabriel', 'Anderson', 'gabriel.anderson@example.com', 1),

(1011, 'Emma', 'Thomas', 'emma.thomas@example.com', 2),
(1012, 'Benjamin', 'Taylor', 'benjamin.taylor@example.com', 2),
(1013, 'Lucia', 'Hernandez', 'lucia.hernandez@example.com', 2),
(1014, 'Alexander', 'Moore', 'alexander.moore@example.com', 2),
(1015, 'Daniela', 'Perez', 'daniela.perez@example.com', 2),
(1016, 'James', 'Jackson', 'james.jackson@example.com', 2),
(1017, 'Victoria', 'White', 'victoria.white@example.com', 2),
(1018, 'Mateo', 'Harris', 'mateo.harris@example.com', 2),
(1019, 'Charlotte', 'Martin', 'charlotte.martin@example.com', 2),

(1020, 'Amelia', 'Thompson', 'amelia.thompson@example.com', 3),
(1021, 'Sebastian', 'Garcia', 'sebastian.garcia@example.com', 3),
(1022, 'Natalia', 'Clark', 'natalia.clark@example.com', 3),
(1023, 'Henry', 'Lewis', 'henry.lewis@example.com', 3),
(1024, 'Gabriela', 'Robinson', 'gabriela.robinson@example.com', 3),
(1025, 'William', 'Walker', 'william.walker@example.com', 3),
(1026, 'Elena', 'Young', 'elena.young@example.com', 3),
(1027, 'Oliver', 'Allen', 'oliver.allen@example.com', 3),
(1028, 'Isabella', 'King', 'isabella.king@example.com', 3),

(1029, 'Ava', 'Wright', 'ava.wright@example.com', 4),
(1030, 'Daniel', 'Scott', 'daniel.scott@example.com', 4),
(1031, 'Maria', 'Torres', 'maria.torres@example.com', 4),
(1032, 'Samuel', 'Green', 'samuel.green@example.com', 4),
(1033, 'Andrea', 'Adams', 'andrea.adams@example.com', 4),
(1034, 'Joseph', 'Baker', 'joseph.baker@example.com', 4),
(1035, 'Carolina', 'Nelson', 'carolina.nelson@example.com', 4),
(1036, 'David', 'Hill', 'david.hill@example.com', 4),

(1037, 'Grace', 'Campbell', 'grace.campbell@example.com', 5),
(1038, 'Leo', 'Mitchell', 'leo.mitchell@example.com', 5),
(1039, 'Mariana', 'Roberts', 'mariana.roberts@example.com', 5),
(1040, 'Jack', 'Carter', 'jack.carter@example.com', 5),
(1041, 'Eliana', 'Phillips', 'eliana.phillips@example.com', 5),
(1042, 'Ryan', 'Evans', 'ryan.evans@example.com', 5),
(1043, 'Santiago', 'Turner', 'santiago.turner@example.com', 5),

(1044, 'Chloe', 'Parker', 'chloe.parker@example.com', 6),
(1045, 'Adrian', 'Collins', 'adrian.collins@example.com', 6),
(1046, 'Valeria', 'Edwards', 'valeria.edwards@example.com', 6),
(1047, 'Thomas', 'Stewart', 'thomas.stewart@example.com', 6),
(1048, 'Luciana', 'Morris', 'luciana.morris@example.com', 6),
(1049, 'Matthew', 'Rogers', 'matthew.rogers@example.com', 6),
(1050, 'Ana', 'Reed', 'ana.reed@example.com', 6);


INSERT INTO Employer
VALUES
(4001, 'Morgan Stanley', 201, 'careers@morganstanley.example', '212-555-1001'),
(4002, 'JPMorgan Chase', 201, 'careers@jpmorgan.example', '212-555-1002'),
(4003, 'Goldman Sachs', 201, 'careers@goldmansachs.example', '212-555-1003'),
(4004, 'Citigroup', 201, 'careers@citigroup.example', '212-555-1004'),
(4005, 'American Express', 201, 'careers@amex.example', '212-555-1005'),

(4006, 'Microsoft', 202, 'careers@microsoft.example', '212-555-1006'),
(4007, 'Google', 202, 'careers@google.example', '212-555-1007'),
(4008, 'Amazon', 202, 'careers@amazon.example', '212-555-1008'),
(4009, 'IBM', 202, 'careers@ibm.example', '212-555-1009'),
(4010, 'Adobe', 202, 'careers@adobe.example', '212-555-1010'),

(4011, 'Deloitte', 203, 'careers@deloitte.example', '212-555-1011'),
(4012, 'McKinsey and Company', 203, 'careers@mckinsey.example', '212-555-1012'),
(4013, 'Boston Consulting Group', 203, 'careers@bcg.example', '212-555-1013'),
(4014, 'Accenture', 203, 'careers@accenture.example', '212-555-1014'),

(4015, 'Pfizer', 204, 'careers@pfizer.example', '212-555-1015'),
(4016, 'Mount Sinai Health System', 204, 'careers@mountsinai.example', '212-555-1016'),
(4017, 'Johnson and Johnson', 204, 'careers@jnj.example', '212-555-1017'),

(4018, 'Ogilvy', 205, 'careers@ogilvy.example', '212-555-1018'),
(4019, 'Publicis Groupe', 205, 'careers@publicis.example', '212-555-1019'),
(4020, 'WPP', 205, 'careers@wpp.example', '212-555-1020'),

(4021, 'EY', 206, 'careers@ey.example', '212-555-1021'),
(4022, 'KPMG', 206, 'careers@kpmg.example', '212-555-1022'),
(4023, 'PwC', 206, 'careers@pwc.example', '212-555-1023'),

(4024, 'New York City Government', 207, 'careers@nycgov.example', '212-555-1024'),
(4025, 'United Nations', 207, 'careers@un.example', '212-555-1025'),
(4026, 'New York State Government', 207, 'careers@nysgov.example', '212-555-1026'),

(4027, 'Walmart', 208, 'careers@walmart.example', '212-555-1027'),
(4028, 'Target', 208, 'careers@target.example', '212-555-1028'),
(4029, 'Unilever', 208, 'careers@unilever.example', '212-555-1029'),
(4030, 'LVMH', 208, 'careers@lvmh.example', '212-555-1030');


INSERT INTO Recruiter
VALUES
(6001, 4001, 'Olivia', 'Mitchell', 'olivia.mitchell@recruiters.example', 'Campus Recruiter'),
(6002, 4001, 'Ethan', 'Clark', 'ethan.clark@recruiters.example', 'Talent Acquisition Manager'),

(6003, 4002, 'Sophia', 'Lewis', 'sophia.lewis@recruiters.example', 'University Recruiter'),
(6004, 4002, 'Noah', 'Walker', 'noah.walker@recruiters.example', 'Recruiting Specialist'),

(6005, 4003, 'Emma', 'Hall', 'emma.hall@recruiters.example', 'Campus Recruiting Manager'),
(6006, 4003, 'Liam', 'Young', 'liam.young@recruiters.example', 'Talent Acquisition Specialist'),

(6007, 4004, 'Ava', 'Allen', 'ava.allen@recruiters.example', 'University Relations Manager'),

(6008, 4005, 'Lucas', 'King', 'lucas.king@recruiters.example', 'Talent Acquisition Specialist'),

(6009, 4006, 'Isabella', 'Wright', 'isabella.wright@recruiters.example', 'University Recruiter'),
(6010, 4006, 'James', 'Scott', 'james.scott@recruiters.example', 'Technical Recruiter'),

(6011, 4007, 'Mia', 'Green', 'mia.green@recruiters.example', 'Campus Recruiter'),
(6012, 4007, 'Benjamin', 'Baker', 'benjamin.baker@recruiters.example', 'Talent Acquisition Manager'),

(6013, 4008, 'Charlotte', 'Adams', 'charlotte.adams@recruiters.example', 'University Recruiter'),
(6014, 4008, 'Henry', 'Nelson', 'henry.nelson@recruiters.example', 'Recruiting Specialist'),

(6015, 4009, 'Amelia', 'Carter', 'amelia.carter@recruiters.example', 'Campus Recruiter'),

(6016, 4010, 'Daniel', 'Turner', 'daniel.turner@recruiters.example', 'Talent Acquisition Manager'),

(6017, 4011, 'Grace', 'Phillips', 'grace.phillips@recruiters.example', 'Campus Recruiting Manager'),
(6018, 4011, 'Alexander', 'Campbell', 'alexander.campbell@recruiters.example', 'University Recruiter'),

(6019, 4012, 'Victoria', 'Parker', 'victoria.parker@recruiters.example', 'Consulting Recruiter'),

(6020, 4013, 'Sebastian', 'Evans', 'sebastian.evans@recruiters.example', 'Talent Acquisition Specialist'),

(6021, 4014, 'Chloe', 'Edwards', 'chloe.edwards@recruiters.example', 'University Relations Manager'),

(6022, 4015, 'Matthew', 'Collins', 'matthew.collins@recruiters.example', 'Campus Recruiter'),

(6023, 4016, 'Elena', 'Stewart', 'elena.stewart@recruiters.example', 'Talent Acquisition Specialist'),

(6024, 4017, 'Jack', 'Morris', 'jack.morris@recruiters.example', 'University Recruiter'),

(6025, 4018, 'Natalia', 'Rogers', 'natalia.rogers@recruiters.example', 'Marketing Recruiter'),
(6026, 4018, 'Ryan', 'Reed', 'ryan.reed@recruiters.example', 'Talent Acquisition Manager'),

(6027, 4019, 'Camila', 'Cook', 'camila.cook@recruiters.example', 'Campus Recruiter'),

(6028, 4020, 'Oliver', 'Morgan', 'oliver.morgan@recruiters.example', 'University Recruiter'),

(6029, 4021, 'Lucia', 'Bell', 'lucia.bell@recruiters.example', 'Campus Recruiting Manager'),
(6030, 4021, 'David', 'Murphy', 'david.murphy@recruiters.example', 'Recruiting Specialist'),

(6031, 4022, 'Andrea', 'Bailey', 'andrea.bailey@recruiters.example', 'University Recruiter'),

(6032, 4023, 'Thomas', 'Rivera', 'thomas.rivera@recruiters.example', 'Talent Acquisition Manager'),

(6033, 4024, 'Valeria', 'Cooper', 'valeria.cooper@recruiters.example', 'Government Recruitment Specialist'),

(6034, 4025, 'Adrian', 'Richardson', 'adrian.richardson@recruiters.example', 'International Recruitment Officer'),

(6035, 4026, 'Mariana', 'Cox', 'mariana.cox@recruiters.example', 'Public Sector Recruiter'),

(6036, 4027, 'Joseph', 'Howard', 'joseph.howard@recruiters.example', 'University Recruiter'),

(6037, 4028, 'Gabriela', 'Ward', 'gabriela.ward@recruiters.example', 'Talent Acquisition Specialist'),

(6038, 4029, 'Santiago', 'Torres', 'santiago.torres@recruiters.example', 'Campus Recruiter'),

(6039, 4030, 'Ana', 'Peterson', 'ana.peterson@recruiters.example', 'Talent Acquisition Manager'),

(6040, 4030, 'Leo', 'Gray', 'leo.gray@recruiters.example', 'Recruiting Specialist');



INSERT INTO JobPosting
VALUES
-- FINANCIAL SERVICES
(5001, 4001, 'Financial Analyst Intern', 'Internship', '2025-09-10', '2025-11-30', 'Closed', 'Handshake'),
(5002, 4001, 'Investment Banking Analyst', 'Full-Time', '2025-10-01', '2026-01-15', 'Filled', 'Company Website'),

(5003, 4002, 'Risk Management Intern', 'Internship', '2025-09-15', '2025-12-15', 'Closed', 'Handshake'),
(5004, 4002, 'Business Analyst', 'Full-Time', '2025-11-01', '2026-02-28', 'Filled', 'Handshake'),

(5005, 4003, 'Summer Finance Intern', 'Internship', '2025-10-05', '2026-01-31', 'Closed', 'Handshake'),
(5006, 4003, 'Investment Research Analyst', 'Full-Time', '2025-11-15', '2026-03-15', 'Filled', 'Company Website'),

(5007, 4004, 'Corporate Banking Intern', 'Internship', '2025-10-10', '2026-01-15', 'Closed', 'Handshake'),
(5008, 4004, 'Financial Reporting Analyst', 'Full-Time', '2025-12-01', '2026-04-01', 'Open', 'Handshake'),

(5009, 4005, 'Business Intelligence Intern', 'Internship', '2025-10-20', '2026-02-15', 'Closed', 'Company Website'),
(5010, 4005, 'Credit Risk Analyst', 'Full-Time', '2026-01-10', '2026-04-30', 'Open', 'Handshake'),

-- TECHNOLOGY
(5011, 4006, 'Data Analyst Intern', 'Internship', '2025-09-20', '2025-12-20', 'Closed', 'Handshake'),
(5012, 4006, 'Product Manager', 'Full-Time', '2025-11-10', '2026-03-01', 'Filled', 'Company Website'),

(5013, 4007, 'Business Intelligence Intern', 'Internship', '2025-10-01', '2026-01-15', 'Closed', 'Handshake'),
(5014, 4007, 'Data Scientist', 'Full-Time', '2025-12-10', '2026-04-15', 'Open', 'Company Website'),

(5015, 4008, 'Operations Analyst Intern', 'Internship', '2025-09-25', '2026-01-10', 'Closed', 'Handshake'),
(5016, 4008, 'Program Manager', 'Full-Time', '2025-11-20', '2026-03-30', 'Filled', 'Handshake'),

(5017, 4009, 'Technology Consulting Intern', 'Internship', '2025-10-15', '2026-02-15', 'Closed', 'Handshake'),
(5018, 4009, 'IT Business Analyst', 'Full-Time', '2026-01-05', '2026-05-15', 'Open', 'Company Website'),

(5019, 4010, 'Marketing Analytics Intern', 'Internship', '2025-11-01', '2026-02-28', 'Closed', 'Handshake'),
(5020, 4010, 'Digital Strategy Manager', 'Full-Time', '2026-01-15', '2026-05-30', 'Open', 'Company Website'),

-- CONSULTING
(5021, 4011, 'Consulting Summer Intern', 'Internship', '2025-09-15', '2025-12-15', 'Closed', 'Handshake'),
(5022, 4011, 'Business Technology Analyst', 'Full-Time', '2025-10-25', '2026-02-15', 'Filled', 'Handshake'),

(5023, 4012, 'Summer Business Analyst', 'Internship', '2025-10-01', '2026-01-31', 'Closed', 'Company Website'),
(5024, 4012, 'Associate Consultant', 'Full-Time', '2025-12-01', '2026-04-30', 'Open', 'Handshake'),

(5025, 4013, 'Strategy Consulting Intern', 'Internship', '2025-10-15', '2026-02-15', 'Closed', 'Handshake'),
(5026, 4013, 'Management Consultant', 'Full-Time', '2026-01-01', '2026-05-15', 'Open', 'Company Website'),

(5027, 4014, 'Technology Consulting Intern', 'Internship', '2025-11-01', '2026-03-01', 'Closed', 'Handshake'),
(5028, 4014, 'Strategy Analyst', 'Full-Time', '2026-01-20', '2026-05-30', 'Open', 'Handshake'),

-- HEALTHCARE
(5029, 4015, 'Healthcare Data Intern', 'Internship', '2025-10-05', '2026-01-31', 'Closed', 'Handshake'),
(5030, 4015, 'Business Operations Analyst', 'Full-Time', '2025-12-15', '2026-04-30', 'Open', 'Company Website'),

(5031, 4016, 'Healthcare Administration Intern', 'Internship', '2025-10-20', '2026-02-15', 'Closed', 'Handshake'),
(5032, 4016, 'Financial Planning Analyst', 'Full-Time', '2026-01-10', '2026-05-15', 'Open', 'Handshake'),

(5033, 4017, 'Supply Chain Intern', 'Internship', '2025-11-01', '2026-03-01', 'Closed', 'Company Website'),
(5034, 4017, 'Business Development Analyst', 'Full-Time', '2026-01-25', '2026-05-30', 'Open', 'Handshake'),

-- MARKETING AND ADVERTISING
(5035, 4018, 'Digital Marketing Intern', 'Internship', '2025-09-20', '2025-12-20', 'Closed', 'Handshake'),
(5036, 4018, 'Account Executive', 'Full-Time', '2025-11-15', '2026-03-15', 'Filled', 'Company Website'),

(5037, 4019, 'Media Planning Intern', 'Internship', '2025-10-10', '2026-02-10', 'Closed', 'Handshake'),
(5038, 4019, 'Marketing Strategy Analyst', 'Full-Time', '2026-01-05', '2026-05-15', 'Open', 'Handshake'),

(5039, 4020, 'Advertising Analytics Intern', 'Internship', '2025-11-05', '2026-03-05', 'Closed', 'Company Website'),
(5040, 4020, 'Brand Strategy Manager', 'Full-Time', '2026-02-01', '2026-06-30', 'Open', 'Handshake'),

-- ACCOUNTING
(5041, 4021, 'Audit Intern', 'Internship', '2025-09-15', '2025-12-15', 'Closed', 'Handshake'),
(5042, 4021, 'Tax Associate', 'Full-Time', '2025-11-01', '2026-03-01', 'Filled', 'Company Website'),

(5043, 4022, 'Advisory Intern', 'Internship', '2025-10-01', '2026-01-31', 'Closed', 'Handshake'),
(5044, 4022, 'Financial Advisory Associate', 'Full-Time', '2026-01-15', '2026-05-15', 'Open', 'Handshake'),

(5045, 4023, 'Assurance Intern', 'Internship', '2025-10-15', '2026-02-15', 'Closed', 'Company Website'),
(5046, 4023, 'Accounting Consultant', 'Full-Time', '2026-02-01', '2026-06-30', 'Open', 'Handshake'),

-- GOVERNMENT AND PUBLIC ADMINISTRATION
(5047, 4024, 'Public Policy Intern', 'Internship', '2025-10-01', '2026-01-31', 'Closed', 'Handshake'),
(5048, 4024, 'Budget Analyst', 'Full-Time', '2025-12-01', '2026-04-30', 'Open', 'Company Website'),

(5049, 4025, 'International Affairs Intern', 'Internship', '2025-10-15', '2026-02-15', 'Closed', 'Company Website'),
(5050, 4025, 'Program Management Officer', 'Full-Time', '2026-01-15', '2026-05-30', 'Open', 'Handshake'),

(5051, 4026, 'Government Finance Intern', 'Internship', '2025-11-01', '2026-03-01', 'Closed', 'Handshake'),
(5052, 4026, 'Public Administration Analyst', 'Full-Time', '2026-02-01', '2026-06-30', 'Open', 'Company Website'),

-- RETAIL AND CONSUMER GOODS
(5053, 4027, 'Retail Operations Intern', 'Internship', '2025-09-25', '2025-12-25', 'Closed', 'Handshake'),
(5054, 4027, 'Supply Chain Analyst', 'Full-Time', '2025-11-20', '2026-03-30', 'Filled', 'Company Website'),

(5055, 4028, 'Merchandising Intern', 'Internship', '2025-10-10', '2026-02-10', 'Closed', 'Handshake'),
(5056, 4028, 'Business Planning Analyst', 'Full-Time', '2026-01-10', '2026-05-15', 'Open', 'Handshake'),

(5057, 4029, 'Consumer Insights Intern', 'Internship', '2025-10-20', '2026-02-20', 'Closed', 'Company Website'),
(5058, 4029, 'Brand Manager', 'Full-Time', '2026-01-25', '2026-06-15', 'Open', 'Handshake'),

(5059, 4030, 'Luxury Marketing Intern', 'Internship', '2025-11-05', '2026-03-05', 'Closed', 'Handshake'),
(5060, 4030, 'Retail Business Analyst', 'Full-Time', '2026-02-15', '2026-07-15', 'Open', 'Company Website');



INSERT INTO EventRegistration 
VALUES

-- Event 301
(1001, 301, '2025-09-10'),
(1002, 301, '2025-09-11'),
(1003, 301, '2025-09-12'),
(1004, 301, '2025-09-13'),
(1005, 301, '2025-09-14'),
(1006, 301, '2025-09-15'),
(1007, 301, '2025-09-16'),

-- Event 302
(1008, 302, '2025-09-17'),
(1009, 302, '2025-09-18'),
(1010, 302, '2025-09-19'),
(1011, 302, '2025-09-20'),
(1012, 302, '2025-09-21'),
(1013, 302, '2025-09-22'),
(1014, 302, '2025-09-23'),

-- Event 303
(1015, 303, '2025-09-30'),
(1016, 303, '2025-10-01'),
(1017, 303, '2025-10-02'),
(1018, 303, '2025-10-03'),
(1019, 303, '2025-10-04'),
(1020, 303, '2025-10-05'),
(1021, 303, '2025-10-06'),

-- Event 304
(1022, 304, '2025-10-08'),
(1023, 304, '2025-10-09'),
(1024, 304, '2025-10-10'),
(1025, 304, '2025-10-11'),
(1026, 304, '2025-10-12'),
(1027, 304, '2025-10-13'),
(1028, 304, '2025-10-14'),

-- Event 305
(1029, 305, '2025-10-15'),
(1030, 305, '2025-10-16'),
(1031, 305, '2025-10-17'),
(1032, 305, '2025-10-18'),
(1033, 305, '2025-10-19'),
(1034, 305, '2025-10-20'),
(1035, 305, '2025-10-21'),

-- Event 306
(1036, 306, '2025-10-28'),
(1037, 306, '2025-10-29'),
(1038, 306, '2025-10-30'),
(1039, 306, '2025-10-31'),
(1040, 306, '2025-11-01'),
(1041, 306, '2025-11-02'),
(1042, 306, '2025-11-03'),

-- Event 307
(1043, 307, '2025-11-05'),
(1044, 307, '2025-11-06'),
(1045, 307, '2025-11-07'),
(1046, 307, '2025-11-08'),
(1047, 307, '2025-11-09'),
(1048, 307, '2025-11-10'),
(1049, 307, '2025-11-11'),

-- Event 308
(1050, 308, '2025-11-25'),
(1001, 308, '2025-11-26'),
(1002, 308, '2025-11-27'),
(1003, 308, '2025-11-28'),
(1004, 308, '2025-11-29'),
(1005, 308, '2025-11-30'),
(1006, 308, '2025-12-01'),

-- Event 309
(1007, 309, '2026-01-28'),
(1008, 309, '2026-01-29'),
(1009, 309, '2026-01-30'),
(1010, 309, '2026-01-31'),
(1011, 309, '2026-02-01'),
(1012, 309, '2026-02-02'),
(1013, 309, '2026-02-03'),

-- Event 310
(1014, 310, '2026-02-04'),
(1015, 310, '2026-02-05'),
(1016, 310, '2026-02-06'),
(1017, 310, '2026-02-07'),
(1018, 310, '2026-02-08'),
(1019, 310, '2026-02-09'),
(1020, 310, '2026-02-10'),

-- Event 311
(1021, 311, '2026-02-18'),
(1022, 311, '2026-02-19'),
(1023, 311, '2026-02-20'),
(1024, 311, '2026-02-21'),
(1025, 311, '2026-02-22'),
(1026, 311, '2026-02-23'),
(1027, 311, '2026-02-24'),

-- Event 312
(1028, 312, '2026-03-02'),
(1029, 312, '2026-03-03'),
(1030, 312, '2026-03-04'),
(1031, 312, '2026-03-05'),
(1032, 312, '2026-03-06'),
(1033, 312, '2026-03-07'),
(1034, 312, '2026-03-08'),

-- Event 313
(1035, 313, '2026-03-11'),
(1036, 313, '2026-03-12'),
(1037, 313, '2026-03-13'),
(1038, 313, '2026-03-14'),
(1039, 313, '2026-03-15'),
(1040, 313, '2026-03-16'),
(1041, 313, '2026-03-17'),

-- Event 314
(1042, 314, '2026-04-01'),
(1043, 314, '2026-04-02'),
(1044, 314, '2026-04-03'),
(1045, 314, '2026-04-04'),
(1046, 314, '2026-04-05'),
(1047, 314, '2026-04-06'),
(1048, 314, '2026-04-07'),

-- Event 315
(1049, 315, '2026-04-15'),
(1050, 315, '2026-04-16'),
(1001, 315, '2026-04-17'),
(1002, 315, '2026-04-18'),
(1003, 315, '2026-04-19'),
(1004, 315, '2026-04-20'),

-- Event 316
(1005, 316, '2026-04-29'),
(1006, 316, '2026-04-30'),
(1007, 316, '2026-05-01'),
(1008, 316, '2026-05-02'),
(1009, 316, '2026-05-03'),
(1010, 316, '2026-05-04');



INSERT INTO EventAttendance
VALUES
-- Event 301
(1001, 301, '09:02:00'),
(1002, 301, '09:05:00'),
(1003, 301, '09:08:00'),
(1004, 301, '09:12:00'),
(1005, 301, '09:15:00'),

-- Event 302
(1008, 302, '14:02:00'),
(1009, 302, '14:05:00'),
(1010, 302, '14:08:00'),
(1011, 302, '14:12:00'),
(1012, 302, '14:15:00'),

-- Event 303
(1015, 303, '17:02:00'),
(1016, 303, '17:05:00'),
(1017, 303, '17:08:00'),
(1018, 303, '17:12:00'),
(1019, 303, '17:15:00'),

-- Event 304
(1022, 304, '12:02:00'),
(1023, 304, '12:05:00'),
(1024, 304, '12:08:00'),
(1025, 304, '12:12:00'),
(1026, 304, '12:15:00'),

-- Event 305
(1029, 305, '15:02:00'),
(1030, 305, '15:05:00'),
(1031, 305, '15:08:00'),
(1032, 305, '15:12:00'),
(1033, 305, '15:15:00'),

-- Event 306
(1036, 306, '17:02:00'),
(1037, 306, '17:05:00'),
(1038, 306, '17:08:00'),
(1039, 306, '17:12:00'),
(1040, 306, '17:15:00'),

-- Event 307
(1043, 307, '16:02:00'),
(1044, 307, '16:05:00'),
(1045, 307, '16:08:00'),
(1046, 307, '16:12:00'),
(1047, 307, '16:15:00'),

-- Event 308
(1050, 308, '12:02:00'),
(1001, 308, '12:05:00'),
(1002, 308, '12:08:00'),
(1003, 308, '12:12:00'),
(1004, 308, '12:15:00'),

-- Event 309
(1007, 309, '09:02:00'),
(1008, 309, '09:05:00'),
(1009, 309, '09:08:00'),
(1010, 309, '09:12:00'),
(1011, 309, '09:15:00'),

-- Event 310
(1014, 310, '14:02:00'),
(1015, 310, '14:05:00'),
(1016, 310, '14:08:00'),
(1017, 310, '14:12:00'),
(1018, 310, '14:15:00'),

-- Event 311
(1021, 311, '17:02:00'),
(1022, 311, '17:05:00'),
(1023, 311, '17:08:00'),
(1024, 311, '17:12:00'),
(1025, 311, '17:15:00'),

-- Event 312
(1028, 312, '12:02:00'),
(1029, 312, '12:05:00'),
(1030, 312, '12:08:00'),
(1031, 312, '12:12:00'),
(1032, 312, '12:15:00'),

-- Event 313
(1035, 313, '16:02:00'),
(1036, 313, '16:05:00'),
(1037, 313, '16:08:00'),
(1038, 313, '16:12:00'),
(1039, 313, '16:15:00'),

-- Event 314
(1042, 314, '14:02:00'),
(1043, 314, '14:05:00'),
(1044, 314, '14:08:00'),
(1045, 314, '14:12:00'),
(1046, 314, '14:15:00'),

-- Event 315
(1049, 315, '09:02:00'),
(1050, 315, '09:05:00'),
(1001, 315, '09:08:00'),
(1002, 315, '09:12:00'),
(1003, 315, '09:15:00'),

-- Event 316
(1005, 316, '17:02:00'),
(1006, 316, '17:05:00'),
(1007, 316, '17:08:00'),
(1008, 316, '17:12:00'),
(1009, 316, '17:15:00');



INSERT INTO CareerAppointment
VALUES
(7001, 1001, 101, '2025-09-12', '10:00:00', 'Resume Review', 'Room 12-150', 'Completed'),
(7002, 1002, 102, '2025-09-15', '11:00:00', 'Career Coaching', 'Room 12-151', 'Completed'),
(7003, 1003, 103, '2025-09-18', '14:00:00', 'Interview Preparation', 'Room 12-152', 'Completed'),
(7004, 1004, 104, '2025-09-22', '13:00:00', 'Career Exploration', 'Room 12-153', 'Completed'),
(7005, 1005, 105, '2025-09-25', '15:00:00', 'Resume Review', 'Room 12-154', 'No-show'),
(7006, 1006, 106, '2025-09-29', '10:30:00', 'Networking Strategies', 'Room 12-155', 'Completed'),
(7007, 1007, 107, '2025-10-02', '11:30:00', 'Career Coaching', 'Room 12-156', 'Completed'),
(7008, 1008, 108, '2025-10-06', '14:30:00', 'International Student Career Support', 'Room 12-157', 'Completed'),
(7009, 1009, 101, '2025-10-09', '10:00:00', 'Resume Review', 'Room 12-150', 'Cancelled'),
(7010, 1010, 102, '2025-10-13', '11:00:00', 'Interview Preparation', 'Room 12-151', 'Completed'),

(7011, 1011, 104, '2025-10-16', '13:00:00', 'Finance Career Coaching', 'Room 12-153', 'Completed'),
(7012, 1012, 104, '2025-10-20', '14:00:00', 'Resume Review', 'Room 12-153', 'Completed'),
(7013, 1013, 106, '2025-10-23', '15:00:00', 'Networking Strategies', 'Room 12-155', 'Completed'),
(7014, 1014, 103, '2025-10-27', '10:30:00', 'Interview Preparation', 'Room 12-152', 'Scheduled'),
(7015, 1015, 101, '2025-10-30', '11:30:00', 'Resume Review', 'Room 12-150', 'Completed'),
(7016, 1016, 104, '2025-11-03', '14:30:00', 'Finance Career Coaching', 'Room 12-153', 'Completed'),
(7017, 1017, 102, '2025-11-06', '10:00:00', 'Career Coaching', 'Room 12-151', 'No-show'),
(7018, 1018, 103, '2025-11-10', '11:00:00', 'Interview Preparation', 'Room 12-152', 'Completed'),
(7019, 1019, 106, '2025-11-13', '13:00:00', 'Networking Strategies', 'Room 12-155', 'Completed'),
(7020, 1020, 107, '2025-11-17', '14:00:00', 'Marketing Career Coaching', 'Room 12-156', 'Completed'),

(7021, 1021, 107, '2025-11-20', '15:00:00', 'Resume Review', 'Room 12-156', 'Completed'),
(7022, 1022, 103, '2025-11-24', '10:30:00', 'Interview Preparation', 'Room 12-152', 'Completed'),
(7023, 1023, 107, '2025-12-01', '11:30:00', 'Marketing Career Coaching', 'Room 12-156', 'Cancelled'),
(7024, 1024, 101, '2025-12-04', '14:30:00', 'Resume Review', 'Room 12-150', 'Completed'),
(7025, 1025, 102, '2025-12-08', '10:00:00', 'Career Coaching', 'Room 12-151', 'Completed'),
(7026, 1026, 103, '2025-12-11', '11:00:00', 'Interview Preparation', 'Room 12-152', 'Completed'),
(7027, 1027, 107, '2025-12-15', '13:00:00', 'Marketing Career Coaching', 'Room 12-156', 'Scheduled'),
(7028, 1028, 101, '2025-12-18', '14:00:00', 'Resume Review', 'Room 12-150', 'Completed'),
(7029, 1029, 108, '2026-01-12', '15:00:00', 'International Student Career Support', 'Room 12-157', 'Completed'),
(7030, 1030, 105, '2026-01-15', '10:30:00', 'Resume Review', 'Room 12-154', 'Completed'),

(7031, 1031, 105, '2026-01-20', '11:30:00', 'Accounting Career Coaching', 'Room 12-154', 'Completed'),
(7032, 1032, 102, '2026-01-22', '14:30:00', 'Career Coaching', 'Room 12-151', 'No-show'),
(7033, 1033, 105, '2026-01-26', '10:00:00', 'Resume Review', 'Room 12-154', 'Completed'),
(7034, 1034, 103, '2026-01-29', '11:00:00', 'Interview Preparation', 'Room 12-152', 'Completed'),
(7035, 1035, 105, '2026-02-02', '13:00:00', 'Accounting Career Coaching', 'Room 12-154', 'Completed'),
(7036, 1036, 106, '2026-02-05', '14:00:00', 'Networking Strategies', 'Room 12-155', 'Completed'),
(7037, 1037, 106, '2026-02-09', '15:00:00', 'Technology Career Coaching', 'Room 12-155', 'Completed'),
(7038, 1038, 103, '2026-02-12', '10:30:00', 'Interview Preparation', 'Room 12-152', 'Scheduled'),
(7039, 1039, 106, '2026-02-16', '11:30:00', 'Networking Strategies', 'Room 12-155', 'Completed'),
(7040, 1040, 102, '2026-02-19', '14:30:00', 'Career Coaching', 'Room 12-151', 'Completed'),

(7041, 1041, 108, '2026-02-23', '10:00:00', 'International Student Career Support', 'Room 12-157', 'Completed'),
(7042, 1042, 107, '2026-02-26', '11:00:00', 'Marketing Career Coaching', 'Room 12-156', 'Completed'),
(7043, 1043, 106, '2026-03-02', '13:00:00', 'Technology Career Coaching', 'Room 12-155', 'Completed'),
(7044, 1044, 108, '2026-03-05', '14:00:00', 'Career Exploration', 'Room 12-157', 'Completed'),
(7045, 1045, 108, '2026-03-09', '15:00:00', 'Career Coaching', 'Room 12-157', 'No-show'),
(7046, 1046, 108, '2026-03-12', '10:30:00', 'Career Exploration', 'Room 12-157', 'Completed'),
(7047, 1047, 101, '2026-03-16', '11:30:00', 'Resume Review', 'Room 12-150', 'Completed'),
(7048, 1048, 102, '2026-03-19', '14:30:00', 'Career Coaching', 'Room 12-151', 'Completed'),
(7049, 1049, 108, '2026-03-23', '10:00:00', 'International Student Career Support', 'Room 12-157', 'Completed'),
(7050, 1050, 108, '2026-03-26', '11:00:00', 'Career Exploration', 'Room 12-157', 'Completed'),

(7051, 1001, 101, '2026-04-02', '13:00:00', 'Interview Preparation', 'Room 12-150', 'Completed'),
(7052, 1002, 102, '2026-04-06', '14:00:00', 'Resume Review', 'Room 12-151', 'Completed'),
(7053, 1003, 103, '2026-04-09', '15:00:00', 'Interview Preparation', 'Room 12-152', 'Completed'),
(7054, 1011, 104, '2026-04-13', '10:30:00', 'Finance Career Coaching', 'Room 12-153', 'Completed'),
(7055, 1012, 104, '2026-04-16', '11:30:00', 'Resume Review', 'Room 12-153', 'Scheduled'),
(7056, 1020, 107, '2026-04-20', '14:30:00', 'Marketing Career Coaching', 'Room 12-156', 'Completed'),
(7057, 1029, 105, '2026-04-23', '10:00:00', 'Interview Preparation', 'Room 12-154', 'Completed'),
(7058, 1037, 106, '2026-04-27', '11:00:00', 'Technology Career Coaching', 'Room 12-155', 'Completed'),
(7059, 1044, 108, '2026-05-04', '13:00:00', 'Career Exploration', 'Room 12-157', 'Completed'),
(7060, 1050, 108, '2026-05-07', '14:00:00', 'International Student Career Support', 'Room 12-157', 'Scheduled');

INSERT INTO Application
VALUES
(8001, 1001, 5001, '2025-09-15', 'Submitted'),
(8002, 1002, 5002, '2025-09-18', 'Under Review'),
(8003, 1003, 5003, '2025-09-22', 'Interviewing'),
(8004, 1004, 5004, '2025-09-25', 'Rejected'),
(8005, 1005, 5005, '2025-09-29', 'Submitted'),
(8006, 1006, 5006, '2025-10-02', 'Under Review'),
(8007, 1007, 5007, '2025-10-06', 'Interviewing'),
(8008, 1008, 5008, '2025-10-09', 'Rejected'),
(8009, 1009, 5009, '2025-10-13', 'Submitted'),
(8010, 1010, 5010, '2025-10-16', 'Under Review'),

(8011, 1011, 5011, '2025-10-20', 'Interviewing'),
(8012, 1012, 5012, '2025-10-23', 'Rejected'),
(8013, 1013, 5013, '2025-10-27', 'Submitted'),
(8014, 1014, 5014, '2025-10-30', 'Under Review'),
(8015, 1015, 5015, '2025-11-03', 'Interviewing'),
(8016, 1016, 5016, '2025-11-06', 'Rejected'),
(8017, 1017, 5017, '2025-11-10', 'Submitted'),
(8018, 1018, 5018, '2025-11-13', 'Under Review'),
(8019, 1019, 5019, '2025-11-17', 'Interviewing'),
(8020, 1020, 5020, '2025-11-20', 'Rejected'),

(8021, 1021, 5021, '2025-11-24', 'Submitted'),
(8022, 1022, 5022, '2025-11-27', 'Under Review'),
(8023, 1023, 5023, '2025-12-01', 'Interviewing'),
(8024, 1024, 5024, '2025-12-04', 'Rejected'),
(8025, 1025, 5025, '2025-12-08', 'Submitted'),
(8026, 1026, 5026, '2025-12-11', 'Under Review'),
(8027, 1027, 5027, '2025-12-15', 'Interviewing'),
(8028, 1028, 5028, '2025-12-18', 'Rejected'),
(8029, 1029, 5029, '2026-01-12', 'Submitted'),
(8030, 1030, 5030, '2026-01-15', 'Under Review'),

(8031, 1031, 5031, '2026-01-19', 'Interviewing'),
(8032, 1032, 5032, '2026-01-22', 'Rejected'),
(8033, 1033, 5033, '2026-01-26', 'Submitted'),
(8034, 1034, 5034, '2026-01-29', 'Under Review'),
(8035, 1035, 5035, '2026-02-02', 'Interviewing'),
(8036, 1036, 5036, '2026-02-05', 'Rejected'),
(8037, 1037, 5037, '2026-02-09', 'Submitted'),
(8038, 1038, 5038, '2026-02-12', 'Under Review'),
(8039, 1039, 5039, '2026-02-16', 'Interviewing'),
(8040, 1040, 5040, '2026-02-19', 'Rejected'),

(8041, 1041, 5041, '2026-02-23', 'Submitted'),
(8042, 1042, 5042, '2026-02-26', 'Under Review'),
(8043, 1043, 5043, '2026-03-02', 'Interviewing'),
(8044, 1044, 5044, '2026-03-05', 'Rejected'),
(8045, 1045, 5045, '2026-03-09', 'Submitted'),
(8046, 1046, 5046, '2026-03-16', 'Submitted'),
(8047, 1047, 5047, '2026-03-18', 'Under Review'),
(8048, 1048, 5048, '2026-03-20', 'Interviewing'),
(8049, 1049, 5049, '2026-03-23', 'Rejected'),
(8050, 1050, 5050, '2026-03-25', 'Submitted'),
(8051, 1001, 5051, '2026-03-27', 'Interviewing'),
(8052, 1002, 5052, '2026-03-30', 'Offer Received'),
(8053, 1003, 5053, '2026-04-01', 'Under Review'),
(8054, 1004, 5054, '2026-04-03', 'Rejected'),
(8055, 1005, 5055, '2026-04-06', 'Interviewing'),
(8056, 1006, 5056, '2026-04-08', 'Submitted'),
(8057, 1007, 5057, '2026-04-10', 'Offer Received'),
(8058, 1008, 5058, '2026-04-13', 'Under Review'),
(8059, 1009, 5059, '2026-04-15', 'Withdrawn'),
(8060, 1010, 5060, '2026-04-17', 'Interviewing'),
(8061, 1002, 5001, '2026-04-20', 'Offer Received'),
(8062, 1003, 5002, '2026-04-21', 'Interviewing'),
(8063, 1004, 5003, '2026-04-22', 'Under Review'),
(8064, 1005, 5004, '2026-04-23', 'Rejected'),
(8065, 1006, 5005, '2026-04-24', 'Submitted'),
(8066, 1007, 5006, '2026-04-25', 'Interviewing'),
(8067, 1008, 5007, '2026-04-27', 'Offer Received'),
(8068, 1009, 5008, '2026-04-28', 'Under Review'),
(8069, 1010, 5009, '2026-04-29', 'Rejected'),
(8070, 1011, 5010, '2026-04-30', 'Submitted'),
(8071, 1012, 5011, '2026-05-01', 'Interviewing'),
(8072, 1013, 5012, '2026-05-04', 'Offer Received'),
(8073, 1014, 5013, '2026-05-05', 'Under Review'),
(8074, 1015, 5014, '2026-05-06', 'Rejected'),
(8075, 1016, 5015, '2026-05-07', 'Submitted'),
(8076, 1017, 5016, '2026-05-08', 'Interviewing'),
(8077, 1018, 5017, '2026-05-11', 'Under Review'),
(8078, 1019, 5018, '2026-05-12', 'Withdrawn'),
(8079, 1020, 5019, '2026-05-13', 'Rejected'),
(8080, 1021, 5020, '2026-05-14', 'Submitted'),
(8081, 1022, 5021, '2026-05-15', 'Interviewing'),
(8082, 1023, 5022, '2026-05-18', 'Offer Received'),
(8083, 1024, 5023, '2026-05-19', 'Under Review'),
(8084, 1025, 5024, '2026-05-20', 'Rejected'),
(8085, 1026, 5025, '2026-05-21', 'Submitted'),
(8086, 1027, 5026, '2026-05-22', 'Interviewing'),
(8087, 1028, 5027, '2026-05-25', 'Under Review'),
(8088, 1029, 5028, '2026-05-26', 'Rejected'),
(8089, 1030, 5029, '2026-05-27', 'Submitted'),
(8090, 1031, 5030, '2026-05-28', 'Offer Received');



INSERT INTO Interview
VALUES
-- First-round interviews
(9001, 8003, 1, '2025-10-02', 'New York Office', 'In Person', 'Completed'),
(9002, 8007, 1, '2025-10-15', 'Zoom', 'Online', 'Completed'),
(9003, 8011, 1, '2025-10-29', 'New York Office', 'In Person', 'Completed'),
(9004, 8015, 1, '2025-11-12', 'Microsoft Teams', 'Online', 'Completed'),
(9005, 8019, 1, '2025-11-26', 'New York Office', 'In Person', 'Completed'),
(9006, 8023, 1, '2025-12-10', 'Zoom', 'Online', 'Completed'),
(9007, 8027, 1, '2025-12-22', 'Phone', 'Phone', 'Completed'),
(9008, 8031, 1, '2026-01-28', 'New York Office', 'In Person', 'Completed'),
(9009, 8035, 1, '2026-02-11', 'Zoom', 'Online', 'Completed'),
(9010, 8039, 1, '2026-02-25', 'New York Office', 'In Person', 'Completed'),
(9011, 8043, 1, '2026-03-11', 'Microsoft Teams', 'Online', 'Completed'),
(9012, 8048, 1, '2026-03-30', 'New York Office', 'In Person', 'Completed'),
(9013, 8052, 1, '2026-04-25', 'Zoom', 'Online', 'Completed'),
(9014, 8055, 1, '2026-04-15', 'New York Office', 'In Person', 'Completed'),
(9015, 8057, 1, '2026-04-20', 'Microsoft Teams', 'Online', 'Completed'),
(9016, 8060, 1, '2026-04-27', 'Phone', 'Phone', 'Completed'),
(9017, 8061, 1, '2026-04-30', 'New York Office', 'In Person', 'Completed'),
(9018, 8062, 1, '2026-05-01', 'Zoom', 'Online', 'Completed'),
(9019, 8066, 1, '2026-05-05', 'New York Office', 'In Person', 'Completed'),
(9020, 8067, 1, '2026-05-07', 'Microsoft Teams', 'Online', 'Completed'),
(9021, 8071, 1, '2026-05-11', 'Phone', 'Phone', 'Completed'),
(9022, 8072, 1, '2026-05-14', 'New York Office', 'In Person', 'Completed'),
(9023, 8076, 1, '2026-05-18', 'Zoom', 'Online', 'Completed'),
(9024, 8081, 1, '2026-05-25', 'New York Office', 'In Person', 'Scheduled'),
(9025, 8082, 1, '2026-05-28', 'Microsoft Teams', 'Online', 'Completed'),
(9026, 8086, 1, '2026-06-01', 'Phone', 'Phone', 'Scheduled'),
(9027, 8090, 1, '2026-06-08', 'New York Office', 'In Person', 'Completed'),

-- Second-round interviews
(9028, 8003, 2, '2025-10-09', 'New York Office', 'In Person', 'Completed'),
(9029, 8007, 2, '2025-10-22', 'Zoom', 'Online', 'Completed'),
(9030, 8011, 2, '2025-11-05', 'New York Office', 'In Person', 'Completed'),
(9031, 8015, 2, '2025-11-19', 'Microsoft Teams', 'Online', 'Completed'),
(9032, 8019, 2, '2025-12-03', 'New York Office', 'In Person', 'Completed'),
(9033, 8023, 2, '2025-12-17', 'Zoom', 'Online', 'Completed'),
(9034, 8027, 2, '2026-01-05', 'Phone', 'Phone', 'Completed'),
(9035, 8031, 2, '2026-02-04', 'New York Office', 'In Person', 'Completed'),
(9036, 8035, 2, '2026-02-18', 'Zoom', 'Online', 'Completed'),
(9037, 8039, 2, '2026-03-04', 'New York Office', 'In Person', 'Completed'),
(9038, 8043, 2, '2026-03-18', 'Microsoft Teams', 'Online', 'Completed'),
(9039, 8048, 2, '2026-04-06', 'New York Office', 'In Person', 'Completed'),
(9040, 8052, 2, '2026-05-01', 'Zoom', 'Online', 'Completed'),
(9041, 8055, 2, '2026-04-22', 'New York Office', 'In Person', 'Completed'),
(9042, 8057, 2, '2026-04-27', 'Microsoft Teams', 'Online', 'Completed'),
(9043, 8060, 2, '2026-05-04', 'Phone', 'Phone', 'Completed'),
(9044, 8061, 2, '2026-05-07', 'New York Office', 'In Person', 'Completed'),
(9045, 8062, 2, '2026-05-08', 'Zoom', 'Online', 'Completed');



INSERT INTO JobOffer
VALUES
(10001, 8052, '2026-05-06', 'Accepted', '2026-07-06'),
(10002, 8057, '2026-05-04', 'Accepted', '2026-07-13'),
(10003, 8061, '2026-05-12', 'Declined', '2026-07-20'),
(10004, 8067, '2026-05-15', 'Pending', '2026-08-03'),
(10005, 8072, '2026-05-20', 'Accepted', '2026-07-27'),
(10006, 8082, '2026-06-04', 'Declined', '2026-08-10'),
(10007, 8090, '2026-06-15', 'Pending', '2026-08-17');


INSERT INTO JobDecision
VALUES
(11001, 10001, 'Accepted', '2026-05-10'),
(11002, 10002, 'Accepted', '2026-05-08'),
(11003, 10003, 'Declined', '2026-05-16'),
(11004, 10005, 'Accepted', '2026-05-23'),
(11005, 10006, 'Declined', '2026-06-08');


INSERT INTO RecruiterJobPosting
VALUES
(6001, 5001),
(6001, 5002),
(6003, 5003),
(6003, 5004),
(6005, 5005),
(6005, 5006),
(6007, 5007),
(6007, 5008),
(6008, 5009),
(6008, 5010),
(6009, 5011),
(6009, 5012),
(6011, 5013),
(6011, 5014),
(6013, 5015),
(6013, 5016),
(6015, 5017),
(6015, 5018),
(6016, 5019),
(6016, 5020),
(6017, 5021),
(6017, 5022),
(6019, 5023),
(6019, 5024),
(6020, 5025),
(6020, 5026),
(6021, 5027),
(6021, 5028),
(6022, 5029),
(6022, 5030),
(6023, 5031),
(6023, 5032),
(6024, 5033),
(6024, 5034),
(6025, 5035),
(6025, 5036),
(6027, 5037),
(6027, 5038),
(6028, 5039),
(6028, 5040),
(6029, 5041),
(6029, 5042),
(6031, 5043),
(6031, 5044),
(6032, 5045),
(6032, 5046),
(6033, 5047),
(6033, 5048),
(6034, 5049),
(6034, 5050),
(6035, 5051),
(6035, 5052),
(6036, 5053),
(6036, 5054),
(6037, 5055),
(6037, 5056),
(6038, 5057),
(6038, 5058),
(6039, 5059),
(6039, 5060);



INSERT INTO RecruiterEvent
VALUES
-- Fall Career Fair
(6001, 301),
(6009, 301),
(6017, 301),

-- Resume and LinkedIn Workshop
(6025, 302),
(6036, 302),

-- Finance Industry Networking Night
(6001, 303),
(6003, 303),
(6005, 303),

-- Technology Career Opportunities
(6009, 304),
(6011, 304),
(6013, 304),

-- Interview Preparation Workshop
(6017, 305),
(6022, 305),

-- Consulting Careers Panel
(6017, 306),
(6019, 306),
(6020, 306),

-- Marketing and Advertising Networking
(6025, 307),
(6027, 307),
(6028, 307),

-- Spring Internship Information Session
(6008, 308),
(6015, 308),

-- Spring Career Fair
(6002, 309),
(6012, 309),
(6023, 309),
(6033, 309),

-- Data Analytics Career Workshop
(6009, 310),
(6016, 310),
(6021, 310),

-- Accounting and Finance Recruiting Event
(6003, 311),
(6029, 311),
(6031, 311),

-- Consulting Employer Information Session
(6018, 312),
(6019, 312),
(6021, 312),

-- Government and Public Service Careers
(6033, 313),
(6034, 313),
(6035, 313),

-- Summer Internship Preparation Workshop
(6010, 314),
(6026, 314),

-- Technology and Innovation Career Fair
(6011, 315),
(6014, 315),
(6016, 315),

-- Graduate Student Networking Reception
(6004, 316),
(6024, 316),
(6038, 316);

-- Scenario 1
SELECT ce.EventID, EventName, EventDate, s.StudentID, FirstName, LastName, RegistrationDate, CheckInTime
FROM CareerEvent ce
LEFT JOIN EventRegistration er ON er.EventID = ce.EventID
LEFT JOIN Student s ON s.StudentID = er.StudentID
LEFT JOIN EventAttendance ea ON ea.EventID = ce.EventID AND s.StudentID = ea.StudentID
ORDER BY EventDate, ce.EventID, s.StudentID;

SELECT ce.EventID, EventName, COUNT(er.StudentID) AS Registered, COUNT(ea.StudentID) AS CheckedIn, COUNT(ea.StudentID)/NULLIF(COUNT(er.StudentID), 0) AS CheckInRate
FROM CareerEvent ce
LEFT JOIN EventRegistration er ON er.EventID = ce.EventID
LEFT JOIN EventAttendance ea ON ea.EventID = ce.EventID AND ea.StudentID = er.StudentID
GROUP BY ce.EventID, EventName, EventDate
ORDER BY EventDate, ce.EventID;

-- Scenario 2
SELECT COUNT(DISTINCT ea.StudentID) AS AttendedCountWithInterviews
FROM EventAttendance ea, CareerEvent ce, Application a, Interview i
WHERE ce.EventID = ea.EventID
AND ea.StudentID = a.StudentID
AND i.ApplicationID = a.ApplicationID
AND InterviewDate > EventDate;

USE BaruchCareerServices;

-- Scenario 3: Employer Participation in Career Events
SELECT
    e.EmployerID,
    e.EmployerName,
    COUNT(DISTINCT re.EventID) AS EventsParticipated
FROM Employer e
LEFT JOIN Recruiter r ON r.EmployerID = e.EmployerID
LEFT JOIN RecruiterEvent re ON re.RecruiterID = r.RecruiterID
GROUP BY e.EmployerID, e.EmployerName
ORDER BY EventsParticipated DESC, e.EmployerName, e.EmployerID;

-- Scenario 4: Applications by Industry
SELECT
    i.IndustryName,
    COUNT(DISTINCT jp.JobPostingID) AS TotalPostings,
    COUNT(a.ApplicationID) AS TotalApplications,
    ROUND(
        COUNT(a.ApplicationID) * 1.0
        / NULLIF(COUNT(DISTINCT jp.JobPostingID), 0),
        2
    ) AS ApplicationsPerPosting
FROM Industry i
LEFT JOIN Employer e ON e.IndustryID = i.IndustryID
LEFT JOIN JobPosting jp ON jp.EmployerID = e.EmployerID
LEFT JOIN Application a ON a.JobPostingID = jp.JobPostingID
GROUP BY i.IndustryID, i.IndustryName
ORDER BY TotalApplications DESC, i.IndustryName, i.IndustryID;

-- Scenario 5: Application Outcomes by Academic Program
SELECT
    p.ProgramID,
    p.ProgramName,
    COUNT(DISTINCT a.StudentID) AS Applicants,
    COUNT(DISTINCT CASE
        WHEN i.InterviewID IS NOT NULL THEN a.StudentID
    END) AS StudentsWithInterviews,
    COUNT(DISTINCT CASE
        WHEN jo.OfferID IS NOT NULL THEN a.StudentID
    END) AS StudentsWithOffers,
    COUNT(DISTINCT CASE
        WHEN jd.DecisionStatus = 'Accepted' THEN a.StudentID
    END) AS StudentsWithAcceptedOffers
FROM Program p
LEFT JOIN Student s
    ON s.ProgramID = p.ProgramID
LEFT JOIN Application a
    ON a.StudentID = s.StudentID
LEFT JOIN Interview i
    ON i.ApplicationID = a.ApplicationID
LEFT JOIN JobOffer jo
    ON jo.ApplicationID = a.ApplicationID
LEFT JOIN JobDecision jd
    ON jd.OfferID = jo.OfferID
GROUP BY p.ProgramID, p.ProgramName
ORDER BY p.ProgramName, p.ProgramID;

-- Scenario 6: Applications and Interviews by Posting
SELECT
    jp.JobPostingID,
    jp.JobTitle,
    jp.JobType,
    COUNT(DISTINCT a.ApplicationID) AS ApplicationCount,
    COUNT(DISTINCT CASE
        WHEN i.InterviewID IS NOT NULL THEN a.ApplicationID
    END) AS ApplicationsWithInterviews
FROM JobPosting jp
LEFT JOIN Application a
    ON a.JobPostingID = jp.JobPostingID
LEFT JOIN Interview i
    ON i.ApplicationID = a.ApplicationID
GROUP BY jp.JobPostingID, jp.JobTitle, jp.JobType
ORDER BY ApplicationCount DESC, jp.JobPostingID;
