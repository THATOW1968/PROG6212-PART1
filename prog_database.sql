--creating database
CREATE DATABASE RaceDay;

USE RaceDay;
--creating a table for users
CREATE TABLE Users
(
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Password VARCHAR(100) NOT NULL,
    Role VARCHAR(20) NOT NULL
);

--creating a table for event
CREATE TABLE Event
(
    EventID INT IDENTITY(1,1) PRIMARY KEY,
    OrganizerID INT NOT NULL,
    EventName VARCHAR(100) NOT NULL,
    EventDate DATE NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    EntryFee DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    Status VARCHAR(20) NOT NULL DEFAULT 'Upcoming',

    FOREIGN KEY (OrganizerID) REFERENCES Users(UserID)
);
--creating a table for categories
CREATE TABLE Categories
(
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE,
    Description VARCHAR(255)
);

--creating a table for event categories
CREATE TABLE EventCategories
(
    EventID INT NOT NULL,
    CategoryID INT NOT NULL,

    PRIMARY KEY (EventID, CategoryID),

    FOREIGN KEY (EventID) REFERENCES Event(EventID),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

--creating a table for enrollments
CREATE TABLE Enrollments
(
    EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
    EventID INT NOT NULL,
    ParticipantID INT NOT NULL,
    EnrollmentDate DATE NOT NULL DEFAULT GETDATE(),
    Status VARCHAR(20) NOT NULL DEFAULT 'Registered',

    FOREIGN KEY (EventID) REFERENCES Event(EventID),
    FOREIGN KEY (ParticipantID) REFERENCES Users(UserID),

    UNIQUE (EventID, ParticipantID)
);

--creating a table for results
CREATE TABLE Results
(
    ResultID INT IDENTITY(1,1) PRIMARY KEY,
    EnrollmentID INT NOT NULL UNIQUE,
    FinishTime TIME,
    Position INT,
    ResultStatus VARCHAR(30) NOT NULL,

    FOREIGN KEY (EnrollmentID) REFERENCES Enrollments(EnrollmentID)
);

--inserting users
INSERT INTO Users 
(FirstName, LastName, Email, Password, Role)
VALUES
('Thabo', 'Mokoena', 'thabo@raceday.co.za', 'Thabo123', 'Organizer'),
('Lerato', 'Dlamini', 'lerato@raceday.co.za', 'Lerato123', 'Organizer'),
('Kagiso', 'Molefe', 'kagiso@email.com', 'Kagiso123', 'Participant'),
('Naledi', 'Mokoena', 'naledi@email.com', 'Naledi123', 'Participant'),
('Tshepo', 'Nkosi', 'tshepo@email.com', 'Tshepo123', 'Participant');

--inserting categories
INSERT INTO Categories
(CategoryName, Description)
VALUES
('Running', 'Road running events'),
('Walking', 'Community walking events'),
('Cycling', 'Road cycling events'),
('Charity', 'Events organised to support a charity');
--inserting event
INSERT INTO Event
(OrganizerID, EventName, EventDate, Location, Description, EntryFee, Status)
VALUES
('1', 'Johannesburg City Run', '2026-10-10', 'Johannesburg', 'A 10 km road running event.', 150.00, 'Upcoming'),
('1', 'Soweto Community Walk', '2026-10-17', 'Soweto', 'A community walking event for all ages.', 80.00, 'Upcoming'),
('2', 'Cape Town Cycle Challenge', '2026-11-01', 'Cape Town', 'A road cycling event around Cape Town.', 250.00, 'Upcoming'),
('2', 'Durban Charity Run', '2026-11-15', 'Durban', 'A charity running event supporting local communities.', 120.00, 'Upcoming');
--inserting eventcategories
INSERT INTO EventCategories
(EventID, CategoryID)
VALUES
(1, 1),
(1, 4),
(2, 2),
(3, 3),
(4, 1),
(4, 4);
--inserting enrollments
INSERT INTO Enrollments
(EventID, ParticipantID, EnrollmentDate, Status)
VALUES
(1, 3, '2026-08-20', 'Registered'),
(1, 4, '2026-08-21', 'Registered'),
(2, 5, '2026-08-22', 'Registered'),
(3, 3, '2026-08-23', 'Registered'),
(4, 4, '2026-08-24', 'Registered');
--inserting results
INSERT INTO Results
(EnrollmentID, FinishTime, Position, ResultStatus)
VALUES
(1, '00:52:30', 5, 'Finished'),
(2, '00:58:15', 12, 'Finished');
--selecting all
SELECT * FROM Users;
SELECT * FROM Event;
SELECT * FROM Categories;
SELECT * FROM EventCategories;
SELECT * FROM Enrollments;
SELECT * FROM Results;

SELECT
    Enrollments.EnrollmentID,
    Users.FirstName,
    Users.LastName,
    Event.EventName,
    Enrollments.EnrollmentDate,
    Enrollments.Status
FROM Enrollments
INNER JOIN Users
    ON Enrollments.ParticipantID = Users.UserID
INNER JOIN Event
    ON Enrollments.EventID = Event.EventID;
