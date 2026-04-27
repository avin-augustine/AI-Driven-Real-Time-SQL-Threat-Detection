-- phpMyAdmin SQL Dump
-- version 4.1.6
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Mar 21, 2026 at 08:11 AM
-- Server version: 5.6.16
-- PHP Version: 5.5.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `toycar`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=65 ;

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
(25, 'Can add adminproduct', 7, 'add_adminproduct'),
(26, 'Can change adminproduct', 7, 'change_adminproduct'),
(27, 'Can delete adminproduct', 7, 'delete_adminproduct'),
(28, 'Can view adminproduct', 7, 'view_adminproduct'),
(29, 'Can add customer', 8, 'add_customer'),
(30, 'Can change customer', 8, 'change_customer'),
(31, 'Can delete customer', 8, 'delete_customer'),
(32, 'Can view customer', 8, 'view_customer'),
(33, 'Can add feedback', 9, 'add_feedback'),
(34, 'Can change feedback', 9, 'change_feedback'),
(35, 'Can delete feedback', 9, 'delete_feedback'),
(36, 'Can view feedback', 9, 'view_feedback'),
(37, 'Can add productpayment', 10, 'add_productpayment'),
(38, 'Can change productpayment', 10, 'change_productpayment'),
(39, 'Can delete productpayment', 10, 'delete_productpayment'),
(40, 'Can view productpayment', 10, 'view_productpayment'),
(41, 'Can add shoesize', 11, 'add_shoesize'),
(42, 'Can change shoesize', 11, 'change_shoesize'),
(43, 'Can delete shoesize', 11, 'delete_shoesize'),
(44, 'Can view shoesize', 11, 'view_shoesize'),
(45, 'Can add cart', 12, 'add_cart'),
(46, 'Can change cart', 12, 'change_cart'),
(47, 'Can delete cart', 12, 'delete_cart'),
(48, 'Can view cart', 12, 'view_cart'),
(49, 'Can add bank', 13, 'add_bank'),
(50, 'Can change bank', 13, 'change_bank'),
(51, 'Can delete bank', 13, 'delete_bank'),
(52, 'Can view bank', 13, 'view_bank'),
(53, 'Can add blocked ip', 14, 'add_blockedip'),
(54, 'Can change blocked ip', 14, 'change_blockedip'),
(55, 'Can delete blocked ip', 14, 'delete_blockedip'),
(56, 'Can view blocked ip', 14, 'view_blockedip'),
(57, 'Can add sql injection log', 15, 'add_sqlinjectionlog'),
(58, 'Can change sql injection log', 15, 'change_sqlinjectionlog'),
(59, 'Can delete sql injection log', 15, 'delete_sqlinjectionlog'),
(60, 'Can view sql injection log', 15, 'view_sqlinjectionlog'),
(61, 'Can add security block', 16, 'add_securityblock'),
(62, 'Can change security block', 16, 'change_securityblock'),
(63, 'Can delete security block', 16, 'delete_securityblock'),
(64, 'Can view security block', 16, 'view_securityblock');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=17 ;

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
(7, 'shoeshop', 'adminproduct'),
(13, 'shoeshop', 'bank'),
(14, 'shoeshop', 'blockedip'),
(12, 'shoeshop', 'cart'),
(8, 'shoeshop', 'customer'),
(9, 'shoeshop', 'feedback'),
(10, 'shoeshop', 'productpayment'),
(16, 'shoeshop', 'securityblock'),
(11, 'shoeshop', 'shoesize'),
(15, 'shoeshop', 'sqlinjectionlog');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=26 ;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-03-11 04:03:00.194163'),
(2, 'auth', '0001_initial', '2026-03-11 04:03:02.386910'),
(3, 'admin', '0001_initial', '2026-03-11 04:03:02.901085'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-03-11 04:03:02.917998'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-03-11 04:03:02.937282'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-03-11 04:03:03.154471'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-03-11 04:03:03.352127'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-03-11 04:03:03.485049'),
(9, 'auth', '0004_alter_user_username_opts', '2026-03-11 04:03:03.510410'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-03-11 04:03:03.631859'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-03-11 04:03:03.643140'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-03-11 04:03:03.668178'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-03-11 04:03:03.790744'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-03-11 04:03:03.938126'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-03-11 04:03:04.063837'),
(16, 'auth', '0011_update_proxy_permissions', '2026-03-11 04:03:04.079500'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-03-11 04:03:04.229536'),
(18, 'sessions', '0001_initial', '2026-03-11 04:03:04.478929'),
(19, 'shoeshop', '0001_initial', '2026-03-11 04:03:05.978310'),
(20, 'shoeshop', '0002_auto_20250329_0934', '2026-03-11 04:03:06.477753'),
(21, 'shoeshop', '0003_cart', '2026-03-11 09:17:41.337727'),
(22, 'shoeshop', '0004_bank', '2026-03-19 15:57:36.666174'),
(23, 'shoeshop', '0005_delete_bank', '2026-03-19 16:11:55.771680'),
(24, 'shoeshop', '0006_blockedip_sqlinjectionlog', '2026-03-19 17:02:45.098274'),
(25, 'shoeshop', '0007_auto_20260319_2300', '2026-03-19 17:31:05.393197');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('3f12wn4iprgpjca186mi3n5v79ktszv3', '.eJyrVirNTFGyMtRRKs1LzE1VslLKTU3PSFQC8lNzEzNzYAIO6SCeXnJ-LkiqOLUIKAGmagHBVxWA:1w394F:KxnvzI-RwS4MWtmnahPVE4X0qP8ElBylEeMvU2yf2LY', '2026-04-02 08:49:23.924280'),
('9a8f5cppm12c5o1kafxbmqylab5xqer7', '.eJyrVirNTFGyMtRRKs1LzE1VslLKTU3PSFQC8lNzEzNzYAIO6SCeXnJ-LkiqOLUIKAGmagHBVxWA:1w3667:CLYU_g06XTjShatPNLzii4zFC6WVdbYYrZxYTUvoOfA', '2026-04-02 05:39:07.433422'),
('e75xsv5xoc570bam6isxfi7q7vp7bdm4', '.eJyrVirNTFGyMtRRKs1LzE1VslLKTU3PSFQC8lNzEzNzYAIO6SCeXnJ-LkiqOLUIKAGmagHBVxWA:1w2kID:4mv88CaYz_OCLjD305uJkA2CRK0alrkq2HWzvB2v7r4', '2026-04-01 06:22:09.015520'),
('h30xm3af0ospwj2qfjq2g3cvqlnmdki4', '.eJyrVirNTFGyMtRRKs1LzE1VslLKTU3PSFQC8lNzEzNzYAIO6SCeXnJ-LkiqOLUIKAGmagHBVxWA:1w1Hn1:Hu3bGIbVg1DPUJlRrXhAFqzo7nEtP4-oEl9efuBDki0', '2026-03-28 05:43:55.448840'),
('m7bv9qhjf1j50xmy63lz0n0qy92wgzl2', 'e30:1w3Rc2:AT-1ixeJ0jKBU1Qed9lY-oWjnCrzUVzZSfHV_q-ZgD4', '2026-04-03 04:37:30.428776'),
('mgq518y4c0jzx9sbejocp96w01jnf249', 'e30:1w34nH:sdsSvol0i8-bfwUrJ--U7by5jcAYF-ikSllDvnq0K08', '2026-04-02 04:15:35.309472'),
('mi4h4c0pocnwhgzefvhs960qyxocma48', '.eJyrVirNTFGyMtRRKs1LzE1VslLKTU3PSFQC8lNzEzNzYAIO6SCeXnJ-LkiqOLUIKAGmagHBVxWA:1w37mA:P63z65VtdvGAhc6sOgxJej7V_aZmKd7n6zGryRAy2nQ', '2026-04-02 07:26:38.901650'),
('nm32g6yacgynflcesfkywesy23sxs0q5', '.eJyrVsrJT8_MK0lJLUnMzFGyUkpMyc3Mc0jPBfL0kvNzlXQgIjAZpVoAy3IRew:1w3I2Y:osDpb_1KwFl-vfiAfUORGiympIZX3Bnu25fsiK-b2kU', '2026-04-02 18:24:14.687479'),
('qz0w5woup0iw78k00bi28av6v2wshvqx', '.eJyrVirNTFGyMtRRKs1LzE1VslLKTU3PSFQC8lNzEzNzYAIO6SCeXnJ-LkiqOLUIKAGmagHBVxWA:1w0DYx:lMNFI3GFxqrwhX-ASXBaDAAndjb9LSGRFv3cVvA1Dm8', '2026-03-25 07:00:59.793906'),
('vitdvawmni5onxqsb7jr506xf5vwggy2', 'e30:1w3qUG:8KrAuSa1Ho3-DzP5S_0MKcQwSAxuRn-luc_Na0PWYAw', '2026-04-04 07:11:08.663636'),
('x6xulmt2mehkpf5zowxxw6ah37uphsdw', 'e30:1w1IE6:qA-Hh7-7XRC7JfjiOf_jF6r0_aVsRUjxGtrPltPJlRI', '2026-03-28 06:11:54.615845'),
('yfc3rlp2n87yl2r6ymbha4fgi4j0825q', '.eJyrVirNTFGyMtRRKs1LzE1VslLKTU3PSFQC8lNzEzNzYAIO6SCeXnJ-LkiqOLUIKAGmagHBVxWA:1w0Ipt:xBC9CXke5GZep_Skx1DdXrgBQdTo4wdy7-sMqCjkvNE', '2026-03-25 12:38:49.744224'),
('zabeept2ch36bz3q7sdahueeawzzgg57', 'e30:1w2lnn:KbDPc-S0gtIXAcXHT1Txaxhi5N0PED1AaAws8Qed-y0', '2026-04-01 07:58:51.369155');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_adminproduct`
--

CREATE TABLE IF NOT EXISTS `shoeshop_adminproduct` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_category` varchar(150) NOT NULL,
  `item_name` varchar(150) NOT NULL,
  `rate` varchar(120) NOT NULL,
  `description` varchar(120) NOT NULL,
  `image` varchar(150) NOT NULL,
  `qty` varchar(120) NOT NULL,
  `size` varchar(120) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=14 ;

--
-- Dumping data for table `shoeshop_adminproduct`
--

INSERT INTO `shoeshop_adminproduct` (`id`, `product_category`, `item_name`, `rate`, `description`, `image`, `qty`, `size`) VALUES
(1, 'Vintage', '1950s Classic Sedan', '1120', 'Premium vintage red sedan', 'vintage_1.png', '2', '1/18'),
(2, 'SUV/Jeep', 'Nightmare SUV 4x4', '1150', 'Matte black off-road SUV', 'suv_1.png', '5', '1/18'),
(3, 'Racing Cars', 'Formula Speed King', '1180', 'F1 style racing car', 'racing_1.png', '8', '1/18'),
(4, 'Vintage', '1960 Emerald Convertible', '1135', 'Classic green convertible', 'vintage_2.png', '0', '1/18'),
(5, 'SUV/Jeep', 'Overland Explorer 4x4', '1165', 'Orange rugged off-road Jeep', 'suv_2.png', '3', '1/18'),
(6, 'Racing Cars', 'GT Carbon Stealth', '1195', 'Silver endurance racing car', 'racing_2.png', '5', '1/18'),
(7, 'Vintage', '1950s Sunburst Pickup', '1110', 'Classic yellow pickup truck', 'vintage_3.png', '15', '1/18'),
(8, 'SUV/Jeep', 'Army Armor SUV', '1170', 'Rugged camouflage 4x4', 'suv_3.png', '1', ''),
(9, 'Racing Cars', 'Neon Drift Racer', '1160', 'Bright neon drift car', 'racing_3.png', '19', '1/18'),
(10, 'Racing Cars', 'Turbo Lightning X', '1210', 'Ultra fast racing model', 'racing_2.png', '5', '1/18'),
(11, 'Racing Cars', 'Drift Master Pro', '1140', 'Pro level drift racer', 'racing_1.png', '12', ''),
(12, 'Limited Editions', 'Golden Prestige Sports Car', '15000', 'A exclusive 24k gold-plated limited edition luxury sports car. Truly a collectors masterpiece.', 'toy_car_limited.png', '-13', '1:18'),
(13, 'Limited Editions', 'Bugatti Chiron Sky View', '12000', 'Limited edition Bugatti Chiron with unique Sky View roof and special blue/white finish.', 'bugatti_limited.png', '-3', '1:24');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_cart`
--

CREATE TABLE IF NOT EXISTS `shoeshop_cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `uid` varchar(150) NOT NULL,
  `pid` varchar(150) NOT NULL,
  `quantity` varchar(150) NOT NULL,
  `status` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=15 ;

--
-- Dumping data for table `shoeshop_cart`
--

INSERT INTO `shoeshop_cart` (`id`, `uid`, `pid`, `quantity`, `status`) VALUES
(1, '1', '1', '1', 'ordered'),
(2, '1', '8', '1', 'ordered'),
(3, '1', '6', '1', 'ordered'),
(4, '1', '4', '1', 'ordered'),
(5, '1', '5', '2', 'ordered'),
(6, '1', '1', '2', 'ordered'),
(7, '1', '12', '1', 'ordered'),
(8, '1', '13', '2', 'ordered'),
(9, '1', '8', '1', 'ordered'),
(10, '1', '13', '1', 'ordered'),
(11, '1', '5', '1', 'ordered'),
(12, '1', '4', '1', 'pending'),
(13, '4', '1', '1', 'pending'),
(14, '5', '7', '1', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_customer`
--

CREATE TABLE IF NOT EXISTS `shoeshop_customer` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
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
  `password` varchar(120) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `shoeshop_customer`
--

INSERT INTO `shoeshop_customer` (`id`, `name`, `date_of_birth`, `gender`, `house`, `street`, `city`, `state`, `phone_number`, `email`, `username`, `password`) VALUES
(4, 'megha ', '1999-06-12', 'female', 'rose villa', 'pala', 'kottayam', 'kerala', '8589959346', 'megha@gmail.com', ' megha', 'Megha123$'),
(5, 'avin', '2002-06-07', 'male', 'house', 'stret', 'koochi', 'kerala', '8876789556', 'avin123@gmail.com', 'avin', 'avin123');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_feedback`
--

CREATE TABLE IF NOT EXISTS `shoeshop_feedback` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `uid` varchar(150) NOT NULL,
  `feedback` varchar(150) NOT NULL,
  `date` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `shoeshop_feedback`
--

INSERT INTO `shoeshop_feedback` (`id`, `uid`, `feedback`, `date`) VALUES
(1, '1', 'Good', '2026-03-11');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_productpayment`
--

CREATE TABLE IF NOT EXISTS `shoeshop_productpayment` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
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
  `status` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=48 ;

--
-- Dumping data for table `shoeshop_productpayment`
--

INSERT INTO `shoeshop_productpayment` (`id`, `productname`, `rate`, `qty`, `date`, `cardname`, `cardnumber`, `cardtype`, `cardmonth`, `cardyear`, `cvv`, `uid`, `status`) VALUES
(1, '1950s Classic Sedan', '1120', '1', '2026-03-11 14:59:32.011692', 'federal bank', 'SECURE:OTg3NjU0MzIxMjM0NTY3OA==', 'Credit', '04', '2025', 'a73ab888363736220eb589458721088241ee10059b1f5898a13fe9c2e14fcd8c', '1', 'paid'),
(2, 'Army Armor SUV', '1175', '1', '2026-03-11 14:59:32.011692', 'federal bank', 'SECURE:OTg3NjU0MzIxMjM0NTY3OA==', 'Credit', '04', '2025', 'a73ab888363736220eb589458721088241ee10059b1f5898a13fe9c2e14fcd8c', '1', 'paid'),
(3, '5', '1165', '1', '2026-03-11 15:08:00.053795', 'sb', 'SECURE:ODc2NTQzMjEyMzQ1Njc4OQ==', 'Debit', '08', '2026', 'a73ab888363736220eb589458721088241ee10059b1f5898a13fe9c2e14fcd8c', '1', 'paid'),
(4, '9', '1160', '1', '2026-03-11 15:14:10.117602', 'sb', 'SECURE:OTg3NjU0MzIxMjM0NTY3OA==', 'Credit', '09', '2026', 'a73ab888363736220eb589458721088241ee10059b1f5898a13fe9c2e14fcd8c', '1', 'paid'),
(43, 'Overland Explorer 4x4', '1165', '1', '2026-03-19 22:08:30.646507', 'milen', '5432345678909865666777', 'Credit', '09', '2026', '765', '1', 'paid'),
(44, '5', '1165', '1', '2026-03-19 23:43:40.057154', 'sbi', '8987665445567787', 'Credit', '08', '2027', '764', '4', 'paid'),
(45, '5', '1165', '1', '2026-03-20 10:03:52.878534', 'sha', '9876543212345678', 'Credit', '09', '2026', '987', '4', 'paid'),
(46, '12', '15000', '1', '2026-03-21 11:30:26.775563', 'sbi', '9876543212345678', 'Credit', '08', '2026', '876', '4', 'paid'),
(47, '4', '1135', '1', '2026-03-21 11:32:25.935453', 'sby', '9876543212345678', 'Credit', '09', '2027', '234', '4', 'paid');

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_securityblock`
--

CREATE TABLE IF NOT EXISTS `shoeshop_securityblock` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(150) DEFAULT NULL,
  `user_id` varchar(150) DEFAULT NULL,
  `blocked_at` datetime(6) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_shoesize`
--

CREATE TABLE IF NOT EXISTS `shoeshop_shoesize` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `size` varchar(150) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

-- --------------------------------------------------------

--
-- Table structure for table `shoeshop_sqlinjectionlog`
--

CREATE TABLE IF NOT EXISTS `shoeshop_sqlinjectionlog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(150) NOT NULL,
  `user_id` varchar(150) DEFAULT NULL,
  `suspicious_input` longtext NOT NULL,
  `detected_at` datetime(6) NOT NULL,
  `location` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `shoeshop_sqlinjectionlog`
--

INSERT INTO `shoeshop_sqlinjectionlog` (`id`, `ip_address`, `user_id`, `suspicious_input`, `detected_at`, `location`) VALUES
(1, '127.0.0.1', 'Anonymous', 'admin', '2026-03-19 17:04:42.086972', 'Login-Password'),
(2, '127.0.0.1', '1', 'sb{12344 megha jacob 567890}', '2026-03-19 17:13:42.065014', 'Cart-Payment-Name'),
(3, '127.0.0.1', '4', 'sb{12344 megha jacob 567890}', '2026-03-19 18:13:10.046135', 'Payment-Name'),
(4, '127.0.0.1', '4', 'sb{12344 megha jacob 567890}', '2026-03-19 18:23:43.476887', 'Payment-Name'),
(5, '127.0.0.1', '4', 'sb{12344 megha jacob 567890}', '2026-03-20 04:33:29.795162', 'Payment-Name'),
(6, '127.0.0.1', '4', 'sb{12344 megha jacob 567890}', '2026-03-21 05:59:58.018791', 'Payment-Name'),
(7, '127.0.0.1', 'Anonymous', 'admin', '2026-03-21 06:04:04.417519', 'Login-Password'),
(8, '127.0.0.1', '5', 'sb{12344 megha jacob 567890}', '2026-03-21 06:21:14.530775', 'Cart-Payment-Name');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`);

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
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
