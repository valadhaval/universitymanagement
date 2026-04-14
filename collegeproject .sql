-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 26, 2025 at 06:29 AM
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
-- Database: `collegeproject`
--

-- --------------------------------------------------------

--
-- Table structure for table `admission`
--

CREATE TABLE `admission` (
  `id` int(11) NOT NULL,
  `name` varchar(30) DEFAULT NULL,
  `email` varchar(20) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('pending','accepted') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admission`
--

INSERT INTO `admission` (`id`, `name`, `email`, `phone`, `message`, `status`) VALUES
(1, 'Dhaval', 'dhavalvala@gmail.com', '88989 78765', 'amroli', 'accepted'),
(2, 'divy', 'divy@gmail.com', '88989 78765', '   to apply with code', 'accepted'),
(3, 'sanjay', 'sanjay@gmail.com', '88989 78768', 'simple trick', 'accepted'),
(4, 'manish', 'manish@gmail.com', '4654735432', 'surat', 'pending'),
(5, 'soham', 'soham@gmail.com', '4463534233', 'surat', 'pending'),
(6, 'jay', 'jay@gmail.com', '45437 46535', 'my addmission', 'pending'),
(7, 'Jayraj', 'jayraj@gmail.com', '4736534352', 'My contact will be admission', 'accepted'),
(8, 'jayu', 'jayu2222@gmail.com', '5746375364', 'help my contact', 'pending'),
(10, '    ', 'SS@GMAIL.COM', '   ', '  ', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `admissions`
--

CREATE TABLE `admissions` (
  `id` int(11) NOT NULL,
  `fullname` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` int(20) DEFAULT NULL,
  `course` varchar(20) DEFAULT NULL,
  `status` enum('Pending','Accepted','Rejected') NOT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admissions`
--

INSERT INTO `admissions` (`id`, `fullname`, `email`, `phone`, `course`, `status`, `submitted_at`) VALUES
(1, 'dhaval vala bharatbhai', 'dhavalvala@gmail.com', 88989, 'Computer Science', 'Accepted', '2025-09-16 04:57:14'),
(3, 'jay', 'jay@gmail.com', 88989, 'Arts', 'Accepted', '2025-09-16 04:57:14'),
(4, 'parth', 'parth@gmail.com', 2147483647, 'MBA', 'Accepted', '2025-09-16 05:05:02'),
(7, 'yash', 'dhavalvala@gmail.com', 1234567890, 'Engineering', 'Pending', '2025-09-19 04:48:55'),
(8, 'manoj', 'dhavalvala@gmail.com', 2147483647, 'Computer Science', 'Pending', '2025-09-24 07:11:52');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `mobile` int(50) DEFAULT NULL,
  `status` enum('Pending','Accepted','Rejected') NOT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `message`, `mobile`, `status`, `submitted_at`) VALUES
(1, 'divy', 'divy@gmail.com', 'surat', 2147483647, 'Accepted', '2025-09-16 05:15:53'),
(2, 'Dhaval', 'dhavalvala@gmail.com', 'surat', 2147483647, 'Accepted', '2025-09-16 05:15:53'),
(3, 'jay', 'jay@gmail.com', 'my contact', 2147483647, 'Rejected', '2025-09-16 05:15:53'),
(5, 'szs', 'd@gamil.com', 'ssdud', 2147483647, 'Pending', '2025-09-24 07:12:21');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `student_name` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `duration` varchar(50) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `student_name`, `name`, `duration`, `description`) VALUES
(1, 'parth', 'BCA', '1 years', 'Basic programming'),
(3, 'Dhaval', 'Bsc it', 'Business developer', 'Simple knowledge'),
(5, 'manoj', 'Biology', '1 year', 'Simple Programming');

-- --------------------------------------------------------

--
-- Table structure for table `marks`
--

CREATE TABLE `marks` (
  `id` int(11) NOT NULL,
  `student_name` varchar(100) DEFAULT NULL,
  `subject_name` varchar(100) DEFAULT NULL,
  `semester` varchar(50) DEFAULT NULL,
  `mark` int(11) DEFAULT NULL,
  `field_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `marks`
--

INSERT INTO `marks` (`id`, `student_name`, `subject_name`, `semester`, `mark`, `field_name`) VALUES
(54, 'parth', 'C Fundamentals', 'Sem 1', 70, 'BCA'),
(55, 'parth', 'Mathematics', 'Sem 1', 0, 'BCA'),
(56, 'parth', 'English', 'Sem 1', 50, 'BCA'),
(57, 'parth', 'Computer Lab', 'Sem 1', 30, 'BCA'),
(58, 'parth', 'Logic Design', 'Sem 1', 50, 'BCA'),
(59, 'parth', 'IT Basics', 'Sem 1', 60, 'BCA'),
(60, 'Dhaval', 'Principles of Mgmt', 'Sem 1', 60, 'BBA'),
(61, 'Dhaval', 'Business Comm', 'Sem 1', 80, 'BBA'),
(62, 'Dhaval', 'Accounting', 'Sem 1', 40, 'BBA'),
(63, 'Dhaval', 'Business Maths', 'Sem 1', 20, 'BBA'),
(64, 'Dhaval', 'IT in Business', 'Sem 1', 60, 'BBA'),
(65, 'Dhaval', 'Organizational Behaviour', 'Sem 1', 80, 'BBA'),
(66, 'parth', 'Web Dev', 'Sem 3', 60, 'BCA'),
(67, 'parth', 'Java', 'Sem 3', 50, 'BCA'),
(68, 'parth', 'Computer Networks', 'Sem 3', 70, 'BCA'),
(69, 'parth', 'Software Engg', 'Sem 3', 30, 'BCA'),
(70, 'parth', 'Maths III', 'Sem 3', 90, 'BCA'),
(71, 'parth', 'Data Analytics', 'Sem 3', 50, 'BCA'),
(72, 'parth', 'Advanced Java', 'Sem 4', 90, 'BCA'),
(73, 'parth', 'PHP', 'Sem 4', 40, 'BCA'),
(74, 'parth', 'AI Basics', 'Sem 4', 50, 'BCA'),
(75, 'parth', 'Cyber Security', 'Sem 4', 60, 'BCA'),
(76, 'parth', 'Mobile Dev', 'Sem 4', 20, 'BCA'),
(77, 'parth', 'Statistics', 'Sem 4', 50, 'BCA'),
(78, 'yash', 'Cloud Computing', 'Sem 5', 60, 'BCA'),
(79, 'yash', 'Big Data', 'Sem 5', 60, 'BCA'),
(80, 'yash', 'Project Mgmt', 'Sem 5', 30, 'BCA'),
(81, 'yash', 'Ethics in IT', 'Sem 5', 80, 'BCA'),
(82, 'yash', 'Python', 'Sem 5', 50, 'BCA'),
(83, 'yash', 'ML Basics', 'Sem 5', 57, 'BCA'),
(84, 'parth', 'Project Work', 'Sem 6', 50, 'BCA'),
(85, 'parth', 'Blockchain', 'Sem 6', 70, 'BCA'),
(86, 'parth', 'IoT', 'Sem 6', 30, 'BCA'),
(87, 'parth', 'Advanced AI', 'Sem 6', 10, 'BCA'),
(88, 'parth', 'Digital Marketing', 'Sem 6', 80, 'BCA'),
(89, 'parth', 'E-Commerce', 'Sem 6', 90, 'BCA');

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` text CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `usertype` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`id`, `username`, `password`, `usertype`) VALUES
(22, 'parth', '$2y$10$uvttf7lgSiRWG1DTScsGVu/U25iEMyiioJEj2d6tgSBRlSGHDxi1e', 'student'),
(23, 'jay', '$2y$10$TmvKQW1DqRcFL53AkKn/8O1fMS5qbgLpJWWivojiDvVhpggwt33Fy', 'student'),
(24, '', '$2y$10$KlMhMmDN/irX.kIPd86BZODoNMnfaq5171zwL9nIUPNuAMIUPPSX2', 'student'),
(25, 'Dhaval', '$2y$10$yk7j7wtXVh.Oj4vCClxZveIrOhMEH973MscIAtsSleyN5H7B1Gvfq', 'student');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `user_email` varchar(150) NOT NULL,
  `fullname` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT 'Other',
  `address` text DEFAULT NULL,
  `courses` varchar(120) DEFAULT NULL,
  `rollno` varchar(50) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` enum('pending','accepted') NOT NULL,
  `semester` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `user_email`, `fullname`, `phone`, `dob`, `gender`, `address`, `courses`, `rollno`, `photo`, `created_at`, `updated_at`, `status`, `semester`) VALUES
