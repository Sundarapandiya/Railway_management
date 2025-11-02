create database railway_mangement;
use railway_mangement;
CREATE TABLE Train (
TrainID INT PRIMARY KEY,
TrainName VARCHAR(100) NOT NULL,
SourceStation VARCHAR(100) NOT NULL,
DestinationStation VARCHAR(100) NOT NULL,
DepartureTime TIME NOT NULL,
ArrivalTime TIME NOT NULL
);

-- Create Table for Station Information
CREATE TABLE Station (
StationID INT PRIMARY KEY,
StationName VARCHAR(100) NOT NULL,
Location VARCHAR(100)
);

-- Create Table for Route Information
CREATE TABLE Route (
RouteID INT PRIMARY KEY,
TrainID INT NOT NULL,
StationID INT NOT NULL,
StopOrder INT NOT NULL,
FOREIGN KEY (TrainID) REFERENCES Train(TrainID),
FOREIGN KEY (StationID) REFERENCES Station(StationID)
);

-- Create Table for Passenger Information
CREATE TABLE Passenger (
PassengerID INT PRIMARY KEY,
PassengerName VARCHAR(100) NOT NULL,
Age INT NOT NULL,
Gender CHAR(1)
);

-- Create Table for Ticket Information
CREATE TABLE Ticket (
TicketID INT PRIMARY KEY,
PassengerID INT NOT NULL,
TrainID INT NOT NULL,
SeatNumber VARCHAR(10) NOT NULL,
Fare DECIMAL(10, 2) NOT NULL,
BookingDate DATE NOT NULL,
FOREIGN KEY (PassengerID) REFERENCES Passenger(PassengerID),
FOREIGN KEY (TrainID) REFERENCES Train(TrainID)
);