-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 09, 2026 at 05:02 AM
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
-- Database: `shoeshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add customer', 7, 'add_customer'),
(26, 'Can change customer', 7, 'change_customer'),
(27, 'Can delete customer', 7, 'delete_customer'),
(28, 'Can view customer', 7, 'view_customer'),
(29, 'Can add adminproduct', 8, 'add_adminproduct'),
(30, 'Can change adminproduct', 8, 'change_adminproduct'),
(31, 'Can delete adminproduct', 8, 'delete_adminproduct'),
(32, 'Can view adminproduct', 8, 'view_adminproduct'),
(33, 'Can add admincategory', 9, 'add_admincategory'),
(34, 'Can change admincategory', 9, 'change_admincategory'),
(35, 'Can delete admincategory', 9, 'delete_admincategory'),
(36, 'Can view admincategory', 9, 'view_admincategory'),
(37, 'Can add productpayment', 10, 'add_productpayment'),
(38, 'Can change productpayment', 10, 'change_productpayment'),
(39, 'Can delete productpayment', 10, 'delete_productpayment'),
(40, 'Can view productpayment', 10, 'view_productpayment'),
(41, 'Can add feedback', 11, 'add_feedback'),
(42, 'Can change feedback', 11, 'change_feedback'),
(43, 'Can delete feedback', 11, 'delete_feedback'),
(44, 'Can view feedback', 11, 'view_feedback'),
(45, 'Can add shoesize', 12, 'add_shoesize'),
(46, 'Can change shoesize', 12, 'change_shoesize'),
(47, 'Can delete shoesize', 12, 'delete_shoesize'),
(48, 'Can view shoesize', 12, 'view_shoesize');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(9, 'shoeshop', 'admincategory'),
(8, 'shoeshop', 'adminproduct'),
(7, 'shoeshop', 'customer'),
(11, 'shoeshop', 'feedback'),
(10, 'shoeshop', 'productpayment'),
(12, 'shoeshop', 'shoesize');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2023-03-20 03:54:58.374886'),
(2, 'auth', '0001_initial', '2023-03-20 03:55:01.001942'),
(3, 'admin', '0001_initial', '2023-03-20 03:55:01.633367'),
(4, 'admin', '0002_logentry_remove_auto_add', '2023-03-20 03:55:01.644470'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2023-03-20 03:55:01.667536'),
(6, 'contenttypes', '0002_remove_content_type_name', '2023-03-20 03:55:01.923382'),
(7, 'auth', '0002_alter_permission_name_max_length', '2023-03-20 03:55:02.063134'),
(8, 'auth', '0003_alter_user_email_max_length', '2023-03-20 03:55:02.197825'),
(9, 'auth', '0004_alter_user_username_opts', '2023-03-20 03:55:02.211461'),
(10, 'auth', '0005_alter_user_last_login_null', '2023-03-20 03:55:02.330940'),
(11, 'auth', '0006_require_contenttypes_0002', '2023-03-20 03:55:02.346735'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2023-03-20 03:55:02.369263'),
(13, 'auth', '0008_alter_user_username_max_length', '2023-03-20 03:55:02.501202'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2023-03-20 03:55:02.692739'),
(15, 'auth', '0010_alter_group_name_max_length', '2023-03-20 03:55:02.816516'),
(16, 'auth', '0011_update_proxy_permissions', '2023-03-20 03:55:02.846390'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2023-03-20 03:55:02.957489'),
(18, 'sessions', '0001_initial', '2023-03-20 03:55:03.246889'),
(19, 'shoeshop', '0001_initial', '2023-03-20 03:55:22.657074'),
(20, 'shoeshop', '0002_auto_20250329_0934', '2026-02-03 18:02:35.154359');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('01sbm0chsnd1327qfrety7wbqpwtkuut', '.eJyrVsrJT8_MK0lJLUnMzFGyUkpMyc3Mc0jPBfL0kvNzlXQgIjAZpVoAy3IRew:1peSOw:Umft70BAkNuxbai7qqExC8gUOnbt76kCrztPcorv0fs', '2023-04-04 03:11:06.522639'),
('1npkzhjdxcd7buah19i47vrczjkoj34o', '.eJyrVirNTFGyMtJRKs1LzE1VslIKSc1LrlQIySwpLVYCiqbmJmbmAIVLQMIlIFFDh3SQmF5yfi5IQXFqEVAaTNUCAPnDGkY:1vnqNy:ie0lKtJh7FAeK17R6RBEYPq-N4dyLHTVp9RkzZIU650', '2026-02-19 03:50:30.986672'),
('4tmkpi4x9pefkg5mfugxynerm66qjryn', '.eJyrVsrJT8_MK0lJLUnMzFGyUkpMyc3Mc0jPBfL0kvNzlXQgIjAZpVoAy3IRew:1vnVZK:0uQYYLfsBRVwNaovW5dJhPp8LP8I2j9JDU2W6pd8XZo', '2026-02-18 05:36:50.618566'),
('6ruxw3dyp953vnc727j09bdx8supxkoa', 'e30:1tyO5d:g4MrkS0b4nzC427XbBob4TiqmlwXQMMF7TX3J_105dY', '2025-04-12 04:46:37.795159'),
('gzjsgzk266yoob8lf7z368tt0bp8tm6o', 'e30:1pgi1v:zmR0X7x6BxPHQeVc_WSCj8-qCn_OpyDueJKpw1sBaGc', '2023-04-10 08:16:39.567637'),
('kaq6ce8jcgqhhpv3ixfaqm1ns9fm2utf', '.eJyrVirNTFGyMtRRKs1LzE1VslJKLCrNUwJyU3MTM3OgfId0EEcvOT8XJFOcWgQUB1O1AJlKFOg:1pgpPQ:CVuQQrTv26oy14iKkshVSu3gS6updlTr5qxLNbCHin0', '2023-04-10 16:09:24.482045'),
('uncv1g5zo97ydbx3ixv9e9cljjtndzbl', '.eJyrVirNTFGyMtJRKs1LzE1VslIKSc1LrlQIySwpLVYCiqbmJmbmAIVLQMIlIFFDh3SQmF5yfi5IQXFqEVAaTNUCAPnDGkY:1vnxTw:4XsbCWCkpErN9t4D-5tjmJkVrALsfaLLswyTtl8igNs', '2026-02-19 11:25:08.927610'),
('y2n5jc0epwfkvhxrabcofbgniidoj8v5', '.eJyrVirNTFGyMtJRKs1LzE1VslIKSc1LrlQIySwpLVYCiqbmJmbmAIVLQMIlIFFDh3SQmF5yfi5IQXFqEVAaTNUCAPnDGkY:1vnrgY:TXiL8tOgd0QCL5Wu2GUxGZYK4tUayom5W-_XTwoQmrk', '2026-02-19 05:13:46.656242');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_adminproduct`
--