(7, 'parth', 'vaghasiya parth rajubhai', '4635364534', '2025-09-12', 'Male', 'surat', 'BCA', '4632', '1757683012_d3638abbade6.jpg', '2025-08-13 12:35:35', '2025-11-10 10:27:45', 'accepted', '3');

-- --------------------------------------------------------

--
-- Table structure for table `student_fees`
--

CREATE TABLE `student_fees` (
  `id` int(11) NOT NULL,
  `student_username` varchar(100) DEFAULT NULL,
  `semester` varchar(50) DEFAULT NULL,
  `total_fees` decimal(10,2) DEFAULT NULL,
  `paid_fees` decimal(10,2) DEFAULT NULL,
  `balance` decimal(10,2) DEFAULT NULL,
  `status` enum('Paid','Pending') DEFAULT NULL,
  `option_selected` varchar(50) DEFAULT NULL,
  `code_sem` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_fees`
--

INSERT INTO `student_fees` (`id`, `student_username`, `semester`, `total_fees`, `paid_fees`, `balance`, `status`, `option_selected`, `code_sem`) VALUES
(2, 'yash', 'Semester 1', 9000.00, 1500.00, 7500.00, '', 'BCA', 'A'),
(4, 'jayraj', '4', 8000.00, 2000.00, 6000.00, 'Paid', 'BCA', 'D'),
(6, 'parth', '1', 30000.00, 30000.00, 0.00, 'Paid', 'BSc IT', 'C'),
(7, 'Dhaval', '1', 15000.00, 15000.00, 0.00, 'Paid', 'BCA', 'A');

-- --------------------------------------------------------

--
-- Table structure for table `teacher`
--

CREATE TABLE `teacher` (
  `id` int(20) NOT NULL,
  `name` varchar(38) DEFAULT NULL,
  `description` varchar(38) DEFAULT NULL,
  `image` varchar(38) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher`
--

INSERT INTO `teacher` (`id`, `name`, `description`, `image`) VALUES
(33, 'dhaval', 'Android App Developer', 'image/app.jpeg'),
(34, 'Divy', ' 				Website Developer  			', 'image/webb.jpg'),
(35, 'Parth', ' 				Python Developer 			', 'image/python.png');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `phone` int(30) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `usertype` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `phone`, `email`, `usertype`, `password`) VALUES
(1, 'admin', 765450923, 'admin@gmail.com', 'admin', '1234'),
(9, 'Dhaval', 2147483647, 'valadhaval@gmail.com', 'college', '123456'),
(14, 'jayesh', 2147483647, 'jayesh@gmail.com', 'college', '123'),
(15, 'Yash', 2147483647, 'yash@gmail.com', 'college', '1234');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admission`
--
ALTER TABLE `admission`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admissions`
--
ALTER TABLE `admissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `marks`
--
ALTER TABLE `marks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_email` (`user_email`);

--
-- Indexes for table `student_fees`
--
ALTER TABLE `student_fees`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `teacher`
--
ALTER TABLE `teacher`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admission`
--
ALTER TABLE `admission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `admissions`
--
ALTER TABLE `admissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `marks`
--
ALTER TABLE `marks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT for table `register`
--
ALTER TABLE `register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `student_fees`
--
ALTER TABLE `student_fees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `teacher`
--
ALTER TABLE `teacher`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
