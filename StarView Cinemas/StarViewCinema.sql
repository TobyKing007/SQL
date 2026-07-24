CREATE DATABASE StarView_Cinemas;
USE StarView_Cinemas;

CREATE TABLE CinemaLocation (
    LocationID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL
);

INSERT INTO CinemaLocation (LocationID, Name, Address)
VALUES
(1, 'StarView Cinemas Lekki', 'Admiralty Way, Lekki Phase 1, Lagos'),
(2, 'StarView Cinemas Ikeja', 'Ikeja City Mall, Lagos'),
(3, 'StarView Cinemas Abuja', 'Central Business District, Abuja');

CREATE TABLE Screen (
    ScreenID INT PRIMARY KEY,
    ScreenType VARCHAR(50) NOT NULL,
    SeatCount INT NOT NULL CHECK (SeatCount > 0),
    LocationID INT NOT NULL,

    FOREIGN KEY (LocationID)
        REFERENCES CinemaLocation(LocationID)
);

INSERT INTO Screen (ScreenID, ScreenType, SeatCount, LocationID)
VALUES
(1, 'IMAX', 200, 1),
(2, 'Standard', 120, 1),
(3, 'VIP', 80, 2),
(4, 'Standard', 150, 3);

CREATE TABLE Movie (
    MovieID INT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Genre VARCHAR(50) NOT NULL,
    Duration INT NOT NULL CHECK (Duration > 0),
    AgeRating VARCHAR(10) NOT NULL
);

INSERT INTO Movie (MovieID, Title, Genre, Duration, AgeRating)
VALUES
(1, 'Avengers: Endgame', 'Action', 181, 'PG-13'),
(2, 'The Batman', 'Action', 176, 'PG-13'),
(3, 'Inside Out 2', 'Animation', 96, 'PG'),
(4, 'A Quiet Place', 'Horror', 90, '16'),
(5, 'Black Panther: Wakanda Forever', 'Adventure', 161, 'PG-13');

CREATE TABLE LoyaltyMember (
    MemberID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(15) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO LoyaltyMember (MemberID, FullName, PhoneNumber, Email)
VALUES
(1, 'Adebayo Daniel', '08031234567', 'adebayo.daniel@gmail.com'),
(2, 'Chioma Okafor', '08123456789', 'chioma.okafor@gmail.com'),
(3, 'John Smith', '07012345678', 'john.smith@gmail.com'),
(4, 'Fatima Bello', '09087654321', 'fatima.bello@gmail.com');

CREATE TABLE Showtime (
    ShowtimeID INT PRIMARY KEY,
    ShowDate DATE NOT NULL,
    ShowTime TIME NOT NULL,
    MovieID INT NOT NULL,
    ScreenID INT NOT NULL,

    FOREIGN KEY (MovieID)
        REFERENCES Movie(MovieID),

    FOREIGN KEY (ScreenID)
        REFERENCES Screen(ScreenID)
);

INSERT INTO Showtime 
(ShowtimeID, ShowDate, ShowTime, MovieID, ScreenID)
VALUES
(1, '2026-07-25', '14:00:00', 1, 1),
(2, '2026-07-25', '18:30:00', 2, 2),
(3, '2026-07-26', '12:00:00', 3, 3),
(4, '2026-07-26', '20:00:00', 4, 4),
(5, '2026-07-27', '16:00:00', 5, 1);

CREATE TABLE Booking (
    BookingID INT PRIMARY KEY,
    BookingDate DATE NOT NULL,
    AmountPaid DECIMAL(10,2) NOT NULL CHECK (AmountPaid >= 0),
    Status VARCHAR(20) NOT NULL
        CHECK (Status IN ('Confirmed', 'Cancelled')),

    ContactName VARCHAR(100),
    ContactPhone VARCHAR(15),

    MemberID INT NULL,
    ShowtimeID INT NOT NULL,

    FOREIGN KEY (MemberID)
        REFERENCES LoyaltyMember(MemberID),

    FOREIGN KEY (ShowtimeID)
        REFERENCES Showtime(ShowtimeID)
);

INSERT INTO Booking
(
    BookingID,
    BookingDate,
    AmountPaid,
    Status,
    ContactName,
    ContactPhone,
    MemberID,
    ShowtimeID
)
VALUES
(1, '2026-07-24', 5000.00, 'Confirmed', 'Adebayo Daniel', '08031234567', 1, 1),

(2, '2026-07-24', 3500.00, 'Confirmed', 'Chioma Okafor', '08123456789', 2, 2),

(3, '2026-07-24', 2500.00, 'Cancelled', 'John Smith', '07012345678', 3, 3),

(4, '2026-07-25', 6000.00, 'Confirmed', 'Fatima Bello', '09087654321', 4, 5),

(5, '2026-07-25', 4000.00, 'Confirmed', 'Michael Ade', '08098765432', NULL, 4);


CREATE TABLE Seat (
    SeatID INT PRIMARY KEY,
    SeatNumber VARCHAR(5) NOT NULL,
    ScreenID INT NOT NULL,

    FOREIGN KEY (ScreenID)
    REFERENCES Screen(ScreenID)
);

INSERT INTO Seat (SeatID, SeatNumber, ScreenID)
VALUES
-- IMAX Screen (ScreenID 1)
(1, 'A1', 1),
(2, 'A2', 1),
(3, 'A3', 1),
(4, 'A4', 1),
(5, 'A5', 1),

-- Standard Screen (ScreenID 2)
(6, 'B1', 2),
(7, 'B2', 2),
(8, 'B3', 2),
(9, 'B4', 2),
(10, 'B5', 2),

-- VIP Screen (ScreenID 3)
(11, 'C1', 3),
(12, 'C2', 3),
(13, 'C3', 3),
(14, 'C4', 3),

-- Standard Screen (ScreenID 4)
(15, 'D1', 4),
(16, 'D2', 4),
(17, 'D3', 4),
(18, 'D4', 4);

CREATE TABLE BookingSeat (
    BookingSeatID INT PRIMARY KEY,
    BookingID INT NOT NULL,
    SeatID INT NOT NULL,

    FOREIGN KEY (BookingID)
    REFERENCES Booking(BookingID),

    FOREIGN KEY (SeatID)
    REFERENCES Seat(SeatID)
);

INSERT INTO BookingSeat 
(BookingSeatID, BookingID, SeatID)
VALUES
(1, 1, 1),   
(2, 1, 2),   

(3, 2, 6),   
(4, 2, 7),   

(5, 3, 11),  

(6, 4, 15), 
(7, 4, 16),  

(8, 5, 3);   