CREATE TABLE `shoeshop_adminproduct` (
  `id` bigint(20) NOT NULL,
  `product_category` varchar(150) NOT NULL,
  `item_name` varchar(150) NOT NULL,
  `rate` varchar(120) NOT NULL,
  `description` varchar(120) NOT NULL,
  `image` varchar(150) NOT NULL,
  `qty` varchar(120) NOT NULL,
  `size` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `shoeshop_adminproduct`
--

INSERT INTO `shoeshop_adminproduct` (`id`, `product_category`, `item_name`, `rate`, `description`, `image`, `qty`, `size`) VALUES
(3, 'Women', 'Women\'s Boots Shoes Maca', '139', 'Women\'s Boots Shoes Maca', 'women_Cen2aDv.jpg', '42', '7'),
(4, 'Women', 'Women\'s Minam Meaghan', '139', 'Women\'s Minam Meaghan', 'item-2_nmuzA6E.jpg', '33', '7'),
(5, 'Men', 'Men Taja Commissioner', '345', 'Men\'s Taja Commissioner', 'item-3_VEIUTbW.jpg', '21', '7.5'),
(6, 'Men', 'Russ Men\'s Sneakers', '145', 'Russ Men\'s Sneakers', 'item-4_vhvY43L.jpg', '43', '8'),
(7, 'Women', 'Women\'s Boots Shoes Maca', '145', 'Women\'s Boots Shoes Maca', 'item-5_6gwympd.jpg', '45', '8'),
(8, 'Women', 'Women\'s Boots Shoes Maca', '466', 'Women\'s Boots Shoes Maca', 'item-6_nWN8wDT.jpg', '22', '9'),
(9, 'Men', 'Women\'s Boots Shoes Maca', '345', 'Women\'s Boots Shoes Maca', 'item-13_M8lDEmd.jpg', '21', '10'),
(10, 'Men', 'men Boots Shoes Maca', '205', 'men Boots Shoes Maca', 'item-15_dfu9qnF.jpg', '23', '10.5'),
(11, 'Men', 'Men-Paragon Footwear', '600', 'Comfortable mens paragon footwear', 'Men_-_Paragon_Footwear.jpg', '0', '7');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_customer`
--

CREATE TABLE `shoeshop_customer` (
  `id` bigint(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `date_of_birth` varchar(120) NOT NULL,
  `gender` varchar(120) NOT NULL,
  `house` varchar(150) NOT NULL,
  `street` varchar(120) NOT NULL,
  `city` varchar(120) NOT NULL,
  `state` varchar(120) NOT NULL,
  `phone_number` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `username` varchar(150) NOT NULL,
  `password` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `shoeshop_customer`
--

INSERT INTO `shoeshop_customer` (`id`, `name`, `date_of_birth`, `gender`, `house`, `street`, `city`, `state`, `phone_number`, `email`, `username`, `password`) VALUES
(1, 'Chandrasekharan', '1996-04-22', 'Male', 'da', 'Palarivattom ,Kochi ,Pin : 682025', 'Kochi - Kerala', 'Kerala', '75588400004', 'gokul@gmail.com', 'gokul', '123'),
(2, 'Tency Titus', '2003-12-01', 'Female', 'Nullivilakam', 'Elappara', 'Idukki', 'Kerala', '8590902737', 'tencytitus1@gmail.com', 'Tency', 'Tency@03');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_feedback`
--

CREATE TABLE `shoeshop_feedback` (
  `id` bigint(20) NOT NULL,
  `uid` varchar(150) NOT NULL,
  `feedback` varchar(150) NOT NULL,
  `date` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `shoeshop_feedback`
--

INSERT INTO `shoeshop_feedback` (`id`, `uid`, `feedback`, `date`) VALUES
(1, '1', '			good 								', '2023-03-27'),
(2, '2', '			Good Product								', '2026-02-04'),
(3, '2', '		good 									', '2026-02-05'),
(4, '2', '		good 									', '2026-02-05'),
(5, '2', '			nice shoes								', '2026-02-05');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_productpayment`
--

CREATE TABLE `shoeshop_productpayment` (
  `id` bigint(20) NOT NULL,
  `productname` varchar(150) NOT NULL,
  `rate` varchar(150) NOT NULL,
  `qty` varchar(150) NOT NULL,
  `date` varchar(150) NOT NULL,
  `cardname` varchar(150) NOT NULL,
  `cardnumber` varchar(150) NOT NULL,
  `cardtype` varchar(150) NOT NULL,
  `cardmonth` varchar(150) NOT NULL,
  `cardyear` varchar(150) NOT NULL,
  `cvv` varchar(150) NOT NULL,
  `uid` varchar(150) NOT NULL,
  `status` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `shoeshop_productpayment`
--

INSERT INTO `shoeshop_productpayment` (`id`, `productname`, `rate`, `qty`, `date`, `cardname`, `cardnumber`, `cardtype`, `cardmonth`, `cardyear`, `cvv`, `uid`, `status`) VALUES
(1, '3', '278', '2', '2023-03-20 15:58:53.450926', 'arun', '89898989898989', 'Credit', '04', '2024', '345', '1', 'paid'),
(2, '5', '690', '2', '2023-03-20 16:00:14.640157', 'arrrg', '89898989898989', 'Credit', '05', '2024', '456', '1', 'paid'),
(3, '3', '278', '2', '2023-03-20 16:01:50.903492', 'hkch', '89898989898989', 'Credit', '2', '2026', '345', '1', 'paid'),
(4, '4', '139', '1', '2026-02-04 16:28:06.441821', 'Tency Titus', '6875425798645735', 'Debit', '07', '2028', '<md5 HASH object @ 0x000001C92C82FDA0>', '2', 'paid'),
(5, '11', '3000', '5', '2026-02-05 10:59:19.660643', 'Tency Titus', '687542579864573', 'Debit', '07', '2025', '<md5 HASH object @ 0x000001E8D796D0F8>', '2', 'paid'),
(6, '9', '690', '2', '2026-02-05 11:06:48.257082', 'Tency Titus', '\' ', 'Debit', '07', '2027', 'cfa0860e83a4c3a763a7e62d825349f7', '2', 'paid'),
(7, '6', '145', '1', '2026-02-05 16:21:12.328747', 'Tency Titus', '\' ', 'Debit', '07', '2027', '06138bc5af6023646ede0e1f7c1eac75', '2', 'paid'),
(8, '6', '145', '1', '2026-02-05 16:31:52.829491', 'Tency Titus', '1=1', 'Debit', '07', '2026', '502e4a16930e414107ee22b6198c578f', '2', 'paid'),
(9, '3', '139', '1', '2026-02-05 16:32:23.345369', 'Tency Titus', '\' ', 'Credit', '07', '2026', '502e4a16930e414107ee22b6198c578f', '2', 'paid'),
(10, '8', '466', '1', '2026-02-05 16:38:46.503658', 'Tency Titus', '6875425798645735', 'Debit', '07', '2026', 'cf004fdc76fa1a4f25f62e0eb5261ca3', '2', 'paid');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_shoesize`
--

CREATE TABLE `shoeshop_shoesize` (
  `id` int(11) NOT NULL,
  `size` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `shoeshop_shoesize`
--

INSERT INTO `shoeshop_shoesize` (`id`, `size`) VALUES
(1, '7'),
(2, '7.5'),
(3, '8'),
(4, '8.5'),
(5, '9'),
(6, '9.5'),
(7, '10'),
(8, '10.5');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `shoeshop_adminproduct`
--
ALTER TABLE `shoeshop_adminproduct`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shoeshop_customer`
--
ALTER TABLE `shoeshop_customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shoeshop_feedback`
--
ALTER TABLE `shoeshop_feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shoeshop_productpayment`
--
ALTER TABLE `shoeshop_productpayment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shoeshop_shoesize`
--
ALTER TABLE `shoeshop_shoesize`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `shoeshop_adminproduct`
--
ALTER TABLE `shoeshop_adminproduct`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `shoeshop_customer`
--
ALTER TABLE `shoeshop_customer`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `shoeshop_feedback`
--
ALTER TABLE `shoeshop_feedback`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `shoeshop_productpayment`
--
ALTER TABLE `shoeshop_productpayment`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `shoeshop_shoesize`
--
ALTER TABLE `shoeshop_shoesize`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
