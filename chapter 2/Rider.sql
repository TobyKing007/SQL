CREATE DATABASE LAGOS_RIDERS;
USE LAGOS_RIDERS;
CREATE TABLE DRIVERS(
	DriverID INT PRIMARY KEY, 
    Name VARCHAR(100)NOT NULL,
    Rating DECIMAL(2,1),
    TotalRides INT
);


INSERT INTO DRIVERS (DriverID, Name, Rating, TotalRides) VALUES
(1, 'John Doe', 4.5, 120),
(2, 'Jane Smith', 4.2, 90),
(3, 'James Bond', 4.7, 150),
(4, 'Samantha James', 4.3, 80),
(5, 'Michael Brown', 4.0, 60),
(6, 'Nina Williams', 4.6, 200),
(7, 'Chris Johnson', 4.1, 110),
(8, 'Sarah Davis', 4.8, 100),
(9, 'David Lee', 3.9, 70),
(10, 'Emma Green', 4.4, 130),
(11, 'Olumide Adebayo', 4.7, 150),
(12, 'Grace Okafor', 4.3, 140),
(13, 'Julius Adedeji', 4.6, 175),
(14, 'Tolu Olowolagba', 4.2, 105),
(15, 'Fola Akinwunmi', 4.5, 125),
(16, 'Oluwaseun Bello', 4.1, 115),
(17, 'Kayode Ogunleye', 4.8, 180),
(18, 'Chinonso Ifeanyi', 3.8, 85),
(19, 'Oluwafunmilayo Bello', 4.3, 140),
(20, 'Adeola Akin', 4.6, 160);

CREATE TABLE RIDERS(
RiderID INT PRIMARY KEY,
Name VARCHAR(100),
City VARCHAR(100)
);

-- Inserting data into Riders table

INSERT INTO RIDERS (RiderID, Name, City) VALUES
(1, 'Alice Johnson', 'Lekki'),
(2, 'Victor Martins', 'Ikeja'),
(3, 'Funke Bello', 'Victoria Island'),
(4, 'Tunde Adeyemi', 'Surulere'),
(5, 'Grace Olamide', 'Yaba'),
(6, 'Kingsley Obi', 'Lekki'),
(7, 'Folasade Okoro', 'Ikeja'),
(8, 'Emeka Okafor', 'Victoria Island'),
(9, 'Temilade Adedeji', 'Lekki'),
(10, 'Rita Durojaiye', 'Surulere'),
(11, 'Chuka Nwosu', 'Yaba'),
(12, 'Ayotunde Adeleke', 'Ikeja'),
(13, 'Lola Abiola', 'Lekki'),
(14, 'Olumide Bakare', 'Surulere'),
(15, 'Chidera Okonkwo', 'Victoria Island'),
(16, 'Wale Oni', 'Yaba'),
(17, 'Olivia Adebayo', 'Lekki'),
(18, 'Temidayo Alabi', 'Ikeja'),
(19, 'Micheal Ojo', 'Victoria Island'),
(20, 'Tolu Ayinde', 'Surulere'),
(21, 'Grace Williams', 'Lekki'),
(22, 'Olumide Ayodele', 'Ikeja'),
(23, 'James Osundare', 'Yaba'),
(24, 'Chika Okafor', 'Surulere'),
(25, 'Sandra Ogunleye', 'Victoria Island');


CREATE TABLE RIDES(
RideID INT PRIMARY KEY, 
DriverID 
RiderID, 
Fare, 
Rating, 
DistanceKM




