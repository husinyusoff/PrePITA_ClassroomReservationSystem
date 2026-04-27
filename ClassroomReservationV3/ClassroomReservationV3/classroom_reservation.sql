-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 20, 2024 at 11:07 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `classroom_reservation`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `bookingID` int(11) NOT NULL,
  `userID` int(11) DEFAULT NULL,
  `roomID` varchar(11) DEFAULT NULL,
  `eventName` varchar(100) DEFAULT NULL,
  `ptjProgramme` varchar(100) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `startTime` time DEFAULT NULL,
  `endTime` time DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `comment` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`bookingID`, `userID`, `roomID`, `eventName`, `ptjProgramme`, `date`, `startTime`, `endTime`, `status`, `comment`) VALUES
(3, 1000, 'AU1-01', 'Esports', 'PSK', '2024-05-29', '10:00:00', '12:00:00', 'rejected', 'Ada event lain'),
(4, 1001, 'AU1-02', 'Seminar', 'CS', '2024-05-30', '14:00:00', '16:00:00', 'approved', NULL),
(5, 1002, 'BK1-04', 'Lecture', 'BIO', '2024-06-01', '09:00:00', '11:00:00', 'rejected', NULL),
(6, 1003, 'BK2-01', 'Workshop', 'ENG', '2024-06-02', '13:00:00', '15:00:00', 'pending', NULL),
(14, 1000, 'AU1-04', 'Esport Tournament', 'PSK', '2024-06-14', '22:00:00', '23:00:00', 'rejected', 'dah ada org'),
(15, 1003, 'BI1-04', 'ML Tournament', 'PSK', '2024-06-13', '08:00:00', '23:00:00', 'pending', NULL),
(16, 1000, 'BK1-04', 'Pubg Tournament', 'PSK', '2024-06-21', '22:00:00', '23:00:00', 'approved', 'Good to go'),
(17, 1000, 'BK2-01', 'Pubg Tournament', 'PSK', '2024-06-12', '15:00:00', '23:00:00', 'approved', 'Good'),
(18, 1000, 'BK1-06', 'Esport Tournament', 'PSK', '2024-06-16', '22:00:00', '23:00:00', 'approved', 'ok'),
(19, 1000, 'AU1-03', 'Esport Tournament', 'PSK', '2024-06-18', '22:00:00', '23:00:00', 'pending', NULL),
(20, 1000, 'AU1-02', 'Xtau', 'Entah', '2024-06-20', '11:00:00', '14:00:00', 'rejected', 'XOleh'),
(21, 1000, 'BI1-04', 'Xtau', 'Entah', '2024-06-21', '08:00:00', '20:00:00', 'pending', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `roomID` varchar(11) NOT NULL,
  `roomName` varchar(100) DEFAULT NULL,
  `level` int(11) DEFAULT NULL,
  `roomType` varchar(50) DEFAULT NULL,
  `capacity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`roomID`, `roomName`, `level`, `roomType`, `capacity`) VALUES
('AU1-01', 'Auditorium 1 Aras 1', 1, 'Auditorium', 150),
('AU1-02', 'Auditorium 2 Aras 1', 1, 'Auditorium', 150),
('AU1-03', 'Auditorium 3 Aras 1', 1, 'Auditorium', 150),
('AU1-04', 'Auditorium 4 Aras 1', 1, 'Auditorium', 150),
('BI1-03', 'Bilik Interaktif 3', 1, 'Bilik Interaktif', 40),
('BI1-04', 'Bilik Interaktif 4', 1, 'Bilik Interaktif', 40),
('BK1-04', 'Bilik Kuliah 4 Aras 1', 1, 'Bilik Kuliah', 40),
('BK1-06', 'Bilik Kuliah 6 Aras 1', 1, 'Bilik Kuliah', 60),
('BK2-01', 'Bilik Kuliah 1 Aras 2', 2, 'Bilik Kuliah', 55),
('BK4-01', 'Bilik Kuliah 4 Aras 4', 4, 'Bilik Kuliah', 40),
('BS1-01', 'Bilik Seminar 1 Aras 1', 1, 'Bilik Seminar', 100),
('BS2-01', 'Bilik Seminar 2 Aras 1', 1, 'Bilik Seminar', 100);

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staffID` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `fullName` varchar(100) NOT NULL,
  `icNumber` varchar(20) NOT NULL,
  `phoneNumber` varchar(20) NOT NULL,
  `role` varchar(10) NOT NULL DEFAULT 'PPH'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staffID`, `email`, `username`, `password`, `fullName`, `icNumber`, `phoneNumber`, `role`) VALUES
(1, 'admin@gmail.com', 'admin', 'admin123', 'Super Administrator', '020430030313', '01111111111', 'KPP'),
(3, 'staff1@gmail.com', 'staff1', 'staff123', 'Staff One', '020430030360', '01111194399', 'PPH'),
(6, 'staff2@gmail.com', 'staff2', 'staff123', 'Staff Two', '020430030334', '0199476422', 'PPH');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `userID` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `fullName` varchar(100) NOT NULL,
  `icNumber` varchar(20) DEFAULT NULL,
  `phoneNumber` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userID`, `email`, `username`, `password`, `fullName`, `icNumber`, `phoneNumber`) VALUES
(1000, 'husinyusoff@gmail.com', 'husinyusoff', 'husin123', 'HUSIN BIN MD YUSOFF', '020430030313', '01111194399'),
(1001, 'nikauni@gmail.com', 'auni', 'auni123', 'AUNI', '020321030576', '0199476421'),
(1002, 'johndoe@gmail.com', 'johnDoe', 'John123', 'John Doe', '010110110110', '0123456798'),
(1003, 'janedoe@gmail.com', 'janeDoe', 'Jane123', 'Jane Doe', '020430030314', '0987654321');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`bookingID`),
  ADD KEY `userID` (`userID`),
  ADD KEY `roomID` (`roomID`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`roomID`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staffID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`userID`),
  ADD UNIQUE KEY `icNumber` (`icNumber`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `bookingID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `staffID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1013;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `fk_roomID` FOREIGN KEY (`roomID`) REFERENCES `rooms` (`roomID`),
  ADD CONSTRAINT `fk_userID` FOREIGN KEY (`userID`) REFERENCES `users` (`userID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
