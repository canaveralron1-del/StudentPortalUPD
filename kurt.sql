-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2025 at 03:54 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kurt`
--

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` int(11) NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `year_level` varchar(16) NOT NULL,
  `semester` varchar(16) NOT NULL,
  `subjects` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) NOT NULL DEFAULT 'ongoing',
  `username` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `fullname`, `email`, `year_level`, `semester`, `subjects`, `created_at`, `status`, `username`) VALUES
(1, 'Ron Andyl M. Canaveral', 'ronandylc@gmail.com', '3', '1', '[\"Information Assurance and Security\",\"Agile Programming\",\"Current Trends in IT\",\"Quantitative Methods\",\"Math & Statistics for IT\",\"System Administration & Maintenance\",\"Reading Visual Art\"]', '2025-12-02 03:43:56', 'accepted', NULL),
(4, 'Nelson Marzan', 'canaveralron1@gmail.com', '1', '1', '[\"Productivity Application\",\"Programming for Beginners\",\"Introduction to Computing\",\"Programming 1\",\"Understanding the Self\",\"Mathematics in the Modern World\",\"Purposive Communication\",\"Fundamentals of Database Systems\",\"NSTP 1\",\"PathFit 1\"]', '2025-12-04 05:44:03', 'accepted', 'Nelson'),
(5, 'Ron', 'canaveralron1@gmail.com', '3', '1', '[\"Information Assurance and Security\"]', '2025-12-04 12:35:53', 'accepted', NULL),
(6, 'Nelson Marzan', 'canaveralron@gmail.com', '1', '1', '[\"Productivity Application\",\"Introduction to Computing\",\"Understanding the Self\"]', '2025-12-04 21:09:40', 'accepted', 'nelsonmarzan573');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `enrollment_id` int(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `body` text DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `sender_type` varchar(20) DEFAULT 'admin',
  `is_read` tinyint(1) DEFAULT 0,
  `recipient_username` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `enrollment_id`, `email`, `subject`, `body`, `status`, `created_at`, `sender_type`, `is_read`, `recipient_username`) VALUES
(1, 1, 'ronandylc@gmail.com', 'enrollment', 'rejected', 'manual', '2025-12-02 05:29:54', 'admin', 0, NULL),
(2, 1, 'ronandylc@gmail.com', 'message', 'testing', 'accepted', '2025-12-02 05:31:53', 'admin', 0, NULL),
(3, 1, 'ronandylc@gmail.com', 'h', 'h', 'accepted', '2025-12-02 05:36:44', 'admin', 0, NULL),
(4, 4, 'canaveralron1@gmail.com', 'Enrollment Accepted', 'Hello Nelson Marzan,\n\nYour enrollment has been accepted.\n\nRegards.', 'accepted', '2025-12-04 05:44:16', 'admin', 0, NULL),
(5, 5, 'canaveralron1@gmail.com', 'Enrollment Accepted', 'Hello Ron,\n\nYour enrollment has been accepted.\n\nRegards.', 'accepted', '2025-12-04 17:29:03', 'admin', 0, NULL),
(6, 6, 'canaveralron@gmail.com', 'Enrollment Accepted', 'Hello Nelson Marzan,\n\nYour enrollment has been accepted.\n\nRegards.', 'accepted', '2025-12-05 01:55:45', 'admin', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `UserName` varchar(20) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Middle_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Student_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`UserName`, `Password`, `First_Name`, `Middle_Name`, `Last_Name`, `Student_ID`) VALUES
('aaaccc409', '$2y$10$I0bZEk6zWp5CpDRGbOm3GOVS0N6qMK08mC./BK9DP/l9WmKj3oW52', 'aaa', 'bbb', 'ccc', NULL),
('javejoseph930', '$2y$10$wAMwfalZ0mahC6xb1d0zO.vz3k27K.iDzGZHVMwqgn2vgAT.qzNWe', 'Jave', 'M', 'Joseph', NULL),
('josephjoseph396', '$2y$10$2vWaeCO9xjMOf1QOf8bDH.Vg66DPA9XfhpmB66hiO7efhyFx7qyaO', 'Joseph', 'M', 'Joseph', NULL),
('Nelson', '$2y$10$kRjpb6ZRUD4OQshWxayhBOe1vjCLo1L5zzepHh7QdGLwhJIgM.bLO', '', '', '', NULL),
('nelsonmarzan573', '$2y$10$GIL4jyQwWlbSWqPg6.BFseZhUE4j6Boni1qiy3ceT1JWsDIswfHnm', 'Nelson', 'Lumasac', 'Marzan', NULL),
('ron', '$2y$10$hlHsvGQPr.l8T', '', '', '', NULL),
('sarrgadohlomoc320', '$2y$10$GDn5JCqJbTSRHhFhV8ATt.XQ1OuSYDh/aNjq12AUcT7FrLPJlCYS6', 'Sarrgadoh', 'M', 'Lomoc', NULL),
('sss', '$2y$10$T/N/WEYfhW8bQq2l9TYFDOZYNA9dZJCzzBW5OmdSLuSnxyq7GrRTO', '', '', '', NULL),
('test', '$2y$10$OCRC7uf65Fg2JXbncBtCPu6L3JjEaniGylhIWb56c3DRdM7bygi9.', '', '', '', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`UserName`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
