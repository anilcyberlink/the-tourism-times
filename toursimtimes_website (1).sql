-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 03, 2025 at 04:39 PM
-- Server version: 5.7.44
-- PHP Version: 8.1.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `toursimtimes_website`
--

-- --------------------------------------------------------

--
-- Table structure for table `cl_adminmenu_user`
--

CREATE TABLE `cl_adminmenu_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `adminmenu_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_adminmenu_user`
--

INSERT INTO `cl_adminmenu_user` (`id`, `user_id`, `adminmenu_id`) VALUES
(9, 2, 2),
(10, 2, 3),
(11, 2, 5),
(12, 2, 8),
(13, 2, 9),
(15, 5, 2),
(16, 5, 3),
(19, 5, 8),
(20, 5, 9),
(21, 5, 6),
(33, 6, 1),
(34, 6, 2),
(35, 7, 2),
(36, 6, 3),
(37, 6, 4),
(38, 6, 7),
(39, 6, 8),
(40, 6, 9),
(41, 6, 10),
(42, 6, 11),
(43, 6, 12),
(44, 7, 4),
(45, 8, 2),
(47, 9, 2);

-- --------------------------------------------------------

--
-- Table structure for table `cl_admin_menu`
--

CREATE TABLE `cl_admin_menu` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_admin_menu`
--

INSERT INTO `cl_admin_menu` (`id`, `title`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Manage Posts', '1', '2020-08-18 05:51:20', '2020-08-18 05:51:20'),
(2, 'Manage News', '1', '2020-08-18 05:51:26', '2020-08-18 05:51:26'),
(3, 'Manage Advertisement', '1', '2020-08-18 05:51:33', '2020-08-18 05:51:33'),
(4, 'Manage Users', '0', '2020-08-18 05:51:38', '2020-08-18 05:51:38'),
(5, 'Manage Content Writer', '0', '2020-08-18 05:51:55', '2020-08-18 05:51:55'),
(6, 'Manage Media', '0', '2020-08-18 05:51:59', '2021-06-20 02:53:18'),
(7, 'Headline News', '1', '2021-06-20 02:49:41', '2021-06-20 02:49:41'),
(8, 'Latest News', '1', '2021-06-20 02:49:50', '2024-09-22 06:26:10'),
(9, 'Settings', '1', '2021-06-20 02:52:38', '2021-06-20 02:53:21'),
(10, 'Manage Tags', '1', '2024-09-22 06:25:42', '2024-09-22 06:25:42'),
(11, 'Manage Comments', '1', '2024-09-22 06:25:54', '2024-09-22 06:25:54'),
(12, 'Verify News', '1', '2024-09-22 07:04:24', '2024-09-22 07:04:24');

-- --------------------------------------------------------

--
-- Table structure for table `cl_advertisement`
--

CREATE TABLE `cl_advertisement` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` int(11) NOT NULL,
  `client_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `add_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `add_size` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `add_vender` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_advertisement`
--

INSERT INTO `cl_advertisement` (`id`, `title`, `position`, `client_name`, `client_link`, `start_date`, `end_date`, `add_image`, `add_size`, `add_vender`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Home Page - 1', 1, NULL, NULL, NULL, NULL, 'category-download-3v3s1gnZ5dumqIycm2tavUEtqSttxbFAe6dxnlhh.jpg', '1230 X 110', NULL, '0', '2019-01-29 23:12:38', '2024-11-15 06:54:42'),
(2, 'Home Page - 2', 2, NULL, NULL, NULL, NULL, 'category-ad-87Hx3qIN0lIMPYR0MAyf6fU18sPWRdUWZTsDEt2w.jpg', '1230 X 110', NULL, '1', '2019-01-30 00:09:47', '2024-11-15 10:02:27'),
(3, 'Home Page - 3', 3, NULL, NULL, NULL, NULL, 'category-ad-g65vBFfZ2yLf8y7j2MSLy5QDCUC08YbWP4pio93u.jpg', '1230 X 110', NULL, '1', '2019-01-30 00:57:21', '2024-11-15 10:02:37'),
(4, 'Home Page - 4', 4, 'recon nepal', NULL, NULL, NULL, 'category-ad-5ojhcWJ7Ixi47OmPuSS5ZoAEvh5IqrnzxjMiHzo5.jpg', '1230 X 110', NULL, '1', '2019-01-30 01:02:43', '2024-11-15 10:02:55'),
(5, 'Home Page - 5', 5, NULL, NULL, NULL, NULL, 'category-category-small-ad-1-z2yxn7f52noqpqaz7n6wvr7zucjy9qo2fv6gszdr-R4YwtiEh5ZRXl7yFAfGKzvnrO59jPXqPGue9Jc4R.jpg', '300 X 150', NULL, '1', '2019-01-30 01:09:42', '2024-11-15 10:07:44'),
(6, 'Home Page - 6', 6, NULL, NULL, NULL, NULL, 'category-category-small-ad-1-z2yxn7f52noqpqaz7n6wvr7zucjy9qo2fv6gszdr-zrzNlc5nxVEwyyJGaKOz2V64IGowysZbCJJUbnBB.jpg', '300 X 150', NULL, '1', '2019-01-30 01:11:26', '2024-11-15 10:07:32'),
(7, 'Home Page - 7', 7, NULL, NULL, NULL, NULL, 'category-category-small-ad-1-z2yxn7f52noqpqaz7n6wvr7zucjy9qo2fv6gszdr-DAa55xGZrH6GY4B24JZtqCXaEFXOoIFysQ8h0GqO.jpg', '300 X 150', NULL, '1', '2019-01-30 01:13:37', '2024-11-15 10:07:20'),
(8, 'Home Page - 8', 8, NULL, NULL, NULL, NULL, 'category-ad-e1NfM6s6qIaWz0TkRVpVG95sw2yiVeZJVgsacsWi.jpg', '1230 X 110', NULL, '1', '2019-01-30 01:14:23', '2024-11-15 10:03:47'),
(9, 'List-Page-1', 9, NULL, NULL, NULL, NULL, 'category-ad-9DludBKpkjD12tNw6vkTBikV6vw7ynNRaiWhm1Qh.jpg', '1230 X 110', NULL, '1', '2024-09-25 08:50:28', '2024-11-15 10:03:35'),
(10, 'List-Page-2', 10, NULL, NULL, NULL, NULL, 'category-category-small-ad-1-z2yxn7f52noqpqaz7n6wvr7zucjy9qo2fv6gszdr-4URbk8cT6BtvH9ntSLm9VGQCPs2dgQWxX9jfrOt4.jpg', '300 X 150', NULL, '1', '2024-09-25 08:54:35', '2024-11-15 10:06:57'),
(18, 'Detail Page - 1', 18, NULL, NULL, NULL, NULL, 'category-ad-LSqOa6loyNeHZoS5Me9K7msT6R5OzND4uPQPzh1B.jpg', '1230 X 110', NULL, '1', '2019-01-30 02:22:05', '2024-11-15 09:59:51'),
(19, 'Detail Page - 2', 19, NULL, NULL, NULL, NULL, 'category-ad-eTneLetYG824nBYxl3pjIRtRJGS3d4rlQWnGwILq.jpg', '1230 X 110', NULL, '1', '2019-01-30 02:22:44', '2024-11-15 10:03:25'),
(20, 'Detail Page - 3', 20, NULL, NULL, NULL, NULL, 'category-small-ad-1-z2YXN7f52NoqpqAZ7N6wvR7Zucjy9Qo2fv6gszdr.gif', '300 X 150', NULL, '0', '2019-01-30 02:23:12', '2024-11-15 06:57:58');

-- --------------------------------------------------------

--
-- Table structure for table `cl_authors`
--

CREATE TABLE `cl_authors` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cl_banner`
--

CREATE TABLE `cl_banner` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caption` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `picture` text COLLATE utf8mb4_unicode_ci,
  `link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cl_content_writer`
--

CREATE TABLE `cl_content_writer` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uri` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ordering` int(11) DEFAULT NULL,
  `facebook` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thumbnail` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_content_writer`
--

INSERT INTO `cl_content_writer` (`id`, `name`, `email`, `phone`, `uri`, `ordering`, `facebook`, `twitter`, `instagram`, `thumbnail`, `description`, `created_at`, `updated_at`) VALUES
(1, 'The Tourism Times', '1', NULL, '164472429565933', 1, NULL, NULL, NULL, '1655036475341446.jpg', NULL, '2022-02-13 03:51:35', '2024-09-22 12:45:40');

-- --------------------------------------------------------

--
-- Table structure for table `cl_country`
--

CREATE TABLE `cl_country` (
  `id` int(11) NOT NULL,
  `country` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `cl_country`
--

INSERT INTO `cl_country` (`id`, `country`, `created_at`, `updated_at`) VALUES
(1, 'Afghanistan', NULL, NULL),
(3, 'Aland Islands', NULL, NULL),
(4, 'Albania', NULL, NULL),
(5, 'Algeria', NULL, NULL),
(6, 'American Samoa', NULL, NULL),
(7, 'Andorra', NULL, NULL),
(8, 'Angola', NULL, NULL),
(9, 'Anguilla', NULL, NULL),
(10, 'Antarctica', NULL, NULL),
(11, 'Antigua ', NULL, NULL),
(12, 'Argentina ', NULL, NULL),
(13, 'Armenia ', NULL, NULL),
(14, 'Aruba ', NULL, NULL),
(15, 'Australia', NULL, NULL),
(16, 'Austria ', NULL, NULL),
(17, 'Azerbaijan', NULL, NULL),
(18, 'Bahamas', NULL, NULL),
(19, 'Bahrain ', NULL, NULL),
(20, 'Bangladesh', NULL, NULL),
(21, 'Barbados', NULL, NULL),
(22, 'Barbuda ', NULL, NULL),
(23, 'Belarus ', NULL, NULL),
(24, 'Belgium ', NULL, NULL),
(25, 'Belize', NULL, NULL),
(26, 'Benin ', NULL, NULL),
(27, 'Bermuda ', NULL, NULL),
(28, 'Bhutan ', NULL, NULL),
(29, 'Bolivia', NULL, NULL),
(30, 'Bosnia ', NULL, NULL),
(31, 'Botswana', NULL, NULL),
(32, 'Bouvet Island', NULL, NULL),
(33, 'Brazil', NULL, NULL),
(34, 'British Indian Ocean Territory', NULL, NULL),
(35, 'Brunei Darussalam ', NULL, NULL),
(36, 'Bulgaria ', NULL, NULL),
(37, 'Burkina Faso ', NULL, NULL),
(38, 'Burundi ', NULL, NULL),
(39, 'Caicos Islands', NULL, NULL),
(40, 'Cambodia ', NULL, NULL),
(41, 'Cameroon ', NULL, NULL),
(42, 'Canada ', NULL, NULL),
(43, 'Cape Verde', NULL, NULL),
(44, 'Cayman Islands', NULL, NULL),
(45, 'Central African Republic ', NULL, NULL),
(46, 'Chad ', NULL, NULL),
(47, 'Chile ', NULL, NULL),
(48, 'China ', NULL, NULL),
(49, 'Christmas Island', NULL, NULL),
(50, 'Cocos (Keeling) Islands ', NULL, NULL),
(51, 'Colombia', NULL, NULL),
(52, 'Comoros', NULL, NULL),
(53, 'Republic of Congo ', NULL, NULL),
(54, 'Democratic Republic of the congo', NULL, NULL),
(55, 'Cook Islands ', NULL, NULL),
(56, 'Costa Rica ', NULL, NULL),
(57, 'Cote d\'Ivoire', NULL, NULL),
(58, 'Croatia ', NULL, NULL),
(59, 'Cuba ', NULL, NULL),
(60, 'Cyprus', NULL, NULL),
(61, 'Czech Republic', NULL, NULL),
(62, 'Denmark ', NULL, NULL),
(63, 'Djibouti ', NULL, NULL),
(64, 'Dominica ', NULL, NULL),
(65, ' Dominican Republic', NULL, NULL),
(66, 'Ecuador ', NULL, NULL),
(67, 'Egypt', NULL, NULL),
(68, 'El Salvador', NULL, NULL),
(69, 'Equatorial Guinea', NULL, NULL),
(70, 'Eritrea', NULL, NULL),
(71, 'Estonia ', NULL, NULL),
(72, 'Ethiopia ', NULL, NULL),
(73, 'Falkland Islands (Malvinas)', NULL, NULL),
(74, 'Faroe Islands  ', NULL, NULL),
(75, 'Fiji', NULL, NULL),
(76, 'Finland ', NULL, NULL),
(77, 'France ', NULL, NULL),
(78, 'French Guiana', NULL, NULL),
(79, 'French Polynesia', NULL, NULL),
(80, 'French Southern Territories ', NULL, NULL),
(81, 'Futuna Islands', NULL, NULL),
(82, 'Gabon  ', NULL, NULL),
(83, 'Gambia ', NULL, NULL),
(84, 'Georgia ', NULL, NULL),
(85, 'Germany ', NULL, NULL),
(86, 'Ghana ', NULL, NULL),
(87, 'Gibraltar ', NULL, NULL),
(88, 'Greece ', NULL, NULL),
(89, 'Greenland', NULL, NULL),
(90, 'Grenada ', NULL, NULL),
(91, 'Guadeloupe', NULL, NULL),
(92, 'Guam ', NULL, NULL),
(93, 'Guatemala', NULL, NULL),
(94, 'Guernsey', NULL, NULL),
(95, 'Guinea ', NULL, NULL),
(96, 'Guinea-Bissau', NULL, NULL),
(97, 'Guyana ', NULL, NULL),
(98, 'Haiti ', NULL, NULL),
(99, 'Heard', NULL, NULL),
(100, 'Herzegovina ', NULL, NULL),
(101, 'Holy See ', NULL, NULL),
(102, 'Honduras', NULL, NULL),
(103, 'Hong Kong', NULL, NULL),
(104, 'Hungary', NULL, NULL),
(105, 'Iceland ', NULL, NULL),
(106, 'India ', NULL, NULL),
(107, 'Indonesia ', NULL, NULL),
(108, 'Iran (Islamic Republic of)', NULL, NULL),
(109, 'Iraq', NULL, NULL),
(110, 'Ireland', NULL, NULL),
(111, 'Isle of Man', NULL, NULL),
(112, 'Israel ', NULL, NULL),
(113, 'Italy', NULL, NULL),
(114, 'Jamaica', NULL, NULL),
(115, 'Jan Mayen Islands', NULL, NULL),
(116, 'Japan ', NULL, NULL),
(117, 'Jersey', NULL, NULL),
(118, 'Jordan ', NULL, NULL),
(119, 'Kazakhstan', NULL, NULL),
(120, 'Kenya', NULL, NULL),
(121, 'Kiribati ', NULL, NULL),
(122, 'Korea ', NULL, NULL),
(123, 'Korea (Democratic)', NULL, NULL),
(124, 'Kuwait ', NULL, NULL),
(125, 'Kyrgyzstan', NULL, NULL),
(126, 'Lao ', NULL, NULL),
(127, 'Latvia', NULL, NULL),
(128, 'Lebanon ', NULL, NULL),
(129, 'Lesotho ', NULL, NULL),
(130, 'Liberia', NULL, NULL),
(131, 'Libyan Arab Jamahiriya', NULL, NULL),
(132, 'Liechtenstein', NULL, NULL),
(133, 'Lithuania ', NULL, NULL),
(134, 'Luxembourg ', NULL, NULL),
(135, 'Macao', NULL, NULL),
(136, 'Macedonia ', NULL, NULL),
(137, 'Madagascar ', NULL, NULL),
(138, 'Malawi ', NULL, NULL),
(139, 'Malaysia ', NULL, NULL),
(140, 'Maldives ', NULL, NULL),
(141, 'Mali', NULL, NULL),
(142, 'Malta ', NULL, NULL),
(143, 'Marshall Islands', NULL, NULL),
(144, 'Martinique ', NULL, NULL),
(145, 'Mauritania ', NULL, NULL),
(146, 'Mauritius', NULL, NULL),
(147, 'Mayotte', NULL, NULL),
(148, 'McDonald Islands', NULL, NULL),
(149, 'Mexico ', NULL, NULL),
(150, 'Micronesia ', NULL, NULL),
(151, 'Miquelon', NULL, NULL),
(152, 'Moldova ', NULL, NULL),
(153, 'Monaco ', NULL, NULL),
(154, 'Mongolia ', NULL, NULL),
(155, 'Montenegro ', NULL, NULL),
(156, 'Montserrat', NULL, NULL),
(157, 'Morocco ', NULL, NULL),
(158, 'Mozambique', NULL, NULL),
(159, 'Myanmar ', NULL, NULL),
(160, 'Namibia ', NULL, NULL),
(161, 'Nauru', NULL, NULL),
(162, 'Nepal ', NULL, NULL),
(163, 'Netherlands', NULL, NULL),
(164, 'Netherlands Antilles ', NULL, NULL),
(165, 'Nevis ', NULL, NULL),
(166, 'New Caledonia', NULL, NULL),
(167, 'New Zealand ', NULL, NULL),
(168, 'Nicaragua', NULL, NULL),
(169, 'Niger ', NULL, NULL),
(170, 'Nigeria', NULL, NULL),
(171, 'Niue', NULL, NULL),
(172, 'Norfolk Island ', NULL, NULL),
(173, 'Northern Mariana Islands ', NULL, NULL),
(174, 'Norway ', NULL, NULL),
(175, 'Oman ', NULL, NULL),
(176, 'Pakistan', NULL, NULL),
(177, 'Palau ', NULL, NULL),
(178, 'Palestinian Territory Occupied', NULL, NULL),
(179, 'Panama ', NULL, NULL),
(180, 'Papua New Guinea', NULL, NULL),
(181, 'Paraguay ', NULL, NULL),
(182, 'Peru ', NULL, NULL),
(183, 'Philippines ', NULL, NULL),
(184, 'Pitcairn ', NULL, NULL),
(185, 'Poland', NULL, NULL),
(186, 'Portugal', NULL, NULL),
(187, 'Principe ', NULL, NULL),
(188, 'Puerto Rico ', NULL, NULL),
(189, 'Qatar ', NULL, NULL),
(190, 'Reunion ', NULL, NULL),
(191, 'Romania ', NULL, NULL),
(192, 'Russian Federation', NULL, NULL),
(193, 'Rwanda ', NULL, NULL),
(194, 'Saint Barthelemy', NULL, NULL),
(195, 'Saint Helena', NULL, NULL),
(196, 'Saint Kitts ', NULL, NULL),
(197, 'Saint Lucia ', NULL, NULL),
(198, 'Saint Martin (French part)', NULL, NULL),
(199, 'Saint Pierre ', NULL, NULL),
(200, 'Saint Vincent ', NULL, NULL),
(201, 'Samoa', NULL, NULL),
(202, 'San Marino ', NULL, NULL),
(203, 'Sao Tome ', NULL, NULL),
(204, 'Saudi Arabia', NULL, NULL),
(205, 'Senegal ', NULL, NULL),
(206, 'Serbia ', NULL, NULL),
(207, 'Seychelles ', NULL, NULL),
(208, 'Sierra Leone', NULL, NULL),
(209, 'Singapore', NULL, NULL),
(210, 'Slovakia', NULL, NULL),
(211, 'Slovenia ', NULL, NULL),
(212, 'Solomon Islands', NULL, NULL),
(213, 'Somalia ', NULL, NULL),
(214, 'South Africa', NULL, NULL),
(215, 'South Georgia ', NULL, NULL),
(216, 'South Sandwich Islands', NULL, NULL),
(217, 'Spain', NULL, NULL),
(218, 'Sri Lanka', NULL, NULL),
(219, 'Sudan', NULL, NULL),
(220, 'Suriname', NULL, NULL),
(221, 'Svalbard ', NULL, NULL),
(222, 'Swaziland ', NULL, NULL),
(223, 'Sweden ', NULL, NULL),
(224, 'Switzerland', NULL, NULL),
(225, 'Syrian Arab Republic', NULL, NULL),
(226, 'Taiwan ', NULL, NULL),
(227, 'Tajikistan ', NULL, NULL),
(228, 'Tanzania ', NULL, NULL),
(229, 'Thailand ', NULL, NULL),
(230, 'The Grenadines ', NULL, NULL),
(231, 'Timor-Leste', NULL, NULL),
(232, 'Tobago', NULL, NULL),
(233, 'Togo ', NULL, NULL),
(234, 'Tokelau', NULL, NULL),
(235, 'Tonga ', NULL, NULL),
(236, 'Trinidad ', NULL, NULL),
(237, 'Tunisia ', NULL, NULL),
(238, 'Turkey ', NULL, NULL),
(239, 'Turkmenistan ', NULL, NULL),
(240, 'Turks Islands ', NULL, NULL),
(241, 'Tuvalu', NULL, NULL),
(242, 'Uganda ', NULL, NULL),
(243, 'Ukraine ', NULL, NULL),
(244, 'United Arab Emirates', NULL, NULL),
(245, 'United Kingdom', NULL, NULL),
(246, 'United States ', NULL, NULL),
(247, 'Uruguay ', NULL, NULL),
(248, 'US Minor Outlying Islands ', NULL, NULL),
(249, 'Uzbekistan ', NULL, NULL),
(250, 'Vanuatu ', NULL, NULL),
(251, 'Vatican City State ', NULL, NULL),
(252, 'Venezuela Vietnam ', NULL, NULL),
(253, 'Virgin Islands (British) ', NULL, NULL),
(254, 'Virgin Islands (US)', NULL, NULL),
(255, 'Wallis ', NULL, NULL),
(256, 'Western Sahara', NULL, NULL),
(257, 'Yemen', NULL, NULL),
(258, 'Zambia', NULL, NULL),
(259, 'Zimbabwe', NULL, NULL),
(1, 'Afghanistan', NULL, NULL),
(3, 'Aland Islands', NULL, NULL),
(4, 'Albania', NULL, NULL),
(5, 'Algeria', NULL, NULL),
(6, 'American Samoa', NULL, NULL),
(7, 'Andorra', NULL, NULL),
(8, 'Angola', NULL, NULL),
(9, 'Anguilla', NULL, NULL),
(10, 'Antarctica', NULL, NULL),
(11, 'Antigua ', NULL, NULL),
(12, 'Argentina ', NULL, NULL),
(13, 'Armenia ', NULL, NULL),
(14, 'Aruba ', NULL, NULL),
(15, 'Australia', NULL, NULL),
(16, 'Austria ', NULL, NULL),
(17, 'Azerbaijan', NULL, NULL),
(18, 'Bahamas', NULL, NULL),
(19, 'Bahrain ', NULL, NULL),
(20, 'Bangladesh', NULL, NULL),
(21, 'Barbados', NULL, NULL),
(22, 'Barbuda ', NULL, NULL),
(23, 'Belarus ', NULL, NULL),
(24, 'Belgium ', NULL, NULL),
(25, 'Belize', NULL, NULL),
(26, 'Benin ', NULL, NULL),
(27, 'Bermuda ', NULL, NULL),
(28, 'Bhutan ', NULL, NULL),
(29, 'Bolivia', NULL, NULL),
(30, 'Bosnia ', NULL, NULL),
(31, 'Botswana', NULL, NULL),
(32, 'Bouvet Island', NULL, NULL),
(33, 'Brazil', NULL, NULL),
(34, 'British Indian Ocean Territory', NULL, NULL),
(35, 'Brunei Darussalam ', NULL, NULL),
(36, 'Bulgaria ', NULL, NULL),
(37, 'Burkina Faso ', NULL, NULL),
(38, 'Burundi ', NULL, NULL),
(39, 'Caicos Islands', NULL, NULL),
(40, 'Cambodia ', NULL, NULL),
(41, 'Cameroon ', NULL, NULL),
(42, 'Canada ', NULL, NULL),
(43, 'Cape Verde', NULL, NULL),
(44, 'Cayman Islands', NULL, NULL),
(45, 'Central African Republic ', NULL, NULL),
(46, 'Chad ', NULL, NULL),
(47, 'Chile ', NULL, NULL),
(48, 'China ', NULL, NULL),
(49, 'Christmas Island', NULL, NULL),
(50, 'Cocos (Keeling) Islands ', NULL, NULL),
(51, 'Colombia', NULL, NULL),
(52, 'Comoros', NULL, NULL),
(53, 'Republic of Congo ', NULL, NULL),
(54, 'Democratic Republic of the congo', NULL, NULL),
(55, 'Cook Islands ', NULL, NULL),
(56, 'Costa Rica ', NULL, NULL),
(57, 'Cote d\'Ivoire', NULL, NULL),
(58, 'Croatia ', NULL, NULL),
(59, 'Cuba ', NULL, NULL),
(60, 'Cyprus', NULL, NULL),
(61, 'Czech Republic', NULL, NULL),
(62, 'Denmark ', NULL, NULL),
(63, 'Djibouti ', NULL, NULL),
(64, 'Dominica ', NULL, NULL),
(65, ' Dominican Republic', NULL, NULL),
(66, 'Ecuador ', NULL, NULL),
(67, 'Egypt', NULL, NULL),
(68, 'El Salvador', NULL, NULL),
(69, 'Equatorial Guinea', NULL, NULL),
(70, 'Eritrea', NULL, NULL),
(71, 'Estonia ', NULL, NULL),
(72, 'Ethiopia ', NULL, NULL),
(73, 'Falkland Islands (Malvinas)', NULL, NULL),
(74, 'Faroe Islands  ', NULL, NULL),
(75, 'Fiji', NULL, NULL),
(76, 'Finland ', NULL, NULL),
(77, 'France ', NULL, NULL),
(78, 'French Guiana', NULL, NULL),
(79, 'French Polynesia', NULL, NULL),
(80, 'French Southern Territories ', NULL, NULL),
(81, 'Futuna Islands', NULL, NULL),
(82, 'Gabon  ', NULL, NULL),
(83, 'Gambia ', NULL, NULL),
(84, 'Georgia ', NULL, NULL),
(85, 'Germany ', NULL, NULL),
(86, 'Ghana ', NULL, NULL),
(87, 'Gibraltar ', NULL, NULL),
(88, 'Greece ', NULL, NULL),
(89, 'Greenland', NULL, NULL),
(90, 'Grenada ', NULL, NULL),
(91, 'Guadeloupe', NULL, NULL),
(92, 'Guam ', NULL, NULL),
(93, 'Guatemala', NULL, NULL),
(94, 'Guernsey', NULL, NULL),
(95, 'Guinea ', NULL, NULL),
(96, 'Guinea-Bissau', NULL, NULL),
(97, 'Guyana ', NULL, NULL),
(98, 'Haiti ', NULL, NULL),
(99, 'Heard', NULL, NULL),
(100, 'Herzegovina ', NULL, NULL),
(101, 'Holy See ', NULL, NULL),
(102, 'Honduras', NULL, NULL),
(103, 'Hong Kong', NULL, NULL),
(104, 'Hungary', NULL, NULL),
(105, 'Iceland ', NULL, NULL),
(106, 'India ', NULL, NULL),
(107, 'Indonesia ', NULL, NULL),
(108, 'Iran (Islamic Republic of)', NULL, NULL),
(109, 'Iraq', NULL, NULL),
(110, 'Ireland', NULL, NULL),
(111, 'Isle of Man', NULL, NULL),
(112, 'Israel ', NULL, NULL),
(113, 'Italy', NULL, NULL),
(114, 'Jamaica', NULL, NULL),
(115, 'Jan Mayen Islands', NULL, NULL),
(116, 'Japan ', NULL, NULL),
(117, 'Jersey', NULL, NULL),
(118, 'Jordan ', NULL, NULL),
(119, 'Kazakhstan', NULL, NULL),
(120, 'Kenya', NULL, NULL),
(121, 'Kiribati ', NULL, NULL),
(122, 'Korea ', NULL, NULL),
(123, 'Korea (Democratic)', NULL, NULL),
(124, 'Kuwait ', NULL, NULL),
(125, 'Kyrgyzstan', NULL, NULL),
(126, 'Lao ', NULL, NULL),
(127, 'Latvia', NULL, NULL),
(128, 'Lebanon ', NULL, NULL),
(129, 'Lesotho ', NULL, NULL),
(130, 'Liberia', NULL, NULL),
(131, 'Libyan Arab Jamahiriya', NULL, NULL),
(132, 'Liechtenstein', NULL, NULL),
(133, 'Lithuania ', NULL, NULL),
(134, 'Luxembourg ', NULL, NULL),
(135, 'Macao', NULL, NULL),
(136, 'Macedonia ', NULL, NULL),
(137, 'Madagascar ', NULL, NULL),
(138, 'Malawi ', NULL, NULL),
(139, 'Malaysia ', NULL, NULL),
(140, 'Maldives ', NULL, NULL),
(141, 'Mali', NULL, NULL),
(142, 'Malta ', NULL, NULL),
(143, 'Marshall Islands', NULL, NULL),
(144, 'Martinique ', NULL, NULL),
(145, 'Mauritania ', NULL, NULL),
(146, 'Mauritius', NULL, NULL),
(147, 'Mayotte', NULL, NULL),
(148, 'McDonald Islands', NULL, NULL),
(149, 'Mexico ', NULL, NULL),
(150, 'Micronesia ', NULL, NULL),
(151, 'Miquelon', NULL, NULL),
(152, 'Moldova ', NULL, NULL),
(153, 'Monaco ', NULL, NULL),
(154, 'Mongolia ', NULL, NULL),
(155, 'Montenegro ', NULL, NULL),
(156, 'Montserrat', NULL, NULL),
(157, 'Morocco ', NULL, NULL),
(158, 'Mozambique', NULL, NULL),
(159, 'Myanmar ', NULL, NULL),
(160, 'Namibia ', NULL, NULL),
(161, 'Nauru', NULL, NULL),
(162, 'Nepal ', NULL, NULL),
(163, 'Netherlands', NULL, NULL),
(164, 'Netherlands Antilles ', NULL, NULL),
(165, 'Nevis ', NULL, NULL),
(166, 'New Caledonia', NULL, NULL),
(167, 'New Zealand ', NULL, NULL),
(168, 'Nicaragua', NULL, NULL),
(169, 'Niger ', NULL, NULL),
(170, 'Nigeria', NULL, NULL),
(171, 'Niue', NULL, NULL),
(172, 'Norfolk Island ', NULL, NULL),
(173, 'Northern Mariana Islands ', NULL, NULL),
(174, 'Norway ', NULL, NULL),
(175, 'Oman ', NULL, NULL),
(176, 'Pakistan', NULL, NULL),
(177, 'Palau ', NULL, NULL),
(178, 'Palestinian Territory Occupied', NULL, NULL),
(179, 'Panama ', NULL, NULL),
(180, 'Papua New Guinea', NULL, NULL),
(181, 'Paraguay ', NULL, NULL),
(182, 'Peru ', NULL, NULL),
(183, 'Philippines ', NULL, NULL),
(184, 'Pitcairn ', NULL, NULL),
(185, 'Poland', NULL, NULL),
(186, 'Portugal', NULL, NULL),
(187, 'Principe ', NULL, NULL),
(188, 'Puerto Rico ', NULL, NULL),
(189, 'Qatar ', NULL, NULL),
(190, 'Reunion ', NULL, NULL),
(191, 'Romania ', NULL, NULL),
(192, 'Russian Federation', NULL, NULL),
(193, 'Rwanda ', NULL, NULL),
(194, 'Saint Barthelemy', NULL, NULL),
(195, 'Saint Helena', NULL, NULL),
(196, 'Saint Kitts ', NULL, NULL),
(197, 'Saint Lucia ', NULL, NULL),
(198, 'Saint Martin (French part)', NULL, NULL),
(199, 'Saint Pierre ', NULL, NULL),
(200, 'Saint Vincent ', NULL, NULL),
(201, 'Samoa', NULL, NULL),
(202, 'San Marino ', NULL, NULL),
(203, 'Sao Tome ', NULL, NULL),
(204, 'Saudi Arabia', NULL, NULL),
(205, 'Senegal ', NULL, NULL),
(206, 'Serbia ', NULL, NULL),
(207, 'Seychelles ', NULL, NULL),
(208, 'Sierra Leone', NULL, NULL),
(209, 'Singapore', NULL, NULL),
(210, 'Slovakia', NULL, NULL),
(211, 'Slovenia ', NULL, NULL),
(212, 'Solomon Islands', NULL, NULL),
(213, 'Somalia ', NULL, NULL),
(214, 'South Africa', NULL, NULL),
(215, 'South Georgia ', NULL, NULL),
(216, 'South Sandwich Islands', NULL, NULL),
(217, 'Spain', NULL, NULL),
(218, 'Sri Lanka', NULL, NULL),
(219, 'Sudan', NULL, NULL),
(220, 'Suriname', NULL, NULL),
(221, 'Svalbard ', NULL, NULL),
(222, 'Swaziland ', NULL, NULL),
(223, 'Sweden ', NULL, NULL),
(224, 'Switzerland', NULL, NULL),
(225, 'Syrian Arab Republic', NULL, NULL),
(226, 'Taiwan ', NULL, NULL),
(227, 'Tajikistan ', NULL, NULL),
(228, 'Tanzania ', NULL, NULL),
(229, 'Thailand ', NULL, NULL),
(230, 'The Grenadines ', NULL, NULL),
(231, 'Timor-Leste', NULL, NULL),
(232, 'Tobago', NULL, NULL),
(233, 'Togo ', NULL, NULL),
(234, 'Tokelau', NULL, NULL),
(235, 'Tonga ', NULL, NULL),
(236, 'Trinidad ', NULL, NULL),
(237, 'Tunisia ', NULL, NULL),
(238, 'Turkey ', NULL, NULL),
(239, 'Turkmenistan ', NULL, NULL),
(240, 'Turks Islands ', NULL, NULL),
(241, 'Tuvalu', NULL, NULL),
(242, 'Uganda ', NULL, NULL),
(243, 'Ukraine ', NULL, NULL),
(244, 'United Arab Emirates', NULL, NULL),
(245, 'United Kingdom', NULL, NULL),
(246, 'United States ', NULL, NULL),
(247, 'Uruguay ', NULL, NULL),
(248, 'US Minor Outlying Islands ', NULL, NULL),
(249, 'Uzbekistan ', NULL, NULL),
(250, 'Vanuatu ', NULL, NULL),
(251, 'Vatican City State ', NULL, NULL),
(252, 'Venezuela Vietnam ', NULL, NULL),
(253, 'Virgin Islands (British) ', NULL, NULL),
(254, 'Virgin Islands (US)', NULL, NULL),
(255, 'Wallis ', NULL, NULL),
(256, 'Western Sahara', NULL, NULL),
(257, 'Yemen', NULL, NULL),
(258, 'Zambia', NULL, NULL),
(259, 'Zimbabwe', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cl_log`
--

CREATE TABLE `cl_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action_date` datetime DEFAULT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cl_media`
--

CREATE TABLE `cl_media` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thumbnail` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cl_members`
--

CREATE TABLE `cl_members` (
  `id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `designation` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department` int(11) DEFAULT NULL,
  `role_id` int(11) DEFAULT '2',
  `activation_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cl_multiple_document`
--

CREATE TABLE `cl_multiple_document` (
  `id` int(10) UNSIGNED NOT NULL,
  `post_id` int(11) NOT NULL DEFAULT '0',
  `post_category` int(11) DEFAULT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brief` text COLLATE utf8mb4_unicode_ci,
  `month` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cat_id` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_thumb` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `key_string` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `options` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ordering` int(11) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cl_multiple_image`
--

CREATE TABLE `cl_multiple_image` (
  `id` int(10) UNSIGNED NOT NULL,
  `post_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `cl_multiple_image`
--

INSERT INTO `cl_multiple_image` (`id`, `post_id`, `title`, `file_name`, `created_at`, `updated_at`) VALUES
(8, 169, NULL, '/storage/photos/1/Gasherbrum I-photo-imagine Nepal.jpg', '2025-08-01 05:29:38', '2025-08-01 05:29:38'),
(9, 169, 'abcd', '/storage/photos/1/images/66e7ecb1e7296.jpg', '2025-08-01 05:30:08', '2025-08-01 05:30:08'),
(12, 170, 'abcd', '/storage/photos/1/images/66e286d082cb5.jpg', '2025-08-03 06:06:23', '2025-08-03 06:08:10'),
(13, 170, 'xyz', '/storage/photos/1/images/66e7ecb1e7296.jpg', '2025-08-03 06:44:16', '2025-08-03 06:44:16');

-- --------------------------------------------------------

--
-- Table structure for table `cl_news`
--

CREATE TABLE `cl_news` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `author` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content_writer` int(11) DEFAULT '0',
  `template` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uri` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `news_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_title` text COLLATE utf8mb4_unicode_ci,
  `supporting_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `news_content` longtext COLLATE utf8mb4_unicode_ci,
  `news_excerpt` text COLLATE utf8mb4_unicode_ci,
  `news_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `news_category` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ordering` int(11) DEFAULT '0',
  `news_banner` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner_caption` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `news_thumbnail` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thumbnail_caption` longtext COLLATE utf8mb4_unicode_ci,
  `thumbnail_status` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `news_video` text COLLATE utf8mb4_unicode_ci,
  `video_status` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `meta_keyword` text COLLATE utf8mb4_unicode_ci,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `meta_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rough` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `custom_link` text COLLATE utf8mb4_unicode_ci,
  `status` enum('1','0') COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `published` enum('1','0') COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `visiter` int(11) NOT NULL DEFAULT '1',
  `is_specialnews` enum('0','1','2') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `is_headline` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `is_breaking_news` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `is_active` enum('1','0') COLLATE utf8mb4_unicode_ci DEFAULT '1',
  `is_draft` enum('1','0') COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `is_trashed` enum('1','0') COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `is_password_protected` enum('1','0') COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `comment` enum('1','0') COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `lang` enum('en','np') COLLATE utf8mb4_unicode_ci DEFAULT 'en',
  `date` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hour` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `minute` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_news`
--

INSERT INTO `cl_news` (`id`, `author`, `content_writer`, `template`, `uri`, `news_title`, `slug`, `sub_title`, `supporting_title`, `news_content`, `news_excerpt`, `news_type`, `news_category`, `ordering`, `news_banner`, `banner_caption`, `news_thumbnail`, `thumbnail_caption`, `thumbnail_status`, `news_video`, `video_status`, `meta_keyword`, `meta_description`, `meta_title`, `rough`, `custom_link`, `status`, `published`, `visiter`, `is_specialnews`, `is_headline`, `is_breaking_news`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `lang`, `date`, `hour`, `minute`, `created_at`, `updated_at`) VALUES
(4, '', 6, NULL, '172622987589355772', 'Conflicts of a 1.5 trillion dollar tourist industry | Transforming Business', 'conflicts-of-a-15-trillion-dollar-tourist-industry-transforming-business', NULL, NULL, '', NULL, '8', NULL, 1, NULL, NULL, '', NULL, '0', 'GDFArxyeTX0', '0', NULL, NULL, NULL, NULL, NULL, '1', '1', 1, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2024-09-16', NULL, NULL, '2024-09-13 12:17:55', '2025-08-03 05:24:46'),
(50, '', 6, NULL, '173165330021731302', '8K Expeditions assigned to fix Everest and Lhotse summit routes', '8k-expeditions-assigned-to-fix-everest-and-lhotse-summit-routes', NULL, NULL, '<p><strong>KATHMANDU: </strong>As the spring climbing season begins, preparations are underway to ensure safe and organized ascents on Nepal’s major peaks, including Mt Everest and Mt Lhotse.</p>\n<p>The Expedition Operators Association of Nepal (EOAN) has officially handed over the responsibility of summit route fixing on Everest and Lhotse to 8K Expeditions Pvt. Ltd., one of Nepal’s leading expedition companies.</p>\n<p>“8K will fix ropes from Camp II to the summits of both Everest and Lhotse,” said Lakpa Sherpa, Managing Director and Expedition Leader at 8K Expeditions. The company plans to deploy trained climbers to carry out the rope-fixing work and aims to complete the task before the second week of May, depending on weather conditions.</p>\n<p>Lakpa emphasized the critical importance of the task: “We are fully committed to ensuring the safety of hundreds of climbers by securing the route through the death zone.”</p>\n<p>This season, 8K Expeditions is hosting over 50 foreign climbers on Everest alone.</p>\n<p>Meanwhile, the Department of Tourism has assigned the Sagarmatha Pollution Control Committee (SPCC) to manage the rope fixing from the base camp to Camp II. According to Tshering Sherpa, CEO of SPCC, an eight-member team of icefall doctors has already reached base camp to begin work on the notorious icefall section.</p>\n<p>Over 600 climbers, including 450 targeting Everest, are expected to attempt ascents on Everest, Lhotse, and Nuptse this spring, according to the Department of Tourism.</p>', 'The Expedition Operators Association of Nepal (EOAN) has officially handed over the responsibility of summit route fixing on Everest and Lhotse to 8K Expeditions Pvt. Ltd., one of Nepal’s leading expedition companies.', '2', NULL, 37, '/storage/photos/1/images/68611635c310c.jpg', 'File Phot: SPCC', '/storage/photos/1/images/67d8f08a4a832.jpg', 'File Phot: SPCC', '0', NULL, '0', NULL, 'The Expedition Operators Association of Nepal (EOAN) has officially handed over the responsibility of summit route fixing on Everest and Lhotse to 8K Expeditions Pvt. Ltd., one of Nepal’s leading expedition companies.', '8K Expeditions assigned to fix Everest and Lhotse summit routes', NULL, NULL, '1', '1', 83, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-03-18T00:00', NULL, NULL, '2024-11-15 06:48:20', '2025-08-03 05:24:46'),
(51, '', 6, NULL, '174227114066095204', 'Four Sherpa daughters breaking barriers to reach high!', 'four-sherpa-daughters-breaking-barriers-to-reach-high', NULL, NULL, '<p><strong>KATHMANDU: </strong>Four sisters from Rolwaling Valley successfully summited Carstensz Pyramid (4,884m), the highest peak in Oceania, this morning in their bid to climb all seven summits. They are the daughters of Rinzin Doma Sherpa and the late Dorjee Sherpa, experienced climber and guide.</p>\n<p>With this achievement, Chhiri Aangjum Sherpa, Jangmu Sherpa, Tshering Namgya Sherpa, and Dawa Futi Sherpa have now conquered five of the Seven Summits-the highest peaks on each continent-bringing them closer to their goal, according to Mingma G, Managing Director of Imagine Nepal Treks. Now, only Mt. Denali in North America and Mt. Vinson in Antarctica remain in their journey to completing this remarkable feat, Mingma added.</p>\n<p>The sisters had previously summited Mt. Aconcagua on February 18, 2025.Meanwhile, Nima Jangmu Sherpa, Tshering Namgya Sherpa, and Dawa Futi Sherpa climbed Mt. Kilimanjaro on December 31, 2022, Mt. Elbrus on November 12, 2022, and Mt. Everest on May 12, 2021. The trio also hold the record for being the most sisters to summit Everest together.\"</p>\n<p>Chhiri Aangjum, the eldest sister, joined her younger sisters from Aconcagua and has now successfully climbed Carstensz Pyramid. She will climb Kilimanjaro and Elbrus in March-April and Everest in April-May to complete her Seven Summits journey alongside her sisters,\" Mingma said.Their father, Dorjee Sherpa, was a strongest guide in his youth. However, in 1983, while guiding an Everest winter expedition, he suffered severe frostbite and lost eight fingers. Despite this, he never gave up climbing and continued guiding smaller teams, Mingma said.</p>\n<p>\"Dorjee always dreamed of reaching the summit of Everest, but he never got the chance,\" Mingma shared. \"His daughters are now climbing the highest mountains on all seven continents to pay tribute to their father and to inspire women to dream big.\"The four sisters plan to complete their quest by climbing Mt. Denali in June and Vinson Massif in December, marking a historic first: four daughters from the same family conquering Everest and all Seven Summits.</p>', 'Chhiri Aangjum Sherpa, Jangmu Sherpa, Tshering Namgya Sherpa, and Dawa Futi Sherpa aim to complete the seven summits.', '2', NULL, 38, '/storage/photos/1/images/686116a8800a9.jpg', NULL, '/storage/photos/1/images/67d8f2e3e666c.jpg', NULL, '0', NULL, '0', NULL, 'Four sisters from Rolwaling Valley successfully summited Carstensz Pyramid (4,884m), the highest peak in Oceania, this morning in their bid to climb all seven summits.', 'Four Sherpa daughters breaking barriers to reach high!', NULL, NULL, '1', '1', 18, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-03-18T00:00', NULL, NULL, '2025-03-18 04:12:20', '2025-08-03 05:24:46'),
(53, '', 6, NULL, '175093960085456885', 'Ian Wall: The unsung hero of mountain tourism in Nepal', 'ian-wall-the-unsung-hero-of-mountain-tourism-in-nepal', 'The adventure never stops: A mountain tourism expert who built his career around the mountains', NULL, '<p>Mountain tourism evolved in Nepal over half a century ago, during that time various people recognized the importance of tourism to the economy of a developing nation. Many of those people are now synonymous with the development of the industry in Nepal.</p>\n<p>However, there is a person often seen in the streets of Thamel and at various significant tourism events who very few know. To some he is known as a teacher, a trekking guide trainer, the International CEO of KEEP others as simply an adventure enthusiast. </p>\n<p>He first started his mountain journey when he was 10 years old and in his home country where the question posed by his father, “Where would you rather go to the mountains or the sea?” for a family holiday. For some unknown reason he chose the mountains, this choice eventually led to his development in outdoor activities. This passion for the outdoors and specifically the mountains was to drive his enthusiasm which ultimately consumed all his spare time and money.  </p>\n<p>He joined the scouts where he had the opportunity to share his passion with young like-minded people and to start rock climbing on the local sandstone outcrops.  Once he knew how to use the rope, he would go out on his cycle with his school friends towards the crags to peruse this hobby and, like other addictions, he needed money so he took Saturday jobs so as to be able to purchase other bits of rock climbing essentials which back in those days were a pair of mountain boots, a nylon rope, a rucksack, other equipment was either borrowed from the scouts or purchased and communally shared between the group of friends.</p>\n<p>Once a year his scout group would arrange a weekend visit to North Wales and by the age of 18 he had already gained enough knowledge to branch out on his own to meet friends in North Wales and explore the more serious climbing the Welsh mountains had to offer. In 1964 he was given the opportunity to turn his hobby into the initial stages of a future career, he got a chance to attend a mountaineering course at Plas-y-Brenin, the following year he was asked attend another course, but this time as a volunteer instructor to support the experienced mountaineers instructors, all of whom were well known mountaineers at the time.</p>\n<p>If at this point you do not recognise the character I am talking about Ian Wall. </p>\n<p>By the end of 1960’s Ian was travelling back and forth to the European Alps to further develop his alpine skills on the snow covered peaks and mountains. As he developed his skills his good connections with his instructor friends had major input in his development as a mountaineering instructor. In 1967 he was offered a job at the British National Mountaineering Centre, Plas-y-Brenin as a result of a phone call from the director, John Jackson, ‘Jacko’ as he was known was one of the initial 1953 Everest reserve members and also part of the 1955 successful first ascent and first British ascent of Kanchenjunga.</p>\n<p>Since those early days Ian has traveled to many different countries in pursuit of his adventurous journey through life in the developing mountain tourism and adventure industry.</p>\n<p>After qualifying as a teacher at what is now known as Leicester University Ian went on to work as an instructor / teacher in local education authority outdoor centers where he was not only teaching mountaineering skills but also kayaking and sailing activities.</p>\n<p>From small beginnings in England, Ian ventured to the Alps, Scandinavia, and countries in Africa, now he focuses on the South Asian continent, especially Nepal.</p>\n<p>Due to various financial restrictions during the years of austerity in the 1970 Ian branched out into the commercial trekking world, initially working for Mountain Travel leading groups of Americans on adventure holidays in the Alps and specifically Chamonix, where he developed and honed his skills and knowledge.  </p>\n<p>By the end of the 60’s he finished his school in the City of Leicester University, Away from the mountains Ian was also an active canoeist, completing in the British down river championship where he was able to secure several significant positions, His adventurous spirit led him more into the ‘journey’ rather than the ‘in the moment’ spiritual reward, hence he began to undertake extensive multi day sea kayak expeditions, a crossing to Ireland from England, a night crossing to the Isle of Man, a circumnavigation of the Outer Hebrides, mainly focusing on the remote islands of Scotland. The western coast, having difficult tidal currents and an inhospitable landfall, required a similar level of motivation and commitment towards dealing with all the high risk situations as the mountains provided.  </p>\n<p>During the late 1970-80’s Ian took on the role of training officer for the Langsdale and Ambleside Mountain Rescue Team and in 1980 he became a part of a group that established the Kendal Mountain Film Festival, ‘The original group of six who set up the event were Alan Evans, Jess Stock, Ian Wall, John Porter, Jim Curran and Brian Hall. Little did they know what they had started or how influential the event would become (History of the Kendal Festival retrieved 2024 from https://www.kendalmountainfestival.com/behind-the-festival/history/).</p>\n<p>In the later years he managed three adult education centers addressing rural development and job creation issues in a remote corner of northwest England.</p>\n<p>In the early 2000 he was invited to become a trustee on the Board of charity working in Nepal. The charity, founded by two of the most esteemed British mountaineers, Doug Scott and Sir Chris Bonington, Ian had first met Chris in the late 60’s and who was also on the Kendal Mountain Festal team as Patron in 1980.</p>\n<p>Ian Was regularly travelled to Nepal to focus on supporting the Kathmandu office this also provided him the opportunity to explore the Himalaya. In 2004 he became involved with the Kathmandu International Mountain Film Festival (Kimff) and supported their acceptance into the Mountain Alliance of Mountain Films. In 2008 he became involved with the Kathmandu Environmental Education Project and ultimately their Honorary International CEO.</p>\n<p>From the early 2000 to this day Ian has contributed to many events in Nepal and has published many articles in the mountaineering sector. He is a Nepal contributor to the UK Alpine Journal, instructor to Nepali Guides and mountaineers, a CEO to an INGO and many other activities and roles. Through-out his journey he had a straight forward goal which was to enjoy the mountains and the hills and to survive.</p>\n<p>In short, Ian Wall has been involved in tourism since 1965 and is still continuing this journey in adventure tourism as a co-founder of Off the Wall trekking carving out a career from a hobby.</p>\n<p>Ian has contributed significantly in the Nepal tourism sector while at the same time keeping a low profile and between his various work commitments in other regions of south Asia. Over the last 54 years Ian has regenerated his passion for mountain bike tours with several multiday trips in both the UK and Nepal. As an adventure lover he does not seem to stop looking for new challenges.</p>', 'Mountain tourism evolved in Nepal over half a century ago, during that time various people recognized the importance of tourism to the economy of a developing nation.', '6', NULL, 40, '', NULL, '/storage/photos/1/images/685d37d0170a3.jpeg', 'Ian Wall. Photo Courtesy: Ian Wall/Linkedin', '0', NULL, '0', NULL, 'Discover Ian Wall’s inspiring five-decade journey in mountain tourism—from British crags to Nepal’s Himalayas. A mentor, trainer, and adventure lover shaping Nepal’s trekking legacy.', 'Ian Wall: The Unsung Hero of Mountain Tourism in Nepal', NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-26T00:00', NULL, NULL, '2025-06-26 12:06:40', '2025-08-03 05:24:46'),
(54, '', 6, NULL, '175094114976192842', 'Plastic recovery facility inaugurated in Bhaktapur on Global Recycling Day', 'plastic-recovery-facility-inaugurated-in-bhaktapur-on-global-recycling-day', NULL, NULL, '<p><strong>BHAKTAPUR: </strong>Marking Global Recycling Day 2025, Doko Recyclers officially inaugurated its Plastic Recovery Facility (PRF) in Sallahghari, Bhaktapur, under the PLEASE project—Plastic Free Rivers and Seas for South Asia.</p>\n<p>Established in collaboration with the South Asia Co-operative Environment Programme (SACEP), the World Bank, and UNOPS, the initiative aims to transform Nepal’s approach to plastic waste by offering sustainable solutions for recycling low-value plastics, materials often left unprocessed and harmful to the environment.</p>\n<p>“By turning this plastic into valuable products, we are contributing to a cleaner and greener future,” Doko Recyclers stated in a press release.</p>\n<p>With a capacity to process 2,400 tons of mixed waste, the new facility represents a significant step toward a circular economy, one that recognizes the value of plastic waste, empowers informal waste collectors and women sorters, and strengthens Nepal’s recycling infrastructure.</p>\n<p>The facility was inaugurated by Anjali Devaraja, Project Director of the PLEASE project, in the presence of more than 60 participants including clients, partners, and representatives from Bhaktapur Municipality, Changunarayan Municipality, Suryabinayak Municipality, Kathmandu Metropolitan City, and various embassies. Their presence, according to the organizers, reflects strong support for sustainable waste management practices in Nepal.</p>\n<p>During the event, Doko Recyclers’ CEO, Pankaj Panjiyar, participated in a panel discussion on sustaining the momentum in combating plastic pollution. He highlighted the importance of regional cooperation, continued infrastructure investment, and accountability among all stakeholders to mitigate the environmental impact of plastic waste.</p>\n<p>The event also featured a showcase stall highlighting the achievements of the PLEASE project through the PRF facility. A spotlight session brought together 27 participants from across South Asia who presented their respective projects. Among them, Doko Recyclers’ Raghavendra Mahto shared progress made in collaboration with Kathmandu Metropolitan City and outlined the project\'s journey in advancing infrastructure for plastic waste management.</p>', 'Marking Global Recycling Day 2025, Doko Recyclers officially inaugurated its Plastic Recovery Facility (PRF) in Sallahghari, Bhaktapur, under the PLEASE project—Plastic Free Rivers and Seas for South Asia.', '5', NULL, 41, '', NULL, '/storage/photos/1/images/685d3fbf8c10c.JPG', NULL, '0', NULL, '0', NULL, 'Marking Global Recycling Day 2025, Doko Recyclers officially inaugurated its Plastic Recovery Facility (PRF) in Sallahghari, Bhaktapur, under the PLEASE project—Plastic Free Rivers and Seas for South Asia.', 'Plastic recovery facility inaugurated in Bhaktapur on Global Recycling Day', NULL, NULL, '1', '1', 7, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-03-18T00:00', NULL, NULL, '2025-06-26 12:32:29', '2025-08-03 05:24:46'),
(55, '', 6, NULL, '175094196637412951', 'Himalaya Airlines continues its CSR bonding with Prayas Nepal children', 'himalaya-airlines-continues-its-csr-bonding-with-prayas-nepal-children', NULL, NULL, '<p><strong>KATHMANDU,  APRIL 17</strong></p>\n<p>Marking a decade of operations in the skies, Himalaya Airlines, continues to deepen its commitment to community through its long-standing Corporate Social Responsibility (CSR) initiative, “Step Towards Education”. As a part of its CSR initiative, the airline has once again extended its support for the upcoming academic year for the children of Prayas Nepal with the yearlong educational supplies. </p>\n<p>Himalaya Airlines handed over the educational supplies including coursebooks for various grade levels, notebooks, registers, school shoes/tennis shoes, and other essentials on April 17, 2025. Recognizing the importance of overall well-being, this year Himalaya also added the bedsheets and bath towels for the children’s comfort and hygiene.</p>\n<p>During the handover program in presence of Vijay Shrestha, Vice President Administration of Himalaya Airlines, Ujjwala Dali, Head of Brand Department, shared “For the past eight years, I have had the privilege of visiting Prayas Nepal with this “Step Towards Education” initiative. Each year, I’ve watched these children grow into confident, capable young individuals with bright futures ahead. Many have already integrated into society and are independently forging their own paths. Witnessing this transformation is truly heartwarming—it reaffirms the purpose and value of every step we’ve taken together.” </p>\n<p>Mani Joshi, President of Prayas Nepal, expressed heartfelt appreciation for the continued support, “We are deeply grateful to Himalaya Airlines for being a consistent pillar of strength for Prayas Nepal. Their contributions go far beyond material support—they bring encouragement, hope, and continuity to the lives of these children. Congratulations to Himalaya Airlines on completing 10 years of service, and we wish them continued success in the years to come.” </p>\n<p>Over the last 22 years, Prayas Nepal has positively impacted countless lives through its empowering programs. Today, it is home to 18 vibrant and determined children who are being nurtured into confident, responsible individuals, empowered to uphold and contribute to the mission of the organization in their own meaningful ways. <br> <br>As Himalaya Airlines celebrates a decade of service, its continued dedication to giving back to the community stands as a testament to the company’s values and vision for a more inclusive and supportive society. </p>', 'Marking a decade of operations in the skies, Himalaya Airlines, continues to deepen its commitment to community through its long-standing Corporate Social Responsibility (CSR) initiative, “Step Towards Education”. As a part of its CSR initiative, the airline has once again extended its support for the upcoming academic year for the children of Prayas Nepal with the yearlong educational supplies.', '4', NULL, 42, '', NULL, '/storage/photos/1/images/685d420a9fe8f.png', 'Photo Courtesy: Himalaya Airlines', '0', NULL, '0', 'Himalaya Airlines, “Step Towards Education”, Corporate Social Responsibility ,  Prayas Nepal', 'Marking a decade of operations in the skies, Himalaya Airlines, continues to deepen its commitment to community through its long-standing Corporate Social Responsibility (CSR) initiative, “Step Towards Education”.', 'Himalaya Airlines continues its CSR bonding with Prayas Nepal children', NULL, NULL, '1', '1', 5, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-04-17', NULL, NULL, '2025-06-26 12:46:06', '2025-08-03 05:24:46'),
(56, '', 6, NULL, '175094261067593572', 'NICE 2025: Landmark Tri-Nation Tourism Expo concludes in Pokhara', 'nice-2025-landmark-tri-nation-tourism-expo-concludes-in-pokhara', NULL, NULL, '<p><strong>POKHARA: </strong>The first-ever Nepal-India-China Expo (NICE 2025), a tri-nation tourism initiative, concluded successfully in Pokhara on February 26, marking a significant milestone in regional tourism cooperation. Held from February 24 to 26, the event drew over 600 delegates from 14 countries, including more than 100 international participants and key stakeholders from Nepal’s tourism sector.</p>\n<p>Organized by the PATA Nepal Chapter in collaboration with the Nepal Tourism Board, Pokhara Tourism Council, and other public-private partners, NICE 2025 aimed to enhance regional tourism collaboration and showcase Nepal as a bridge between two of Asia’s largest markets—India and China.</p>\n<p>Minister for Culture, Tourism, and Civil Aviation, Badri Prasad Pandey, inaugurated the three-day expo at the Pokhara Event Center. In his keynote speech, Minister Pandey highlighted Nepal’s unique position as a cultural and economic link between its two neighbors, and reaffirmed the government’s commitment to improving infrastructure, airport operations, air safety, visa policies, and tourism services.</p>\n<p>Gandaki Province’s Minister for Industry and Tourism, Mitra Lal Basyal, praised the event’s role in promoting Pokhara’s tourism potential, while PATA Nepal Chapter Chairman Khem Lakai described the expo as a milestone initiative marking the association’s 50th anniversary.</p>\n<p>Other dignitaries included Deepak Raj Joshi, CEO of Nepal Tourism Board; Noor Ahmad Hamid, CEO of PATA; and Motilal Timilsina, spokesperson for Pokhara Metropolitan City, who all welcomed delegates and expressed strong support for the initiative.</p>\n<p>Visa Inc.’s Vice President for South Asia, Anand Jha, emphasized Visa’s role in promoting global tourism through tools such as Visa Destination Insights and Visa Tourism Insights.</p>\n<p>The event featured captivating cultural performances from Nepal, India, and China, and included a welcome dinner hosted by Pokhara Metropolitan City and Gandaki Province. A pre-expo FAM trip on February 23 offered international delegates curated experiences showcasing Pokhara’s natural and adventure attractions.</p>\n<p>On February 24, the NICE 2025 Conference—powered by Visa—was held under the theme \"NICE for MICE and More\", exploring key themes such as tourism innovation, outbound travel from China, MICE tourism, aviation, wellness tourism, and the potential for hosting Indian weddings in Nepal.</p>\n<p>The B2B Expo on February 25 and 26 facilitated over 2,100 business meetings between 80 buyer organizations from India and China and 75 tourism service providers from Nepal. A gala dinner at Hotel Barahi on February 25 and a closing ceremony hosted by the Nepal Tourism Board on February 26 celebrated the event’s success.</p>\n<p>NICE 2025 was supported by a wide range of partners including government bodies, airlines, banks, hotels, and tourism associations from across Nepal, India, and China. Official hospitality partners from Pokhara and Kathmandu contributed significantly to the event’s success.</p>\n<p>The expo’s success highlights Nepal’s growing role in regional tourism and its commitment to fostering sustainable and collaborative tourism growth across South Asia.</p>', 'The first-ever Nepal-India-China Expo (NICE 2025), a tri-nation tourism initiative, concluded successfully in Pokhara on February 26, marking a significant milestone in regional tourism cooperation.', '3', NULL, 43, '/storage/photos/1/images/685d439243c7a.png', NULL, '/storage/photos/1/images/685d439243681.png', NULL, '0', NULL, '0', NULL, 'The first-ever Nepal-India-China Expo (NICE 2025), a tri-nation tourism initiative, concluded successfully in Pokhara on February 26, marking a significant milestone in regional tourism cooperation.', 'NICE 2025: Landmark Tri-Nation Tourism Expo concludes in Pokhara', NULL, NULL, '1', '1', 10, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-02-28T00:00', NULL, NULL, '2025-06-26 12:56:50', '2025-08-03 05:24:46'),
(57, '', 6, NULL, '175100271612520161', 'Nepal-Bangladesh Tourism Meet promotes cross-border travel', 'nepal-bangladesh-tourism-meet-promotes-cross-border-travel', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Embassy of Nepal in Bangladesh and the Nepal Tourism Board (NTB) jointly organized the Nepal-Bangladesh Tourism Meet in Dhaka under the theme “Neighbourly Nepal: Land of Lifetime Experiences”, on June 22.</p>\n<p>The event aimed to boost tourism ties and foster people-to-people connections between the two countries.</p>\n<p>Nepali Ambassador Ghanshyam Bhandari highlighted Nepal’s growing appeal among Bangladeshi travellers, citing its natural beauty, cultural richness, and adventure offerings. He encouraged deeper B2B engagement to strengthen bilateral relations through tourism.</p>\n<p>NTB Officiating Director Rohini Prasad Khanal showcased Nepal’s diverse travel experiences—from trekking and paragliding to wellness and emerging sectors like medical tourism. “We invite Bangladeshis not just to visit, but to connect with Nepal and return with lasting memories,” he said.</p>\n<p>Bangladesh’s Joint Secretary of Civil Aviation and Tourism, AKM Moniruzzaman, emphasized the potential for joint tourism packages to promote both countries as complementary destinations.</p>\n<p>Deputy Chief of Mission Lalita Silwal reaffirmed Nepal’s commitment to enhancing tourism cooperation with Bangladesh.</p>\n<p>The event also featured Bangladeshi mountaineer Ikramul Hassan Shakil, who shared his journey from sea level to the summit of Mt. Everest on May 19, 2025. Other speakers included ATAB President Abdus Salam Aref and Asian Tourism Fair Chairman Mohiuddin Helal.</p>\n<p>Cultural performances and a raffle draw added vibrancy to the evening, with prizes including Dhaka–Kathmandu round-trip tickets and Nepal holiday packages.</p>\n<p>Prior to the ceremony, B2B networking sessions were held between tour operators from both countries. The Nepali delegation included NTB officials and representatives from 13 travel companies. Over 150 participants attended the event, including tourism professionals, hoteliers, airline reps, and government officials.</p>\n<p> </p>', 'The Embassy of Nepal in Bangladesh and the Nepal Tourism Board (NTB) jointly organized the Nepal-Bangladesh Tourism Meet in Dhaka under the theme “Neighbourly Nepal: Land of Lifetime Experiences”, on June 22.', '3', NULL, 44, '', NULL, '/storage/photos/1/images/685e2e5c8ca24.jpeg', 'Photo Courtesy: Nepal Tourism Board', '0', NULL, '0', NULL, 'The Embassy of Nepal in Bangladesh and the Nepal Tourism Board (NTB) jointly organized the Nepal-Bangladesh Tourism Meet in Dhaka under the theme “Neighbourly Nepal: Land of Lifetime Experiences”, on June 22.', 'Nepal-Bangladesh Tourism Meet promotes cross-border travel', NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-22T00:00', NULL, NULL, '2025-06-27 05:38:36', '2025-08-03 05:24:46'),
(58, '', 6, NULL, '175100300817790605', 'Nepal showcases tourism appeal at ITE Hong Kong 2025', 'nepal-showcases-tourism-appeal-at-ite-hong-kong-2025', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Nepal Tourism Board (NTB) wrapped up a successful participation at the International Travel Expo (ITE) Hong Kong 2025, held from June 12 to 15 at the Hong Kong Convention and Exhibition Centre. The event provided a key platform to promote Nepal’s tourism offerings and build regional trade connections.</p>\n<p>Nepal’s Pavilion at Booth V101 drew consistent footfall, attracting interest in Himalayan trekking, cultural and spiritual circuits, and short-haul getaway options. Visitors and trade professionals inquired about trek routes, travel packages, seasonal preferences, and flight connectivity, highlighting strong demand from the Hong Kong and broader Asian markets.</p>\n<p>NTB Senior Manager Udaya Bhattarai delivered a destination presentation spotlighting Nepal’s natural beauty, cultural heritage, and adventure experiences. He invited international tourism partners to collaborate and create unique travel offerings in Nepal.</p>\n<p>The Pavilion featured a rich display of Nepal’s heritage, landscapes, and adventure activities. Private sector participation further enhanced the showcase, underlining Nepal’s diversity as a travel destination.</p>\n<p>Dr. Bindeshwar Prasad Lekhak, Honorary Consul General of Nepal to Hong Kong, visited the Pavilion and praised the coordinated efforts of NTB and private exhibitors in strengthening Nepal’s image in Asian tourism markets.</p>\n<p>Participating companies included Himalayan Club Tours &amp; Travel, Pearl Holidays, Alpine Club of Himalaya, Connect Miles, North Nepal Travel &amp; Trek, Satori Adventures, Jugal Holidays, and Canton International Travel Service Nepal.</p>\n<p>NTB said the successful participation reaffirmed Nepal’s growing appeal in the Asian outbound market and expressed optimism about converting trade leads into increased tourist arrivals.</p>\n<p> </p>', 'The Nepal Tourism Board (NTB) wrapped up a successful participation at the International Travel Expo (ITE) Hong Kong 2025, held from June 12 to 15 at the Hong Kong Convention and Exhibition Centre.', '3,10', NULL, 45, '', NULL, '/storage/photos/1/images/685e2f80afb72.jpeg', 'Photo Courtesy: Nepal Tourism Board', '0', NULL, '0', NULL, 'The Nepal Tourism Board (NTB) wrapped up a successful participation at the International Travel Expo (ITE) Hong Kong 2025, held from June 12 to 15 at the Hong Kong Convention and Exhibition Centre.', 'Nepal showcases tourism appeal at ITE Hong Kong 2025', NULL, NULL, '1', '1', 13, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-25T00:00', NULL, NULL, '2025-06-27 05:43:28', '2025-08-03 05:24:46'),
(59, '', 6, NULL, '175100338068120379', 'ICIMOD and UN Climate Change Sign Pact to Boost Mountain Climate Action', 'icimod-and-un-climate-change-sign-pact-to-boost-mountain-climate-action', NULL, NULL, '<p><strong>KATHMANDU: </strong>The International Centre for Integrated Mountain Development (ICIMOD) and the United Nations Framework Convention on Climate Change (UNFCCC) have signed a three-year agreement to strengthen climate action across the Hindu Kush Himalayan (HKH) region.</p>\n<p>The MoU was signed by Simon Stiell, Executive Secretary of UN Climate Change, and Pema Gyamtsho, Director General of ICIMOD, on the sidelines of the 62nd session of the UNFCCC Subsidiary Bodies (SB62) meetings in Bonn, Germany. The partnership aims to support countries in the region in implementing the Paris Agreement and enhancing transparency in climate commitments.</p>\n<p>The HKH region—home to fragile mountain ecosystems and millions of people—is witnessing alarming climate impacts such as glacial melt, water shortages, food insecurity, and disasters like glacial lake outburst floods (GLOFs). ICIMOD’s collaboration with UN Climate Change comes amid growing calls to highlight mountain-specific climate challenges on the global stage.</p>\n<p>Key areas of focus include building regional capacity, supporting the Enhanced Transparency Framework (ETF), and providing scientific evidence to guide policy and climate-smart investments. ETF enables countries to track and report progress on emissions reductions and adaptation goals, while identifying areas needing international support.</p>\n<p>“This collaboration gives our region a stronger voice and practical tools to meet climate challenges at an unprecedented pace,” said ICIMOD Director General Gyamtsho. UN Climate Chief Stiell added, “Transparency is central to climate progress—it unlocks economic, health, and energy benefits for all.”</p>\n<p>ICIMOD, which serves eight regional member countries, Afghanistan, Bangladesh, Bhutan, China, India, Myanmar, Nepal, and Pakistan, has long contributed to global climate forums as an observer, providing technical support, evidence-based research, and regional coordination.</p>\n<p>The agreement builds on past momentum, including high-level dialogues held by Nepal and Bhutan, and ICIMOD’s efforts to spotlight mountain issues in climate negotiations.</p>', 'The International Centre for Integrated Mountain Development (ICIMOD) and the United Nations Framework Convention on Climate Change (UNFCCC) have signed a three-year agreement to strengthen climate action across the Hindu Kush Himalayan (HKH) region.', '5', NULL, 46, '/storage/photos/1/images/685e47f538d56.jpg', 'Photo Courtesy: ICIMOD', '/storage/photos/1/images/685e30f470f19.jpg', 'Photo Courtesy: ICIMOD', '0', NULL, '0', NULL, 'The International Centre for Integrated Mountain Development (ICIMOD) and the United Nations Framework Convention on Climate Change (UNFCCC) have signed a three-year agreement to strengthen climate action across the Hindu Kush Himalayan (HKH) region.', 'ICIMOD and UN Climate Change Sign Pact to Boost Mountain Climate Action', NULL, NULL, '1', '1', 4, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-24T00:00', NULL, NULL, '2025-06-27 05:49:40', '2025-08-03 05:24:46'),
(60, '', 6, NULL, '175100382446516870', 'World Summiteers\' Summit concludes with tribute to global and Nepali climbers', 'world-summiteers-summit-concludes-with-tribute-to-global-and-nepali-climbers', NULL, NULL, '<p><strong>KATHMANDU: </strong>The World Summiteers\' Summit, a major gathering of climbers, high-altitude rescuers, researchers, and mountain tourism professionals, concluded today in Kathmandu on a high note. The event, held alongside the 72nd International Sagarmatha Day, was jointly organized by the Ministry of Culture, Tourism and Civil Aviation, Department of Tourism, Nepal Mountaineering Association (NMA), and the Nepal Tourism Board (NTB).</p>\n<p>Prime Minister KP Sharma Oli inaugurated the summit, which featured panel discussions, inspiring stories, and honors for mountaineers who have significantly contributed to Nepal’s mountain tourism.</p>\n<p>In the opening session, international climbers and rescuers including Mrika Nikci, Erich Kech, Marco Astori, Captain Maurizio Folini, Benjamin Mason Jones, Luo Shen, and Nepali mountaineer Mingma G Sherpa participated in a discussion titled “Climbing for a Cause: Mountaineering as a Platform for Advocacy and Change”, moderated by Mr. Dawa Steven Sherpa.</p>\n<p>A second session spotlighted remarkable Nepali climbers, including:</p>\n<ul>\n<li>Sanu Sherpa, the only person to summit all 14 eight-thousanders twice</li>\n<li>Nima Rinji Sherpa, the youngest to complete all 14 peaks</li>\n<li>Phunjo Lama, the fastest female Everest climber</li>\n<li>Mingma David Sherpa, the youngest to complete all 14 eight-thousanders by 2024</li>\n<li>Kunjang Chopel Sherpa, the first female police officer to summit Everest</li>\n<li>Along with Purnima Shrestha and Dawa Tenzi Sherpa</li>\n</ul>\n<p>The summit also recognized outstanding achievements in mountaineering:</p>\n<ul>\n<li>Mingma G Sherpa received the Sagarmatha Rastriya Puraskar for being the first to summit all 14 peaks without supplementary oxygen.</li>\n<li>The Tenzing-Hillary Puraskar was awarded to author duo Ankit Babu Adhikari and Pradeep Basyal for their book Sherpa, to Captain Maurizio Folini and Lhakpa Nurbu Sherpa for their search and rescue work, and to Nima Rinji Sherpa for his mountaineering milestone.</li>\n<li>Lakpa Sherpa, who holds the record for the most Everest summits by a woman (10 times), was honored with the Pemba Doma Female Climber Puraskar.</li>\n<li>Climbers Ang Dawa Sherpa, Chhepal Sherpa, Lhakpa Dorjee Sherpa, Tashi Gyalzen Sherpa, and Dawa Tenzi Sherpa were recognized by the Koshi Province Government for their contributions to mountain tourism.</li>\n</ul>\n<p>The NMA also honored its Chief Advisor Ang Tshering Sherpa, Advisor Dr. Ganesh Gurung, and Secretariat Member  Rajendra Bahadur Lama for their pivotal roles in promoting Nepal\'s mountaineering legacy and organizing the summit.</p>\n<p>NMA President Nima Nuru Sherpa thanked all participants and expressed hope that the World Summiteers’ Summit would become an annual event celebrating the spirit and significance of mountaineering.</p>', 'The World Summiteers\' Summit, a major gathering of climbers, high-altitude rescuers, researchers, and mountain tourism professionals, concluded today in Kathmandu on a high note.', '2', NULL, 47, '/storage/photos/1/images/685e47b57a504.jpg', 'Photo Courtesy:  Nepal Mountaineering Association', '/storage/photos/1/images/685e32b00424a.jpg', 'Photo Courtesy:  Nepal Mountaineering Association', '0', NULL, '0', NULL, 'The World Summiteers\' Summit, a major gathering of climbers, high-altitude rescuers, researchers, and mountain tourism professionals, concluded today in Kathmandu on a high note.', 'World Summiteers\' Summit concludes with tribute to global and Nepali climbers', NULL, NULL, '1', '1', 121, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-29T00:00', NULL, NULL, '2025-06-27 05:57:04', '2025-08-03 05:24:46'),
(61, '', 6, NULL, '17510089849704534', 'Madhesh Tourism concludes in Birgunj', 'madhesh-tourism-concludes-in-birgunj', NULL, NULL, '<p><strong>JANAKPURDHAM: </strong>A three-day Madhesh Tourism Meet concluded successfully in the major Madhesh cities of Janakpurdham and Birgunj, marking a key initiative to boost cross-border tourism between Nepal and India.</p>\n<p>Jointly organized by the Nepal Tourism Board, Janakpur Sub-Metropolitan City, Birgunj Metropolitan City, and NATTA Madhesh, with support from SOTTO, HAN Janakpur and Birgunj, and FNCCI Madhesh, the event aimed to promote tourism cooperation and foster mutual understanding between Indo-Nepal border cities.</p>\n<p>The meet brought together tour operators and media representatives from across Nepal and India’s neighboring states, including Bihar (Sitamarhi, Darbhanga, Muzaffarpur, Patna), Uttar Pradesh (Varanasi, Ayodhya), and West Bengal (Kolkata, Siliguri).</p>\n<p>Key highlights included B2B sessions and familiarization (FAM) trips to tourism sites such as Janakpurdham, Dhanushadham, Barah Kshetra, and cultural landmarks around Birgunj. Participants were introduced to new tourism products and upgraded facilities in the region, equipping them to better promote and package the destinations for their clients.</p>\n<p>Organizers expressed optimism that such cross-border engagements will help strengthen regional tourism networks and encourage sustainable growth in Nepal’s southern tourism corridors.</p>', 'A three-day Madhesh Tourism Meet concluded successfully in the major Madhesh cities of Janakpurdham and Birgunj, marking a key initiative to boost cross-border tourism between Nepal and India.', '3', NULL, 48, '/storage/photos/1/images/685e478973d5f.jpeg', 'Photo Courtesy: Nepal Tourism Board', '/storage/photos/1/images/685e46d8b93ac.jpeg', 'Photo Courtesy: Nepal Tourism Board', '0', NULL, '0', NULL, 'A three-day Madhesh Tourism Meet concluded successfully in the major Madhesh cities of Janakpurdham and Birgunj, marking a key initiative to boost cross-border tourism between Nepal and India.', 'Madhesh Tourism concludes in Birgunj', NULL, NULL, '1', '1', 88, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-16T00:00', NULL, NULL, '2025-06-27 07:23:04', '2025-08-03 05:24:46'),
(62, '', 6, NULL, '175100958188876607', 'Monsoon conditions prevail across Nepal, rain and snowfall likely', 'monsoon-conditions-prevail-across-nepal-rain-and-snowfall-likely', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal remains under the influence of monsoon winds, according to the Meteorological Forecasting Division (MFD).</p>\n<p>Today, the weather will be partly to generally cloudy nationwide. Light to moderate rain accompanied by thunder and lightning is likely in many parts of Gandaki, Lumbini, Karnali, and Sudur Pashchim provinces, as well as in the hilly regions. A few areas in the remaining provinces may also see rainfall. Heavy rain is possible at one or two places in Koshi, Bagmati, Gandaki, Lumbini, and Sudur Pashchim provinces. Light to moderate snowfall is expected in some high hilly and mountainous areas.</p>\n<p>Tonight, similar conditions are expected, with continued cloud cover across the country. Light to moderate rain with thunder and lightning is likely in parts of Koshi, Bagmati, Gandaki, Lumbini, and Sudur Pashchim provinces. One or two locations in Koshi, Gandaki, Lumbini, and Sudur Pashchim may experience heavy to very heavy rainfall. Snowfall is also likely at a few places in high-altitude regions.</p>\n<p>The MFD has advised travelers and local authorities to stay alert for possible weather-related disruptions, especially in mountainous and flood-prone areas.</p>\n<p> </p>', 'Nepal remains under the influence of monsoon winds, according to the Meteorological Forecasting Division (MFD).', '5', NULL, 49, '/storage/photos/1/images/685e492d51bf7.png', NULL, '/storage/photos/1/images/685e492d519c6.png', 'Courtesy: DHM', '0', NULL, '0', NULL, 'Nepal remains under the influence of monsoon winds, according to the Meteorological Forecasting Division (MFD).', 'Monsoon conditions prevail across Nepal, rain and snowfall likely', NULL, NULL, '1', '1', 5, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-27T00:00', NULL, NULL, '2025-06-27 07:33:01', '2025-08-03 05:24:46'),
(63, '', 6, NULL, '175101468945981971', 'Nepali and Indian journalists collaborate on climate, disaster reporting', 'nepali-and-indian-journalists-collaborate-on-climate-disaster-reporting', NULL, NULL, '<p><strong>KATHMANDU: </strong>A four-day regional workshop focused on strengthening cross-border climate and disaster risk reporting between Nepal and India concluded today in Kathmandu. </p>\n<p>The event brought together 20 journalists, 15 from Nepal and five from India, to enhance their reporting skills on shared environmental challenges in the Hindu Kush Himalayan (HKH) region.</p>\n<p>Organized by Youth Innovation Lab (YI-Lab) in collaboration with UNESCO Nepal, the workshop provided hands-on training in AI-assisted journalism, GIS tools, fact-checking, ethical storytelling, and data-driven reporting.</p>\n<p>Participants explored key issues such as glacial lake outburst floods (GLOFs), extreme weather, and unsustainable resource extraction. The program emphasized regional cooperation, with experts and journalists discussing climate diplomacy, risk communication, and media’s role in promoting resilience.</p>\n<p>Speakers included Dr. Basanta Raj Adhikari, Kanak Mani Dixit, ICIMOD’s Neera Shrestha Pradhan, and UNESCO Representative Jaco Du Toit, who stressed the media’s role in accountability and transboundary awareness.</p>\n<p>The workshop culminated with the formation of cross-border reporting teams who presented joint story pitches and pledged continued collaboration on climate and disaster risk coverage. Journalists also called for better institutional support, timely data sharing, and joint storytelling to inform policy and the public across both nations.</p>', 'A four-day regional workshop focused on strengthening cross-border climate and disaster risk reporting between Nepal and India concluded today in Kathmandu.', '9', NULL, 50, '/storage/photos/1/images/685e5d9030468.png', 'Photo Courtesy: Youth Innovation Lab', '/storage/photos/1/images/685e5d902fff9.png', 'Photo Courtesy: Youth Innovation Lab', '0', NULL, '0', NULL, 'A four-day regional workshop focused on strengthening cross-border climate and disaster risk reporting between Nepal and India concluded today in Kathmandu.', 'Nepali and Indian journalists collaborate on climate, disaster reporting', NULL, NULL, '1', '1', 104, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-27T00:00', NULL, NULL, '2025-06-27 08:58:09', '2025-08-03 05:24:46'),
(64, '', 6, NULL, '175101556253217028', 'UN Tourism launches “Safe Destinations Challenge” to boost crisis preparedness', 'un-tourism-launches-safe-destinations-challenge-to-boost-crisis-preparedness', NULL, NULL, '<p><strong>KATHMANDU: </strong>UN Tourism has launched the Safe Destinations Challenge, an open innovation call aimed at strengthening crisis preparedness, response, and recovery across tourism destinations, with a focus on Europe. The initiative falls under the Safety of Destinations (SAFE-D) programme, launched earlier this year in partnership with Czechia.</p>\n<p>With Europe accounting for 58% of global tourism, 747 million international arrivals in 2024, the challenge seeks solutions that enhance resilience to natural, climate, health, cyber, and security threats. The call is open to startups, SMEs, academic institutions, local authorities, and tourism organizations with innovative ideas or tools that protect destinations and communities.</p>\n<p>The challenge focuses on three key areas:</p>\n<ul>\n<li>Resilience to climate, health, and natural hazards</li>\n<li>Safety and cybersecurity in tourism destinations</li>\n<li>Effective crisis communication</li>\n</ul>\n<p>Over the past five decades, Europe has faced more than 1,700 climate-related disasters, causing over 160,000 deaths and economic losses exceeding half a trillion dollars, highlighting the urgent need for improved crisis governance in tourism.</p>\n<p>“Tourism is more than an industry—it’s a web of human connections,” said Natalia Bayona, Executive Director of UN Tourism. “Resilience is no longer optional—it’s essential.”</p>\n<p>Applications for the Safe Destinations Challenge are open until October 31, 2025.</p>', 'UN Tourism has launched the Safe Destinations Challenge, an open innovation call aimed at strengthening crisis preparedness, response, and recovery across tourism destinations, with a focus on Europe.', '3,10', NULL, 51, '/storage/photos/1/images/685e608a9dee6.jpg', NULL, '/storage/photos/1/images/685e608a9dd20.jpg', NULL, '0', NULL, '0', NULL, 'UN Tourism has launched the Safe Destinations Challenge, an open innovation call aimed at strengthening crisis preparedness, response, and recovery across tourism destinations, with a focus on Europe.', 'UN Tourism launches “Safe Destinations Challenge” to boost crisis preparedness', NULL, NULL, '1', '1', 7, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-24T00:00', NULL, NULL, '2025-06-27 09:12:42', '2025-08-03 05:24:46');
INSERT INTO `cl_news` (`id`, `author`, `content_writer`, `template`, `uri`, `news_title`, `slug`, `sub_title`, `supporting_title`, `news_content`, `news_excerpt`, `news_type`, `news_category`, `ordering`, `news_banner`, `banner_caption`, `news_thumbnail`, `thumbnail_caption`, `thumbnail_status`, `news_video`, `video_status`, `meta_keyword`, `meta_description`, `meta_title`, `rough`, `custom_link`, `status`, `published`, `visiter`, `is_specialnews`, `is_headline`, `is_breaking_news`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `lang`, `date`, `hour`, `minute`, `created_at`, `updated_at`) VALUES
(65, '', 6, NULL, '175101606365359812', 'Asia leads global tourism rebound in Q1 2025', 'asia-leads-global-tourism-rebound-in-q1-2025', NULL, NULL, '<p><strong>KATHMANDU: </strong>International tourism continued its upward trend in the first quarter of 2025, with global tourist arrivals rising by 5% compared to the same period last year, according to the latest UN Tourism World Tourism Barometer.</p>\n<p>The Asia-Pacific region emerged as a strong performer, recording 12% growth in arrivals and reaching 92% of pre-pandemic levels.</p>\n<p>Globally, over 300 million international tourists traveled in Q1 2025, about 14 million more than in Q1 2024, and 3% above the same period in 2019.</p>\n<p><strong>Asia-Pacific Surges, Northeast Asia Leads</strong></p>\n<p>In Asia, Northeast Asia posted the highest growth among all global subregions with a 23% increase, rebounding to 91% of 2019 levels. Destinations such as Japan, Nepal, Korea, and Mongolia reported strong visitor spending.</p>\n<ul>\n<li>Japan saw a 34% surge in tourism receipts.</li>\n<li>Nepal recorded 18% growth in earnings from international tourism.</li>\n<li>South Korea and Mongolia each posted 14% increases.</li>\n<li>UN Tourism Secretary-General Zurab Pololikashvili praised the sector’s resilience: “Tourism supports millions of jobs and businesses. Continued growth in arrivals and spending underlines the sector’s strength despite ongoing global challenges.”</li>\n</ul>\n<p><strong>Global Snapshot</strong></p>\n<ul>\n<li>Europe welcomed 125 million visitors (+2%), with strong off-season demand in the Mediterranean.</li>\n<li>Africa grew by 9%, outperforming 2019 levels by 16%.</li>\n<li>The Americas posted a modest 2% increase, while South America led with 13% growth.</li>\n<li>The Middle East saw slower growth (+1%) but remains 44% above pre-pandemic arrivals.</li>\n</ul>\n<p><strong>Spending and Export Revenues Up</strong></p>\n<p>Revised figures show tourism export revenues hit a record USD 2.0 trillion in 2024, with international receipts growing 11% to USD 1.7 trillion. Average tourist spending in 2024 stood at USD 1,170 per trip, well above pre-COVID levels.</p>\n<p>In 2024, China’s outbound spending rose 30% to USD 251 billion, returning to pre-pandemic levels. Other major spenders included the UK, Canada, USA, and France.</p>\n<p><strong>Outlook for 2025: Cautious Optimism</strong></p>\n<p>Despite geopolitical risks and high travel costs, UN Tourism maintains its forecast of 3–5% growth in international arrivals for 2025. Industry experts express cautious optimism for the upcoming Northern Hemisphere summer season, though concerns over trade tensions and economic uncertainty remain.</p>\n<p>Tourists are expected to prioritize value-for-money, shorter trips, and regional travel, keeping Asia well-positioned to attract nearby markets.</p>', 'International tourism continued its upward trend in the first quarter of 2025, with global tourist arrivals rising by 5% compared to the same period last year, according to the latest UN Tourism World Tourism Barometer.', '10', NULL, 52, '/storage/photos/1/images/685e627f633b6.jpeg', NULL, '/storage/photos/1/images/685e627f631b7.jpeg', 'Courtesy: UN Tourism', '0', NULL, '0', NULL, 'International tourism continued its upward trend in the first quarter of 2025, with global tourist arrivals rising by 5% compared to the same period last year, according to the latest UN Tourism World Tourism Barometer.', 'Asia leads global tourism rebound in Q1 2025', NULL, NULL, '1', '1', 28, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-27T00:00', NULL, NULL, '2025-06-27 09:21:03', '2025-08-03 05:24:46'),
(66, '', 6, NULL, '175110193051805177', 'Shaikha Al Nowais nominated as first female head of UN Tourism', 'shaikha-al-nowais-nominated-as-first-female-head-of-un-tourism', NULL, NULL, '<p><strong>KATHMANDU: </strong>Shaikha Nasser Al Nowais has been nominated as the next Secretary-General of UN Tourism, marking the first time a woman is set to lead the organization in its 50-year history. Her nomination, following formal election by the Council, now awaits approval from the UN Tourism General Assembly. If confirmed, she will begin her term in January 2026.</p>\n<p>An accomplished Emirati business leader, Al Nowais brings over 16 years of experience in global hospitality. As Corporate Vice President at Rotana Hotels, she has managed owner relations across the Middle East, Africa, Eastern Europe, and Turkey. She is also a Finance graduate from Zayed University, according to the UN Tourism.</p>\n<p>Al Nowais chairs the Tourism Working Group of the Abu Dhabi Chamber, and sits on the boards of the Abu Dhabi Businesswomen Council and Les Roches Hospitality Academy, underlining her influential role in shaping the region’s tourism and hospitality sectors.</p>\n<p>Her appointment is seen as a major milestone for gender equality and leadership diversity within global tourism governance.</p>', 'Shaikha Nasser Al Nowais has been nominated as the next Secretary-General of UN Tourism, marking the first time a woman is set to lead the organization in its 50-year history.', '10', NULL, 53, '/storage/photos/1/images/685fb1ea56f49.png', NULL, '/storage/photos/1/images/685fb1ea565d3.png', 'Photo Courtesy: UN Tourism', '0', NULL, '0', NULL, 'Shaikha Nasser Al Nowais has been nominated as the next Secretary-General of UN Tourism, marking the first time a woman is set to lead the organization in its 50-year history.', 'Shaikha Al Nowais nominated as first female head of UN Tourism', NULL, NULL, '1', '1', 9, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-30T00:00', NULL, NULL, '2025-06-28 09:12:10', '2025-08-03 05:24:46'),
(67, '', 6, NULL, '175110295558065338', 'ICAO Assembly 2025 to convene from September 23', 'icao-assembly-2025-to-convene-from-september-23', NULL, NULL, '<p><strong>KATHMANDU: </strong>The International Civil Aviation Organization (ICAO) is set to hold its next triennial Assembly from 23 September to 3 October 2025, bringing together representatives from all 193 Member States and numerous international organizations.</p>\n<p>As ICAO’s sovereign body, the Assembly meets at least once every three years and is convened by its governing Council. The session plays a crucial role in establishing the global policy framework for civil aviation for the upcoming triennium.</p>\n<p>The Assembly will review ICAO’s comprehensive work programme covering technical, economic, legal, and cooperation-related fields. The outcomes will guide future work across the organization and its Member States, in accordance with Article 49 of the Convention on International Civil Aviation.</p>\n<p>Each Member State has one vote, and decisions are made by a majority of votes cast, unless otherwise stated in the Convention.</p>\n<p>The 2025 Assembly is expected to address key priorities in aviation safety, sustainability, digital transformation, and international cooperation in air transport governance.</p>', 'The International Civil Aviation Organization (ICAO) is set to hold its next triennial Assembly from 23 September to 3 October 2025, bringing together representatives from all 193 Member States and numerous international organizations.', '4', NULL, 54, '/storage/photos/1/images/685fb5ebf13e3.png', NULL, '/storage/photos/1/images/685fb5ebf0d63.png', NULL, '0', NULL, '0', NULL, 'The International Civil Aviation Organization (ICAO) is set to hold its next triennial Assembly from 23 September to 3 October 2025, bringing together representatives from all 193 Member States and numerous international organizations.', 'ICAO Assembly 2025 to convene from September 23', NULL, NULL, '1', '1', 10, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-28T00:00', NULL, NULL, '2025-06-28 09:29:15', '2025-08-03 05:24:46'),
(68, 'Ness', 6, NULL, '175117762819482403', 'Asar 15: A muddy, joyful celebration of rice and culture in Nepal', 'asar-15-a-muddy-joyful-celebration-of-rice-and-culture-in-nepal', NULL, NULL, '<p><strong>KATHMANDU: </strong>Every year on Asar 15, Nepal celebrates National Paddy Day, a unique blend of agriculture, culture, and culinary tradition that has increasingly drawn the interest of domestic and international visitors.</p>\n<p>Known locally as Ropain Diwas, the day marks the start of the monsoon rice-planting season, when farmers head to the muddy fields to transplant paddy seedlings, often with folk songs, laughter, and a spirit of community. For many travelers, it offers a rare opportunity to witness or even participate in Nepal’s deep-rooted rural traditions.</p>\n<p>The celebrations are not complete without a customary feast of curd and beaten rice (dahi chiura), a cooling, energy-rich meal that has become the culinary hallmark of the day. Traditionally eaten by farmers to replenish their strength, it’s now enjoyed across professions and cities, turning the festival into a nationwide celebration of agrarian heritage.</p>\n<p>Curd is also regarded as auspicious in Nepali culture, often used in rituals before important journeys or life events. Its health benefits are well recognized in Ayurveda, and legends even link it to historical figures like King Prithvi Narayan Shah and Guru Gorakhnath.</p>\n<p>Declared an official event in 2005 (2062 BS), National Paddy Day reflects Nepal’s identity as an agriculture-based nation. Cultural elements such as traditional songs and playful mud-farming have turned this day into a vibrant, experiential celebration that’s increasingly featured on rural tourism itineraries.</p>\n<p>The spirit of Asar 15 continues, as both a cultural heritage day and a memorable travel experience, especially for those seeking to engage with Nepal’s rich farming traditions, community values, and seasonal rhythms.</p>', 'Every year on Asar 15, Nepal celebrates National Paddy Day, a unique blend of agriculture, culture, and culinary tradition that has increasingly drawn the interest of domestic and international visitors.', '6', NULL, 55, '/storage/photos/1/images/6860d99caf5c3.png', NULL, '/storage/photos/1/images/6860d99caecbd.png', 'Courtesy: Freepik', '0', NULL, '0', NULL, 'Every year on Asar 15, Nepal celebrates National Paddy Day, a unique blend of agriculture, culture, and culinary tradition that has increasingly drawn the interest of domestic and international visitors.', 'Asar 15: A muddy, joyful celebration of rice and culture in Nepal', NULL, NULL, '1', '1', 153, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-29T00:00', NULL, NULL, '2025-06-29 06:13:48', '2025-08-03 05:24:46'),
(69, '', 6, NULL, '175117910777139414', 'Nepal’s Terai region named among top destinations to visit in 2025 by Lonely Planet', 'nepals-terai-region-named-among-top-destinations-to-visit-in-2025-by-lonely-planet', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal’s Terai region has been featured in Lonely Planet’s ‘Best in Travel 2025’ list, spotlighting it as one of the top global regions to explore in the coming year. The travel guide’s annual list celebrates 30 exceptional destinations, curated by its well-traveled editorial team.</p>\n<p>Often overshadowed by the Himalayas and the capital Kathmandu, the Terai’s southern lowlands offer equally unforgettable experiences, according to Lonely Planet. Highlights include the one-horned rhinos of Chitwan National Park, and the Maya Devi Temple in Lumbini, the birthplace of the Buddha in 563 BCE.</p>\n<p>The guide also recommends canoe or boat safaris on the Rapti River in Chitwan to spot rhinos and gharial crocodiles, a visit to Lumbini’s spiritual heritage sites, and tea garden tours in Ilam, as a \"feast for the eyes and the tastebuds.\"</p>\n<p>The recognition places the Terai on the global travel radar, highlighting Nepal’s diverse offerings beyond its mountain trails. With a unique mix of wildlife, history, spirituality, and scenic beauty, the Terai is poised to attract more visitors seeking off-the-beaten-path experiences in 2025.</p>', 'Nepal’s Terai region has been featured in Lonely Planet’s ‘Best in Travel 2025’ list, spotlighting it as one of the top global regions to explore in the coming year.', '3', NULL, 56, '/storage/photos/1/images/6860df6326964.jpeg', 'Photo Courtesy: Nes', '/storage/photos/1/images/6860df63266a2.jpeg', 'Photo Courtesy: Nes', '0', NULL, '0', NULL, 'Nepal’s Terai region has been featured in Lonely Planet’s ‘Best in Travel 2025’ list, spotlighting it as one of the top global regions to explore in the coming year.', 'Nepal’s Terai region named among top destinations to visit in 2025 by Lonely Planet', NULL, NULL, '1', '1', 167, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-29T00:00', NULL, NULL, '2025-06-29 06:38:27', '2025-08-03 05:24:46'),
(70, '', 6, NULL, '175118823676957261', 'Video: UN Tourism Safe Destinations Challenge', 'video-un-tourism-safe-destinations-challenge', NULL, NULL, '', NULL, '8', NULL, 57, '', NULL, '', NULL, '0', '7t6ZJYugJ28', '0', 'UN Tourism Safe Destinations Challenge, tourism, UN Tourism', 'UN Tourism Safe destinations Challenge', 'UN Tourism Safe destinations Challenge', NULL, NULL, '1', '1', 1, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-29', NULL, NULL, '2025-06-29 09:10:36', '2025-08-03 05:24:46'),
(71, '', 6, NULL, '175119152932044349', 'Kami Rita Sherpa scales Everest for record 31st time', 'kami-rita-sherpa-scales-everest-for-record-31st-time', NULL, NULL, '<p><strong>KATHMANDU: </strong>Renowned climber Kami Rita Sherpa has set a new world record by scaling Mt Everest for the 31st time, further extending his own record for the most ascents of the world’s highest peak.</p>\n<p>The 54-year-old reached the summit around 4:00 AM today, leading an Indian Army Everest Expedition, according to Chhang Dawa Sherpa, Expedition Director at Seven Summit Treks.</p>\n<p>Kami Rita, a senior guide with Seven Summit Treks and 14 Peaks Expedition, has summited Everest twice each season over the last two years, bringing his total to 30 before this climb.</p>\n<p>Born in Thame village, Solukhumbu, Kami Rita began his mountaineering career in 1992 and has since become a symbol of Nepali high-altitude guiding. Beyond Everest, his achievements include successful ascents of K2, Lhotse, Manaslu (3 times), and Cho Oyu (8 times).</p>\n<p>His latest feat cements his legendary status in mountaineering and highlights Nepal’s enduring role as the epicenter of global adventure tourism.</p>', 'Renowned climber Kami Rita Sherpa has set a new world record by scaling Mt Everest for the 31st time, further extending his own record for the most ascents of the world’s highest peak.', '2', NULL, 58, '/storage/photos/1/images/68610fe91ede8.jpg', NULL, '/storage/photos/1/images/68610fe91eaca.jpg', 'Photo Courtesy: Kami Rita Sherpa/facebook', '0', NULL, '0', NULL, 'Renowned climber Kami Rita Sherpa has set a new world record by scaling Mt Everest for the 31st time, further extending his own record for the most ascents of the world’s highest peak.', 'Kami Rita Sherpa scales Everest for record 31st time', NULL, NULL, '1', '1', 9, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-27T00:00', NULL, NULL, '2025-06-29 10:05:29', '2025-08-03 05:24:46'),
(72, '', 6, NULL, '175119190343684140', 'Tashi Gyalzen Sherpa sets record with four Everest summits in 15 days', 'tashi-gyalzen-sherpa-sets-record-with-four-everest-summits-in-15-days', NULL, NULL, '<p><strong>KATHMANDU: </strong>In a remarkable mountaineering feat, Tashi Gyalzen Sherpa from Phortse, Solukhumbu has made history by scaling Mt Everest four times in just 15 days.</p>\n<p>According to Lakpa Sherpa, Managing Director of 8K Expeditions, the 29-year-old climber reached the summit at 3:13 AM this morning, marking his fourth successful ascent of the world’s highest peak this season. </p>\n<p>Tashi had earlier summited on May 9, 14, and 19.</p>\n<p>\"This is a historic achievement in Everest climbing,” Pemba Sherpa, Chairman of 8K Expeditions was quoted as saying. </p>\n<p>Tashi is currently descending to Camp IV, expedition officials confirmed.</p>\n<p>His achievement underscores the strength, endurance, and expertise of Nepali climbers who continue to lead and redefine high-altitude mountaineering.</p>\n<p> </p>', 'In a remarkable mountaineering feat, Tashi Gyalzen Sherpa from Phortse, Solukhumbu has made history by scaling Mt Everest four times in just 15 days.', '2', NULL, 59, '/storage/photos/1/images/6861115fb410a.jpg', NULL, '/storage/photos/1/images/6861115fb3d33.jpg', 'Photo Courtesy: 8K Expeditions/facebook', '0', NULL, '0', NULL, 'In a remarkable mountaineering feat, Tashi Gyalzen Sherpa from Phortse, Solukhumbu has made history by scaling Mt Everest four times in just 15 days.', 'Tashi Gyalzen Sherpa sets record with four Everest summits in 15 days', NULL, NULL, '1', '1', 7, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-23T00:00', NULL, NULL, '2025-06-29 10:11:43', '2025-08-03 05:24:46'),
(73, '', 6, NULL, '175119256276571827', 'Manaslu climb to be costly as govt hikes permit fee', 'manaslu-climb-to-be-costly-as-govt-hikes-permit-fee', NULL, NULL, '<p><strong>KATHMANDU: </strong>Scaling Mt Manaslu is set to become more expensive and regulated as the Government of Nepal revises climbing permit fees and introduces new safety and environmental measures.</p>\n<p>The changes, approved by the Cabinet on January 8, will take effect from the autumn season (September 2025).</p>\n<p>While much attention has been on Mt Everest, the revised fee structure and regulations also apply to other 8,000-metre peaks, including Manaslu, the eighth-highest mountain in the world and a popular alternative to Everest.</p>\n<p><strong>Key Changes Impacting Manaslu Climbers:</strong></p>\n<p>Permit Fee Hike: For foreign climbers, fees will increase across all seasons.</p>\n<p><strong>Spring season: </strong>USD 1,500</p>\n<p><strong>Autumn: </strong>USD 3,000</p>\n<p><strong>Winter/Summer: </strong>USD1,500</p>\n<p><strong>Mandatory Guide Rule: </strong>Every two climbers must now hire at least one licensed guide on all peaks above 8,000 metres, including Manaslu.</p>\n<p><strong>Permit Validity Reduced: </strong>Climbing permits will now be valid for 55 days, down from 75 days, to better regulate expedition timelines.</p>\n<p><strong>Strict Waste Management: </strong>Climbers must bring back all waste, including human excreta, using biodegradable bags. Only listed items will be permitted for carry.</p>\n<p>Officials say the revised rules aim to promote responsible tourism, enhance safety, and reduce environmental damage on Nepal’s iconic peaks.</p>\n<p>With Manaslu attracting a growing number of international expeditions each year, these changes are expected to significantly impact both logistical planning and expedition budgets moving forward.</p>', 'Scaling Mt Manaslu is set to become more expensive and regulated as the Government of Nepal revises climbing permit fees and introduces new safety and environmental measures.', '2', NULL, 87, '/storage/photos/1/images/686113f2dabd7.jpg', NULL, '/storage/photos/1/images/686113f2da912.jpg', 'Photo Courtesy: Ben Tubby - flickr.com/wikipedia', '0', NULL, '0', NULL, 'Scaling Mt Manaslu is set to become more expensive and regulated as the Government of Nepal revises climbing permit fees and introduces new safety and environmental measures.', 'Manaslu climb to be costly as govt hikes permit fee', NULL, NULL, '1', '1', 140, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-29T00:00', NULL, NULL, '2025-06-29 10:22:42', '2025-08-03 05:24:46'),
(74, '', 6, NULL, '175120824476284866', 'Nepal shines at Beijing International Tourism Expo 2025 with “Best Popularity Award”', 'nepal-shines-at-beijing-international-tourism-expo-2025-with-best-popularity-award', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal Tourism Board (NTB) has successfully concluded its participation in the Beijing International Tourism Expo (BITE) 2025, making a lasting impact on Chinese travel trade representatives and prospective travelers. </p>\n<p>Held from June 27–29 at the China International Exhibition Centre, Beijing, the fair served as a key platform to showcase Nepal’s diverse tourism offerings.</p>\n<p>Located at Booth B612 in Hall 6, the Nepal Pavilion drew significant footfall throughout the event, garnering high interest in Nepal’s soft adventure, spiritual and cultural circuits, and short-haul getaways. Visitors and trade delegates expressed strong curiosity about connectivity, trekking routes, seasonal preferences, and affordable packages. Nepal\'s active presence and visitor engagement earned it the “Best Popularity Award” at BITE 2025, according to the NTB.</p>\n<p>NTB conducted a destination presentation on the sidelines, highlighting Nepal’s unique blend of nature, adventure, heritage, and hospitality. A short quiz and souvenir giveaway session added an interactive touch, promoting Nepal’s image among Chinese visitors.</p>\n<p>On the second day, Minister for Energy, Water Resources and Irrigation Deepak Khadka, accompanied by senior officials from the Embassy of Nepal in Beijing, visited the pavilion. He commended the joint efforts of NTB and private sector representatives in enhancing Nepal’s visibility in the Chinese market and encouraged continued presence in both first and second-tier cities.</p>\n<p>The pavilion showcased Nepal’s rich culture and thrilling Himalayan adventures, with participating companies promoting a variety of travel experiences. Representing Nepal at BITE 2025 were Pearl Holidays Pvt. Ltd., Outshine Adventure Pvt. Ltd., Nepal Himalayan International Travel Company Pvt. Ltd., Journey DMC Pvt. Ltd., Himalaya Safety Treks &amp; Expedition Pvt. Ltd., Dragon Holidays Pvt. Ltd., Accessible Adventure Pvt. Ltd., and Friends Adventure Team Pvt. Ltd.</p>', 'Nepal Tourism Board (NTB) has successfully concluded its participation in the Beijing International Tourism Expo (BITE) 2025, making a lasting impact on Chinese travel trade representatives and prospective travelers.', '3', NULL, 61, '/storage/photos/1/images/6861513471e9c.jpeg', NULL, '/storage/photos/1/images/6861513471c34.jpeg', 'Photo Courtesy: Nepal Tourism Board', '0', NULL, '0', NULL, 'Nepal Tourism Board (NTB) has successfully concluded its participation in the Beijing International Tourism Expo (BITE) 2025, making a lasting impact on Chinese travel trade representatives and prospective travelers.', 'Nepal shines at Beijing International Tourism Expo 2025 with “Best Popularity Award”', NULL, NULL, '1', '1', 4, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-29T00:00', NULL, NULL, '2025-06-29 14:44:04', '2025-08-03 05:24:46'),
(75, '', 6, NULL, '175120889258992621', 'Buddha Air urges passengers to arrive early amid TIA upgrades', 'buddha-air-urges-passengers-to-arrive-early-amid-tia-upgrades', NULL, NULL, '<p><strong>KATHMANDU: </strong>Buddha Air has advised its passengers to arrive at Tribhuvan International Airport (TIA) at least one hour earlier than the time mentioned on their tickets, citing ongoing upgrade works at the airport.</p>\n<p>According to the airline, renovation and upgradation activities are currently underway in several areas of TIA, including the aircraft parking apron and taxiways. As a result, the parking area for aircraft has been temporarily shifted farther from the terminal building.</p>\n<p>The airline has requested all travelers to factor in these changes to ensure timely check-in and a smooth travel experience.</p>\n<p>\"We sincerely request all passengers to check in 1 hour earlier than the flight time mentioned on the ticket,\" Buddha Air stated in its official message.</p>\n<p>TIA remains country’s dominant international airport and a key domestic aviation hub, handling thousands of passengers daily.</p>', 'Buddha Air has advised its passengers to arrive at Tribhuvan International Airport (TIA) at least one hour earlier than the time mentioned on their tickets, citing ongoing upgrade works at the airport.', '4', NULL, 62, '/storage/photos/1/images/686153bcb9117.jpg', 'Photo Courtesy: Buddha Air/Facebook', '/storage/photos/1/images/686153bcb8ebb.jpg', 'Photo Courtesy: Buddha Air/Facebook', '0', NULL, '0', NULL, 'Buddha Air has advised its passengers to arrive at Tribhuvan International Airport (TIA) at least one hour earlier than the time mentioned on their tickets, citing ongoing upgrade works at the airport.', 'Buddha Air urges passengers to arrive early amid TIA upgrades', NULL, NULL, '1', '1', 7, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-29T00:00', NULL, NULL, '2025-06-29 14:54:52', '2025-08-03 05:24:46'),
(76, '', 6, NULL, '175120958154659574', 'Buddha Air achieves highest credit rating milestone', 'buddha-air-achieves-highest-credit-rating-milestone', NULL, NULL, '<p><strong>KATHMANDU: </strong>Buddha Air has announced a significant upgrade in its credit rating, reaching A1 for short-term loan limits and LA for long-term loan limits, placing the airline in the top 1% globally in terms of financial reliability.</p>\n<p>According to the company, the new credit rating marks a jump from its previous ratings of [ICRANP] A2+ (short-term) and LA- (long-term). The upgrade was granted by ICRA Nepal Limited, the country’s first credit rating agency and a subsidiary of India-based ICRA Limited. The rating audit was conducted in line with requirements from Nepal Rastra Bank, the country’s central bank.</p>\n<p>Buddha Air credited the achievement to “28 years of consistent good governance, investments aligned with global standards, and the unwavering trust of its passengers.”</p>\n<p>“This also proves that we have invested as per the global standard in all our operations and safety requirements,” the airline stated.</p>\n<p>Established in 1997, Buddha Air is one of Nepal’s leading domestic carriers, operating regular flights across the country and into select international destinations.</p>', 'Buddha Air has announced a significant upgrade in its credit rating, reaching A1 for short-term loan limits and LA for long-term loan limits, placing the airline in the top 1% globally in terms of financial reliability.', '4', NULL, 63, '/storage/photos/1/images/6861566d0459f.jpg', NULL, '/storage/photos/1/images/6861566d043ea.jpg', 'Photo Courtesy: Buddha Air/Facebook', '0', NULL, '0', NULL, 'Buddha Air has announced a significant upgrade in its credit rating, reaching A1 for short-term loan limits and LA for long-term loan limits, placing the airline in the top 1% globally in terms of financial reliability.', 'Buddha Air achieves highest credit rating milestone', NULL, NULL, '1', '1', 10, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-25T00:00', NULL, NULL, '2025-06-29 15:06:21', '2025-08-03 05:24:46'),
(77, '', 6, NULL, '175121002678894580', 'Nepal Airlines flight disrupted as Qatar closes airspace due to security concerns', 'nepal-airlines-flight-disrupted-as-qatar-closes-airspace-due-to-security-concerns', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal Airlines Corporation (NAC) has announced the cancellation of its scheduled Doha-Kathmandu flight RA-240 following the temporary closure of Qatari airspace due to war-related security concerns.</p>\n<p>According to an official NOTAM (Notice to Airmen) issued by the Government of Qatar and the Qatari Civil Aviation Authority on June 23, 2025, the closure has directly affected operations of Nepal’s national flag carrier. The flight was originally scheduled to depart Doha at 2:45 AM on June 24 .</p>\n<p>The airline expressed regret for the inconvenience caused by the disruption, which also impacted the corresponding RA-239 flight from Kathmandu to Doha. NAC has advised affected passengers that they may either reschedule their travel or claim a full refund by contacting any of the airline’s city offices.</p>\n<p>Nepal Airlines emphasized that the safety of passengers remains its top priority. The corporation assured that operations will resume in compliance with international standards once the situation stabilizes.</p>', 'Nepal Airlines Corporation (NAC) has announced the cancellation of its scheduled Doha-Kathmandu flight RA-240 following the temporary closure of Qatari airspace due to war-related security concerns.', '4', NULL, 64, '/storage/photos/1/images/6861582a50efd.jpg', NULL, '/storage/photos/1/images/6861582a50c1a.jpg', NULL, '0', NULL, '0', NULL, 'Nepal Airlines Corporation (NAC) has announced the cancellation of its scheduled Doha-Kathmandu flight RA-240 following the temporary closure of Qatari airspace due to war-related security concerns.', 'Nepal Airlines flight disrupted as Qatar closes airspace due to security concerns', NULL, NULL, '1', '1', 10, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-24T00:00', NULL, NULL, '2025-06-29 15:13:46', '2025-08-03 05:24:46'),
(78, '', 6, NULL, '175121074071253197', 'Asia warming at twice the global average, faces escalating climate extremes: WMO', 'asia-warming-at-twice-the-global-average-faces-escalating-climate-extremes-wmo', NULL, NULL, '<p><strong>KATHMANDU: </strong>Asia is heating up nearly twice as fast as the global average, triggering record marine heatwaves, faster glacier melt, and devastating floods and droughts across the region, according to the State of the Climate in Asia 2024 report released by the World Meteorological Organization (WMO).</p>\n<p>The report highlights 2024 as the warmest or second warmest year on record for the continent, with average temperatures 1.04°C above the 1991–2020 average. This rapid warming trend is putting lives, livelihoods, and ecosystems at severe risk, especially in vulnerable regions such as the Himalayas and low-lying coastal areas.</p>\n<p><strong>Key findings:</strong></p>\n<p><strong>Temperature rise: </strong>The warming trend from 1991–2024 was nearly double the 1961–1990 period. Heatwaves gripped large parts of East, South, and Central Asia, with Myanmar recording its highest-ever temperature of 48.2°C.</p>\n<p><strong>Oceans: </strong>Sea surface temperatures across Asia’s waters hit record highs in 2024, with the region experiencing the worst marine heatwaves since records began in 1993. Nearly 15 million sq. km of ocean—10% of the global surface—was impacted during August and September.</p>\n<p><strong>Glacier retreat: </strong>Accelerated glacier loss was recorded in the Himalayas and Tian Shan ranges, with 23 out of 24 glaciers suffering mass loss. Urumqi Glacier No.1 in eastern Tian Shan reported its most severe shrinkage since 1959.</p>\n<p><strong>Sea-level rise: </strong>Coastal regions along the Indian and Pacific Oceans saw sea levels rise faster than the global average, threatening millions living in low-lying areas.</p>\n<p><strong>Extreme events:</strong> From Cyclone Yagi’s devastation across Southeast Asia to severe flooding in Central Asia and Nepal, extreme weather events intensified in both frequency and severity. Nepal alone reported 246 deaths and over Rs 12.85 billion in damages from September floods.</p>\n<p><strong>Drought impact: </strong>China faced significant agricultural losses from drought, affecting nearly 4.8 million people and causing over US$400 million in damages.</p>\n<p>Despite the grim trends, the report commends the role of improved early warning systems. A case study from Nepal demonstrated how anticipatory action and forecasting helped protect over 130,000 people from flood-related health risks and casualties.</p>\n<p>WMO Secretary-General Celeste Saulo emphasized, “Extreme weather is exacting an unacceptably high toll. The role of national meteorological services is more critical than ever in saving lives and livelihoods.”</p>\n<p>The findings underscore the need for urgent climate adaptation, risk mitigation, and policy alignment across Asia. The State of the Climate in Asia report, a flagship WMO publication, serves as a key reference for decision-makers seeking to build resilience in one of the world’s most climate-sensitive regions.</p>', 'Asia is heating up nearly twice as fast as the global average, triggering record marine heatwaves, faster glacier melt, and devastating floods and droughts across the region, according to the State of the Climate in Asia 2024 report released by the World Meteorological Organization (WMO).', '5', NULL, 65, '/storage/photos/1/images/68615af42ee44.png', NULL, '/storage/photos/1/images/68615af42ec5e.png', 'Photo Courtesy: World Meteorological Organization (WMO)', '0', NULL, '0', NULL, 'Asia is heating up nearly twice as fast as the global average, triggering record marine heatwaves, faster glacier melt, and devastating floods and droughts across the region, according to the State of the Climate in Asia 2024 report released by the World Meteorological Organization (WMO).', 'Asia warming at twice the global average, faces escalating climate extremes: WMO', NULL, NULL, '1', '1', 7, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-29T00:00', NULL, NULL, '2025-06-29 15:25:40', '2025-08-03 05:24:46'),
(79, '', 6, NULL, '175127308783748046', 'Nepal braces for monsoon impact: Travel alerts issued as rains intensify', 'nepal-braces-for-monsoon-impact-travel-alerts-issued-as-rains-intensify', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal\'s tourism sector is heading into the full swing of the monsoon season, with the Meteorological Forecasting Division (MFD) issuing a comprehensive weather bulletin today, predicting increased rainfall across much of the country. While the monsoon brings lush green landscapes and fewer crowds, the forecast highlights potential disruptions for travelers, particularly concerning transportation and outdoor activities.</p>\n<p>According to the MFD\'s bulletin, issued at 8:00 AM on June 30, monsoon winds are actively affecting the entire nation. The low-pressure trough has shifted northward, bringing the brunt of the rainfall closer to western Nepal.</p>\n<p><strong>Current conditions and forecasted impact:</strong></p>\n<p>As of Monday morning, Bagmati, Gandaki, Lumbini, Karnali, and Sudurpashchim Provinces are experiencing generally cloudy conditions. Light to moderate rainfall with thunder and lightning is already observed in parts of Sudurpashchim\'s Terai region, with light rain in Koshi and Karnali.</p>\n<p>The MFD warns that over the next 24 hours, light to moderate rainfall with thunder/lightning is likely in many places in the hilly regions of Koshi, Gandaki, Lumbini, Karnali, and Sudurpashchim Provinces. Crucially for the tourism industry, heavy to very heavy rainfall is possible in one or two places in Koshi, Bagmati, Gandaki, and Sudurpashchim Provinces. This includes the Kathmandu Valley and popular trekking regions. High mountainous and Himalayan regions may also see light rain or snowfall.</p>\n<p><strong>Key concerns for travellers:</strong></p>\n<p><strong>Flight disruptions: </strong>With visibility likely to be reduced due to dense cloud cover and thunderstorms, flights to and from hilly and remote destinations could face delays or cancellations. Domestic air travel, especially to popular tourism gateways like Pokhara, Lukla, and Bharatpur, may be affected.</p>\n<p><strong>Road connectivity: </strong>The most immediate concern is the risk of rising river water levels, flash floods, inundation, landslides, and soil erosion. This can severely impact road travel, leading to blockages and delays on national highways, which are vital for connecting tourist destinations. Key trekking routes and overland travel corridors may be temporarily inaccessible, posing challenges for tourists in transit or planning trips.</p>\n<p><strong>Adventure tourism caution: </strong>Activities such as rafting, trekking, jungle safaris, and mountain expeditions may be restricted or cancelled due to rising river levels and unpredictable weather in national parks and adventure hubs. Many popular trails, especially in the mid-hills, become slippery, muddy, and prone to leeches. Mountain views may also be obscured by persistent cloud cover, which can be disappointing for trekkers.</p>\n<p><strong>Pilgrimage and cultural travel: </strong>Pilgrimage destinations like Muktinath, Lumbini, and Janakpur may experience decreased accessibility due to weather-related travel disruptions.</p>\n<p>The Department has urged the public, and by extension, all travelers, to \"stay alert and take safety measures\" to avoid hazards to health, agriculture, daily life, and transport. This includes being aware of surroundings, especially near rivers and hilly terrains.</p>\n<p>Travellers are advised to check weather forecasts, stay in touch with local authorities or guides, and avoid travel to high-risk areas during this period.</p>\n<p>Despite the challenges, the monsoon season in Nepal offers a unique and often underappreciated travel experience for those willing to embrace it. The countryside comes alive in lush shades of green, waterfalls flow at their most spectacular, and the relative lack of tourists creates a more peaceful, authentic atmosphere.</p>\n<p>However, the key is preparation. Travelers visiting Nepal during the monsoon are encouraged to:<br>Stay updated with official weather forecasts.</p>\n<ul>\n<li>Pack appropriately with waterproof jackets, sturdy footwear, and rain covers for backpacks.</li>\n<li>Be flexible with travel plans and prioritize safety over a strict itinerary.</li>\n<li>Hire experienced local guides, especially for trekking, as they are familiar with changing trail conditions and safe routes.</li>\n<li>Choose destinations less impacted by heavy rainfall, such as the rain-shadow areas, or opt for cultural explorations in cities like Kathmandu and Pokhara, which offer enriching experiences even during the rains.</li>\n</ul>', 'Nepal\'s tourism sector is heading into the full swing of the monsoon season, with the Meteorological Forecasting Division (MFD) issuing a comprehensive weather bulletin today, predicting increased rainfall across much of the country.', '5,6', NULL, 66, '/storage/photos/1/images/68624ef3cb5c3.png', NULL, '/storage/photos/1/images/68624ef3cb0c5.png', NULL, '0', NULL, '0', NULL, 'Nepal\'s tourism sector is heading into the full swing of the monsoon season, with the Meteorological Forecasting Division (MFD) issuing a comprehensive weather bulletin today, predicting increased rainfall across much of the country.', 'Nepal braces for monsoon impact: Travel alerts issued as rains intensify', NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-30T00:00', NULL, NULL, '2025-06-30 08:44:47', '2025-08-03 05:24:46'),
(80, '', 6, NULL, '175128398656989719', 'Koshi Province positioned as Nepal’s emerging health tourism hub', 'koshi-province-positioned-as-nepals-emerging-health-tourism-hub', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal Tourism Board (NTB) successfully concluded the second edition of the Health Tourism Mart 2025 in Birtamod, Jhapa, with a clear message: Koshi Province is ready to lead Nepal’s health tourism frontier. </p>\n<p>Held at City Center from June 21–22, the event underscored the growing synergy between the health and tourism sectors and showcased the province’s potential as a regional hub for quality medical and wellness care, according to the NTB.</p>\n<p>Inaugurating the mart, Koshi Province Minister for Tourism, Forest, and Environment, Sadananda Mandal, emphasized the province\'s commitment to leveraging tourism for prosperity. “We are moving ahead on a clear path toward prosperity through tourism promotion,” he stated, adding that the provincial government is focused on building a safe, welcoming environment for patients, particularly from neighboring India.</p>\n<p>Koshi Province, already known for its skilled human resources and modern hospitals, also benefits from a favorable climate and tranquil natural surroundings, making it an ideal destination for both Ayurvedic and allopathic care, the NTB said.</p>\n<p>The two-day event featured 48 stalls from hospitals, Ayurvedic centers, hotels, pharmacies, and travel service providers. A photo exhibition of Koshi’s scenic and cultural highlights added a compelling visual narrative to the event.</p>\n<p>Two expert-led panel discussions explored key themes: integrating healthcare with tourism and boosting cross-border patient mobility. Speakers included eye specialist Dr. Ajit Kumar Thakur, cancer specialist Dr. Birendra Kumar Sharma, NTB Acting Director Rohini Khanal, and Indian tourism entrepreneur Debashish Chakravarty. They all agreed on the need for supportive policies, better promotion, and improved infrastructure.</p>\n<p>A special B2B session brought together over 25 Indian tourism professionals and Nepali health service providers to explore treatment packages, investment opportunities, and long-term partnerships.</p>\n<p>Dr. Thakur highlighted Nepal’s strong service delivery, noting that even high-profile patients from India prefer Nepal for eye treatment. Dr. Sharma stressed the need for aggressive international promotion, stating, “We offer high-quality, cost-effective healthcare, but we’ve yet to market it effectively.”</p>\n<p>NTB’s Rohini Khanal reiterated the importance of branding Nepal as a healing destination, while Senior Manager Surya Thapaliya called health tourism a strategic path for economic development and urging stronger public-private collaboration.</p>\n<p>Under the slogan “Let’s Promote Health and Tourism Together,” the Health Tourism Mart 2025 laid a strong foundation to position Koshi, and Nepal, as a promising destination where wellness meets hospitality, culture, and care, NTB added.</p>', 'Nepal Tourism Board (NTB) successfully concluded the second edition of the Health Tourism Mart 2025 in Birtamod, Jhapa, with a clear message: Koshi Province is ready to lead Nepal’s health tourism frontier.', '6', NULL, 67, '/storage/photos/1/images/6862791201e5e.jpeg', NULL, '/storage/photos/1/images/6862791201c04.jpeg', 'Photo Courtesy: Nepal Tourism Board', '0', NULL, '0', NULL, 'Nepal Tourism Board (NTB) successfully concluded the second edition of the Health Tourism Mart 2025 in Birtamod, Jhapa, with a clear message: Koshi Province is ready to lead Nepal’s health tourism frontier.', 'Koshi Province positioned as Nepal’s emerging health tourism hub', NULL, NULL, '1', '1', 14, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-30T00:00', NULL, NULL, '2025-06-30 11:46:26', '2025-08-03 05:24:46'),
(81, '', 6, NULL, '175128881411011013', 'Chitwan National Park suspends jeep safaris for monsoon and wildlife breeding season', 'chitwan-national-park-suspends-jeep-safaris-for-monsoon-and-wildlife-breeding-season', NULL, NULL, '<p><strong>KATHMANDU: </strong>Jeep safari services inside Chitwan National Park (CNP), a key attraction for both domestic and international tourists, have been suspended from June 30, as part of the park’s annual monsoon closure and to support the breeding season of wildlife and birds.</p>\n<p>With over 50 jeeps normally operating from areas like Sauraha, Kasara, Meghauli, and Amaltari, the closure means a significant reduction in wildlife excursions during the rainy months.</p>\n<p>Heavy rainfall during the monsoon often leads to swollen rivers, slippery trails, and overgrown vegetation, making safaris unsafe and wildlife sightings rare, resulting in the closure of the safaris during the wet season.</p>\n<p>While the jungle safaris within the park are halted, visitors can still enjoy jeep rides in the surrounding buffer zone’s community forests. Other activities such as trekking and visits to the crocodile breeding centre remain open to tourists.</p>\n<p>This seasonal closure is a routine conservation measure to ensure safety and protect biodiversity during a sensitive time for wildlife, though it is expected to affect monsoon travel and tourism in one of Nepal\'s most popular wildlife destinations.</p>\n<p>It has been learnt that the safaris will resume around mid-September, depending on weather conditions and post-monsoon road repairs. </p>', 'Jeep safari services inside Chitwan National Park (CNP), a key attraction for both domestic and international tourists, have been suspended from June 30, as part of the park’s annual monsoon closure and to support the breeding season of wildlife and birds.', '3', NULL, 68, '/storage/photos/1/images/68628bee129f6.png', NULL, '/storage/photos/1/images/68628bee12454.png', 'Photo: Nes', '0', NULL, '0', NULL, 'Jeep safari services inside Chitwan National Park (CNP), a key attraction for both domestic and international tourists, have been suspended from June 30, as part of the park’s annual monsoon closure and to support the breeding season of wildlife and birds.', 'Chitwan National Park suspends jeep safaris for monsoon and wildlife breeding season', NULL, NULL, '1', '1', 5, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-30T00:00', NULL, NULL, '2025-06-30 13:06:54', '2025-08-03 05:24:46'),
(82, '', 6, NULL, '175136070746966497', 'Nepal ranked among Top 10 Solo Travel Destinations for Summer 2025', 'nepal-ranked-among-top-10-solo-travel-destinations-for-summer-2025', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal has been named one of the world’s top 10 solo adventure travel destinations for summer 2025 by UK-based adventure travel company Much Better Adventures.</p>\n<p>Ranked seventh globally, Nepal earned praise for its dramatic Himalayan landscapes, affordability, and range of adventure activities. The guide highlights popular experiences like the Everest Base Camp trek, jungle rafting in Chitwan, and treks in the Annapurna region, noting that average meal costs start as low as  £1.40 (approx. Rs 240), making it ideal for budget-conscious solo travellers.</p>\n<p>Kirsty Holmes, a content manager at the company who recently explored Nepal solo, called it a “welcoming and diverse nation,” where the presence of local guides enhances safety and cultural immersion, especially in national parks.</p>\n<p>The ranking is based on expert insights and customer data, evaluating destinations on safety, sustainability, accessibility, and popularity. “Nepal offers solo travellers breathtaking scenery, deep-rooted spirituality, and warm hospitality, from bustling Kathmandu to peaceful teahouses in the Himalayas,” said Sam Bruce, Co-Founder of Much Better Adventures.</p>\n<p>The list includes Italy, Japan, Norway, Spain, Albania, Portugal, Nepal, Montenegro,, Jordan, and Greece.</p>\n<p>As global solo travel continues to grow, Nepal’s inclusion reinforces its position as a top adventure destination for independent-minded travellers seeking meaningful, guided experiences.</p>', 'Nepal has been named one of the world’s top 10 solo adventure travel destinations for summer 2025 by UK-based adventure travel company Much Better Adventures.', '3', NULL, 69, '/storage/photos/1/images/6863a4c34403f.png', 'Photo: Ness', '/storage/photos/1/images/6863a4c342ec0.png', 'Photo: Ness', '0', NULL, '0', NULL, 'Nepal has been named one of the world’s top 10 solo adventure travel destinations for summer 2025 by UK-based adventure travel company Much Better Adventures.', 'Nepal ranked among Top 10 Solo Travel Destinations for Summer 2025', NULL, NULL, '1', '1', 7, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-01T00:00', NULL, NULL, '2025-07-01 09:05:07', '2025-08-03 05:24:46');
INSERT INTO `cl_news` (`id`, `author`, `content_writer`, `template`, `uri`, `news_title`, `slug`, `sub_title`, `supporting_title`, `news_content`, `news_excerpt`, `news_type`, `news_category`, `ordering`, `news_banner`, `banner_caption`, `news_thumbnail`, `thumbnail_caption`, `thumbnail_status`, `news_video`, `video_status`, `meta_keyword`, `meta_description`, `meta_title`, `rough`, `custom_link`, `status`, `published`, `visiter`, `is_specialnews`, `is_headline`, `is_breaking_news`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `lang`, `date`, `hour`, `minute`, `created_at`, `updated_at`) VALUES
(83, '', 6, NULL, '175136102854598212', '‘Lumbini and Beyond’ showcased in Colombo to promote cultural and spiritual tourism', 'lumbini-and-beyond-showcased-in-colombo-to-promote-cultural-and-spiritual-tourism', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Embassy of Nepal in Sri Lanka, in collaboration with the Nepal Tourism Board (NTB), organized the “Nepal Destination Promotion Program – Lumbini and Beyond” in Colombo on June 30 to promote Nepal’s rich spiritual and cultural tourism offerings, with a special focus on Lumbini, the birthplace of Lord Buddha.</p>\n<p>The event brought together Sri Lankan travel trade representatives, Buddhist monks, media, Everest summiteer Jayanthi Kuru-Utumpala, and members of Nepal-Sri Lanka associations to strengthen tourism ties and spotlight Nepal as a prime destination for pilgrimage, heritage, and adventure.</p>\n<p>Ambassador Dr. Purna Bahadur Nepali highlighted the deep-rooted spiritual and historical connections between the two countries and invited Sri Lankans to explore not only the serenity of Lumbini but also Nepal’s broader tourism appeal—from ancient cities to Himalayan trails.</p>\n<p>NTB\'s Ranu Shah presented the “Lumbini and Beyond” initiative, featuring key Buddhist sites such as Tilaurakot, Devdaha, Gotihawa, and Ramgram across Kapilvastu, Rupandehi, and Nawalparasi. A video presentation also showcased Buddhist circuits across South Asia, emphasizing Nepal’s role in regional spiritual tourism.</p>\n<p>The program concluded with a shared commitment to deepen bilateral tourism cooperation and promote Buddhist pilgrimage routes connecting both nations.</p>', 'The Embassy of Nepal in Sri Lanka, in collaboration with the Nepal Tourism Board (NTB), organized the “Nepal Destination Promotion Program – Lumbini and Beyond” in Colombo on June 30 to promote Nepal’s rich spiritual and cultural tourism offerings, with a special focus on Lumbini, the birthplace of Lord Buddha.', '3', NULL, 70, '/storage/photos/1/images/6863a604570dc.jpeg', NULL, '/storage/photos/1/images/6863a60456ea6.jpeg', 'Photo Courtesy: Nepal Tourism Board', '0', NULL, '0', NULL, 'The Embassy of Nepal in Sri Lanka, in collaboration with the Nepal Tourism Board (NTB), organized the “Nepal Destination Promotion Program – Lumbini and Beyond” in Colombo on June 30 to promote Nepal’s rich spiritual and cultural tourism offerings, with a special focus on Lumbini, the birthplace of Lord Buddha.', '‘Lumbini and Beyond’ showcased in Colombo to promote cultural and spiritual tourism', NULL, NULL, '1', '1', 20, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-01T00:00', NULL, NULL, '2025-07-01 09:10:28', '2025-08-03 05:24:46'),
(84, '', 6, NULL, '175143589483084167', 'Nepal secures $36.1 million climate grant to protect mountain communities from glacial floods', 'nepal-secures-361-million-climate-grant-to-protect-mountain-communities-from-glacial-floods', NULL, NULL, '<p><strong>KATHMANDU: </strong>In a major boost to climate resilience and sustainable tourism, the Green Climate Fund (GCF) has approved a $36.1 million grant to help Nepal reduce the growing threat of glacial lake outburst floods (GLOFs), a severe and rising hazard in the Himalayan region. The initiative is expected to directly benefit over 2.2 million people living in high-risk mountain areas, many of which are also popular trekking and tourism zones.</p>\n<p>Led by Nepal’s Department of Hydrology and Meteorology (DHM) in partnership with the United Nations Development Programme (UNDP), the seven-year project marks a shift from reactive disaster response to proactive prevention. It includes early warning system upgrades, reduction of water levels in four high-risk glacial lakes (Thulagi, Lower Barun, Lumding Tsho, and Hongu 2), and strengthening of flood-prone zones through nature-based solutions like reforestation and protective infrastructure.</p>\n<p>“This project will help protect vulnerable Himalayan communities by safeguarding lives, livelihoods, and critical infrastructure,” said DHM Director General Kamal Ram Joshi. For Nepal’s tourism sector, this means greater safety for trekking routes and mountain tourism destinations vulnerable to GLOFs.</p>\n<p>Tourism routes in the Koshi and Gandaki basins, home to Everest, Annapurna, and other iconic mountain regions, face increasing climate risks. The project is expected to not only secure local communities but also improve safety for domestic and international visitors drawn to Nepal’s mountains.</p>\n<p>According to the Department of Forests and Soil Conservation, the project will also restore over 150 hectares of degraded land through reforestation. “By empowering communities and restoring ecosystems, this joint initiative will boost our resilience to GLOFs and climate-driven floods,” said Director General Badri Raj Dhungana.</p>\n<p>The total investment, including $14 million in co-financing from the Government of Nepal and partners, is close to $50 million. The project will also involve the private sector in co-financing hydro-meteorological stations and promoting community-based adaptation, enhancing its sustainability.</p>\n<p>ICIMOD and UNDP echoed the project’s importance in addressing the Himalayas’ escalating climate threats. “Rising temperatures are rapidly transforming Nepal’s snowpack, glaciers, permafrost, and precipitation—shifting not just the scale and frequency of mountain hazards, but their very nature,” said ICIMOD Director General Pema Gyamtsho. “We’re witnessing a shift from isolated events to cascading disasters. This demands coordinated action to monitor risks, expand early warning systems, and support community preparedness.</p>\n<p>The initiative aligns with Nepal’s National Adaptation Plan and Nationally Determined Contributions and could serve as a model for climate adaptation in other mountain countries.</p>\n<p>For tourism stakeholders, the GLOF mitigation project is a significant step toward ensuring the long-term safety and sustainability of Nepal’s Himalayan attractions, reinforcing Nepal’s position as a resilient, eco-conscious travel destination in a changing climate.</p>', 'In a major boost to climate resilience and sustainable tourism, the Green Climate Fund (GCF) has approved a $36.1 million grant to help Nepal reduce the growing threat of glacial lake outburst floods (GLOFs) — a severe and rising hazard in the Himalayan region.', '5', NULL, 71, '/storage/photos/1/images/6864ca76815e7.png', 'Photo: Deepak KC, UNDP', '/storage/photos/1/images/6864ca768078e.png', 'Photo: Deepak KC, UNDP', '0', NULL, '0', NULL, 'In a major boost to climate resilience and sustainable tourism, the Green Climate Fund (GCF) has approved a $36.1 million grant to help Nepal reduce the growing threat of glacial lake outburst floods (GLOFs) — a severe and rising hazard in the Himalayan region.', 'Nepal secures $36.1 million climate grant to protect mountain communities from glacial floods', NULL, NULL, '1', '1', 18, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-02T00:00', NULL, NULL, '2025-07-02 05:58:14', '2025-08-03 05:24:46'),
(85, '', 6, NULL, '175143725682743021', 'Nepali culture showcased in Cairo through photography', 'nepali-culture-showcased-in-cairo-through-photography', NULL, NULL, '<p><strong>KATHMANDU: </strong>A photography exhibition reportedly opened in Cairo, Egypt, this week highlighting scenes from Nepal’s famous Pashupatinath Temple during Mahashivaratri. </p>\n<p>The show, titled Faces from Nepal, featured works by Egyptian photographer Yasser Ala Mubarak and was held in coordination with the Nepali Embassy in Egypt. </p>\n<p>The exhibition aimed to promote cultural understanding and strengthen tourism ties between Nepal and Egypt.</p>', 'A photography exhibition reportedly opened in Cairo, Egypt, this week highlighting scenes from Nepal’s famous Pashupatinath Temple during Mahashivaratri.', '10', NULL, 72, '/storage/photos/1/images/6864cfc8c0a40.png', NULL, '/storage/photos/1/images/6864cfc8c0825.png', NULL, '0', NULL, '0', NULL, 'A photography exhibition reportedly opened in Cairo, Egypt, this week highlighting scenes from Nepal’s famous Pashupatinath Temple during Mahashivaratri.', 'Nepali culture showcased in Cairo through photography', NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-02T00:00', NULL, NULL, '2025-07-02 06:20:56', '2025-08-03 05:24:46'),
(86, '', 6, NULL, '175143760374838348', 'Nepal showcased as a destination of nature, culture, and spirituality in Osaka', 'nepal-showcased-as-a-destination-of-nature-culture-and-spirituality-in-osaka', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal\'s rich blend of natural beauty, cultural depth, and spiritual significance was on full display at the Nepal Destination Promotion Program held in Osaka, Japan, on June 30.</p>\n<p>Organized by the Nepal Tourism Board (NTB) in collaboration with the Embassy of Nepal in Tokyo, the event ran under the theme “Nepal: Unique Nature and Diverse Culture.”</p>\n<p>Targeting Japanese travel professionals, media, and cultural enthusiasts, the program aimed to deepen awareness of Nepal as a prime travel destination, with a special focus on Lumbini, the birthplace of Lord Buddha, and other heritage, adventure, and wellness attractions.</p>\n<p>Nepal’s Ambassador to Japan, Dr. Durga Bahadur Subedi, in his keynote remarks, highlighted the spiritual and cultural ties between Nepal and Japan. “Nepal offers Japanese travelers not just sightseeing, but a deeply immersive and transformative experience,” he noted, emphasizing the importance of strengthening bilateral tourism partnerships.</p>\n<p>NTB Senior Manager Bimal Kadel showcased Nepal’s adventure trekking routes, sacred Buddhist sites, and diverse landscape, from the Himalayas to the Tera, as ideal for the Japanese market. He underscored Nepal’s positioning as a destination where “adventure meets inner peace.”</p>\n<p>The event featured reflections from notable Japanese guests, including mountaineer Masakazu Okada, trekker Kaoru Inaba, author Akira Tanatani, and photographer Satoshi Tokui, who all shared personal stories and experiences in Nepal.</p>\n<p>A traditional flute performance, Nepali folk dances, and a musical set by singer Ananda Karki added a festive cultural touch to the evening. The event was moderated by Jigyan Kumar Thapa.</p>\n<p>According to NTB, the Osaka event served as a strategic initiative to promote Nepal’s tourism offerings in Japan and foster deeper cultural and travel ties between the two countries.</p>', 'Nepal\'s rich blend of natural beauty, cultural depth, and spiritual significance was on full display at the Nepal Destination Promotion Program held in Osaka, Japan, on June 30.', '3', NULL, 73, '/storage/photos/1/images/6864d1235320b.jpeg', NULL, '/storage/photos/1/images/6864d12352f6b.jpeg', 'Photo Courtesy: Nepal Tourism Board', '0', NULL, '0', NULL, 'Nepal\'s rich blend of natural beauty, cultural depth, and spiritual significance was on full display at the Nepal Destination Promotion Program held in Osaka, Japan, on June 30.', 'Nepal showcased as a destination of nature, culture, and spirituality in Osaka', NULL, NULL, '1', '1', 8, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-02T00:00', NULL, NULL, '2025-07-02 06:26:43', '2025-08-03 05:24:46'),
(87, '', 6, NULL, '175144312980118960', '12 years on, EU blacklist on Nepal aviation remains', '12-years-on-eu-blacklist-on-nepal-aviation-remains', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal’s aviation sector continues to face restrictions in Europe as the European Commission (EC) has once again extended its ban on all Nepali airlines from operating in EU airspace—a prohibition now in place for 12 consecutive years since 2013.</p>\n<p>The latest update, published in the EU Safety List on June 3, 2025, by the European Union Aviation Safety Agency (EASA), cites continuing safety concerns and lack of progress in Nepal’s civil aviation regulatory framework as the main reasons behind the prolonged ban. All air carriers certified by the Civil Aviation Authority of Nepal (CAAN) remain barred from entering the 28-nation bloc.</p>\n<p>Despite the International Civil Aviation Organization (ICAO) lifting its safety-related ban on Nepali airlines back in July 2017, the EU has maintained its position. The EC continues to demand structural reforms, including the separation of CAAN’s regulatory and operational functions.</p>\n<p>The blacklist affects both scheduled and non-scheduled flights, including any potential charter or repatriation flights to Europe. The ban applies to major Nepali airlines such as Nepal Airlines, Buddha Air, Himalaya Airlines, Yeti Airlines, Tara Air, and Shree Airlines, as well as multiple helicopter operators. Only wet-leased aircraft from non-banned countries are permitted to operate EU-bound flights under Nepali airline branding.</p>\n<p>This prolonged restriction has significantly hindered Nepal’s tourism sector, particularly in tapping into the lucrative European market. The inability to operate direct flights has not only reduced air connectivity and convenience for European travellers but also discouraged potential tourism partnerships and investments from the region.</p>\n<p>Industry observers and tourism stakeholders argue that improved regulatory compliance, strengthened safety oversight, and political will are essential to unlocking Nepal’s aviation potential and enhancing its global tourism appeal.</p>\n<p>Until reforms are implemented and oversight credibility is restored, Nepali airlines will remain grounded from the EU skies—an issue with growing implications for Visit Nepal campaigns and tourism revival efforts post-pandemic.</p>', 'Nepal’s aviation sector continues to face restrictions in Europe as the European Commission (EC) has once again extended its ban on all Nepali airlines from operating in EU airspace—a prohibition now in place for 12 consecutive years since 2013.', '4', NULL, 74, '/storage/photos/1/images/6864e6b9d9e32.jpg', NULL, '/storage/photos/1/images/6864e6b9d9368.jpg', 'Photo Courtesy: European Union', '0', NULL, '0', NULL, 'Nepal’s aviation sector continues to face restrictions in Europe as the European Commission (EC) has once again extended its ban on all Nepali airlines from operating in EU airspace—a prohibition now in place for 12 consecutive years since 2013.', '12 years on, EU blacklist on Nepal aviation remains', NULL, NULL, '1', '1', 26, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-04T00:00', NULL, NULL, '2025-07-02 07:58:49', '2025-08-03 05:24:46'),
(88, '', 6, NULL, '175144351361681554', 'Renewable Materials Conference 2025 to host twelve expert workshops on sustainability and innovation', 'renewable-materials-conference-2025-to-host-twelve-expert-workshops-on-sustainability-and-innovation', NULL, NULL, '<p><strong>KATHMANDU: </strong>The upcoming Renewable Materials Conference 2025, scheduled from September 22–24 in Siegburg/Cologne, Germany, is set to bring global industry leaders, researchers, and policymakers together to explore cutting-edge solutions for replacing fossil-based materials with sustainable alternatives. </p>\n<p>Organized by nova-Institute, the event will feature over 75 expert presentations, 20 panel discussions, and a dynamic exhibition, with a strong focus on interactive learning.</p>\n<p>A key highlight this year is a series of twelve in-depth expert workshops, providing hands-on insights into renewable material technologies, policy frameworks, and practical business models. These workshops run parallel to the main sessions, allowing attendees to engage with both.</p>\n<p>Workshop themes include:</p>\n<ul>\n<li>CO₂ to Business Models with Holcim</li>\n<li>Recycling Innovation by Finnish firm Syklo</li>\n<li>Start-up Business Planning by nova-Institute</li>\n<li>Air2Chem project transforming air into chemicals</li>\n<li>Biodegradability &amp; Circular Economy led by BASF and HYDRA</li>\n<li>AI in Polymer Design by TNO</li>\n<li>Policy for Renewable Carbon Transition with global policy experts</li>\n</ul>\n<p>The conference also includes the prestigious “Renewable Material of the Year 2025” award, a platform to showcase breakthrough innovations like biosynthetic polyamides and advanced lignin-based materials.</p>\n<p>More than 500 international delegates are expected to attend. Participants registering before August 17 can avail a 10% early bird discount.</p>\n<p>For tourism and business professionals interested in green innovation and sustainability trends, the Renewable Materials Conference offers a rich networking and learning opportunity.</p>', 'The upcoming Renewable Materials Conference 2025, scheduled from September 22–24 in Siegburg/Cologne, Germany, is set to bring global industry leaders, researchers, and policymakers together to explore cutting-edge solutions for replacing fossil-based materials with sustainable alternatives.', '9', NULL, 75, '/storage/photos/1/images/6864e83963a92.png', NULL, '/storage/photos/1/images/6864e839638c8.png', NULL, '0', NULL, '0', NULL, 'The upcoming Renewable Materials Conference 2025, scheduled from September 22–24 in Siegburg/Cologne, Germany, is set to bring global industry leaders, researchers, and policymakers together to explore cutting-edge solutions for replacing fossil-based materials with sustainable alternatives.', 'Renewable Materials Conference 2025 to host twelve expert workshops on sustainability and innovation', NULL, NULL, '1', '1', 13, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-02T00:00', NULL, NULL, '2025-07-02 08:05:13', '2025-08-03 05:24:46'),
(89, '', 6, NULL, '175145357969508653', 'From sand mountains to world records: The unstoppable rise of Dinesh Sunar', 'from-sand-mountains-to-world-records-the-unstoppable-rise-of-dinesh-sunar', 'A Small Village Boy\'s Big Dream to Develop and Recognize Parkour Globally', NULL, '<p>Growing up in a remote community, Dinesh Sunar\'s childhood was marked by endless hours of playtime in the sand mountains, by the river, and near the lake. But amidst the fun, he was driven to perfect his craft - parkour. Despite criticism and discouragement from those around him, who deemed his passion a waste of time, Sunar persevered.</p>\n<p>His hard work paid off when he began performing at state shows, earning accolades and recognition from crowds and famous Nepali actresses alike. As he continued to showcase his talents, he motivated others and made lifelong friends. His big break came when he caught the attention of the Armed Police Force\'s chief, Sanat Kumar Basnet, who offered him a job as a gymnastics player.</p>\n<p><img src=\"/storage/photos/1/WhatsApp%20Image%202025-07-02%20at%2016.21.11%20(2).jpeg\" alt=\"\" width=\"923\" height=\"960\"></p>\n<p>But Sunar\'s journey didn\'t stop there. In 2012, he discovered parkour videos and was captivated. Through dedication and self-learning, he mastered the sport. He drew inspiration from Guinness World Records and set his sights on achieving a record of his own. In 2017, he made history with 18 twisting backflips off a wall in one minute.</p>\n<p>Despite naysayers who doubted his abilities, Sunar proved them wrong, earning certification and a sense of pride and accomplishment. His remarkable story serves as a testament to the power of determination, hard work, and passion. From humble beginnings to world records, Sunar\'s journey is an inspiration to anyone chasing their dreams.</p>\n<p><img src=\"/storage/photos/1/WhatsApp%20Image%202025-07-02%20at%2016.21.11.jpeg\" alt=\"\" width=\"1200\" height=\"1200\">We had the opportunity to sit down with Dinesh and ask him about his journey, his inspirations, and his advice for aspiring parkour athletes.</p>\n<p><strong>A Journey of Perseverance and Passion</strong></p>\n<p>As I reflect on my career, I\'m reminded of the countless hours I spent honing my craft in the sand mountains, by the river, and near the lake. Despite criticism from the community, who deemed me a waste of time and likened me to a monkey, I persisted. My hard work paid off when I performed at state shows, earning titles and accolades from renowned Nepali actresses.</p>\n<p>School talent shows and stunts helped me forge lasting friendships and fueled my passion. The Armed Police Force\'s chief, Sanat Kumar Basnet, took notice of my talent, offering me a job as a gymnastics player. This opportunity energized me, but it wasn\'t until I discovered parkour in 2012 that I found my true calling.</p>\n<p>Through dedication and self-learning, I mastered parkour, driven by Guinness World Records videos. In 2014, I set my sights on breaking a record, and in 2017, I achieved it – 18 twisting backflips off a wall in one minute. The doubters and naysayers only fueled my fire.</p>\n<p><strong><img src=\"/storage/photos/1/WhatsApp%20Image%202025-07-02%20at%2016.21.11%20(1).jpeg\" alt=\"\" width=\"1200\" height=\"1200\"></strong></p>\n<p><strong>A Cause Close to My Heart</strong></p>\n<p>My journey highlights the need for a parkour academy in Nepal, providing a safe space for training and growth. I\'m passionate about establishing such an institution, ensuring future generations have the support and resources I lacked. This initiative drives me forward, and I hope to inspire others to join me in making it a reality.</p>\n<p>Sunar\'s journey began in Khotang, where he grew up with a passion for parkour. He moved to Kathmandu and joined the APF sports team, balancing his athletic career with his parkour pursuits. Through dedication and perseverance, he earned multiple Guinness World Records, both in Nepal and the USA.</p>\n<p>Sunar\'s ultimate goal is to inspire the world with his story, highlighting the importance of parkour in Nepal and globally. He hopes to share his journey on Netflix and eventually establish a parkour academy in Nepal. Additionally, he aims to foster relations between the USA and Nepal through parkour, promoting cultural exchange and understanding.</p>\n<p>With unwavering determination, Sunar continues to push boundaries, striving for peace of mind and an uncertain but exciting destination. His remarkable story serves as a testament to the power of hard work, sacrifice, and penance.</p>\n<p><strong><img src=\"/storage/photos/1/WhatsApp%20Image%202025-07-02%20at%2016.21.10%20(1).jpeg\" alt=\"\" width=\"1200\" height=\"1200\"></strong></p>\n<p><strong>Looking Ahead</strong></p>\n<p>As I gaze into the future, I envision a world where parkour flourishes in the USA, and its awareness grows exponentially. My 22-year journey, from a small village in Khotang to the global stage, has been marked by perseverance and determination. Despite facing numerous challenges, I\'ve risen to become a Guinness World Record holder multiple times, with a relentless drive to continue pushing boundaries.</p>\n<p><strong>Inspiring the World</strong></p>\n<p>Through my work, I aim to inspire others by sharing a glimpse of my struggles, sacrifices, and dedication. I hope to educate people about the significance of parkour, both in Nepal and globally. My aspirations include collaborating with Netflix, establishing a parkour academy in Nepal, and fostering strong ties between the USA and Nepal through parkour.</p>\n<p><strong>Gratitude</strong></p>\n<p>I extend my heartfelt gratitude to the World Free Running Parkour Federation for providing me a platform in the USA and believing in my potential. I also thank the government of Akron, Ohio, and the local authorities for their encouragement and support during my world record journey. Additionally, I\'m grateful to my family in Akron, the Nepali-speaking Bhutanese community, Sunshine Taekwondo families in Ohio, my family in Orlando, NRNA New York chapter , Gpk foundation, Assembly members of New York State Stevn Raga , City Council man Shekar Krishan, Jeniffer rajkumar assembly member of New York states and NASOO network for their unwavering support and assistance. Lastly, I thank everyone for their kindness and support, which has fueled my journey thus far.</p>', 'Growing up in a remote community, Dinesh Sunar\'s childhood was marked by endless hours of playtime in the sand mountains, by the river, and near the lake. But amidst the fun, he was driven to perfect his craft - parkour. Despite criticism and discouragement from those around him, who deemed his passion a waste of time, Sunar persevered.', '10', NULL, 76, '/storage/photos/1/images/686513319db6d.jpeg', NULL, '/storage/photos/1/images/686513319d8ed.jpeg', NULL, '0', NULL, '0', NULL, 'Growing up in a remote community, Dinesh Sunar\'s childhood was marked by endless hours of playtime in the sand mountains, by the river, and near the lake. But amidst the fun, he was driven to perfect his craft - parkour. Despite criticism and discouragement from those around him, who deemed his passion a waste of time, Sunar persevered.', NULL, NULL, NULL, '1', '1', 861, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-02T00:00', NULL, NULL, '2025-07-02 10:52:59', '2025-08-03 05:24:46'),
(90, '', 6, NULL, '175153683263283933', 'NTB briefs lawmakers on tourism sector challenges and roadmap', 'ntb-briefs-lawmakers-on-tourism-sector-challenges-and-roadmap', 'Board outlines revenue targets, infrastructure needs, and strategic reforms to boost tourism', NULL, '<p><strong>KATHMANDU: </strong>The Nepal Tourism Board (NTB) has presented a detailed briefing to the International Relations and Tourism Committee of the House of Representatives, outlining sectoral progress, challenges, and strategic plans to enhance tourism growth.</p>\n<p>At the meeting held at Singha Durbar, NTB CEO Deepak Raj Joshi reported that the board generated Rs 933.5 million in revenue in the current fiscal year 2081/82 (2024/25) and has set a target of Rs 1.32 billion for 2082/83 (2025/26).</p>\n<p>Highlighting promotional efforts, Joshi noted Nepal’s participation in 25 international tourism fairs across key markets and the organization of 15 destination promotion events in partnership with Nepali embassies. Over 333 Nepali businesses joined these events.</p>\n<p>NTB’s domestic programs included the \"45 Destination Standardization Program,\" various hospitality and adventure tourism training sessions, and local events such as food and cultural festivals. A special campaign also targeted Indian tourists during the Kumbh Mela, the NTB said.</p>\n<p>However, Joshi cited persistent hurdles in infrastructure, workforce, health and safety, seasonal dependence, and policy gaps. “We must closely monitor global competition and evolving tourist behavior,” he said, stressing the need to rebrand Nepal as a top experiential destination.</p>\n<p>NTB’s strategic goals include:</p>\n<ul>\n<li>Tapping new Asian markets while retaining traditional ones</li>\n<li>Improving digital capacity and tourism products</li>\n<li>Promoting quality investment</li>\n<li>Strengthening provincial tourism and resilience</li>\n<li>Expanding sustainable, inclusive infrastructure</li>\n</ul>\n<p>Key infrastructure priorities include upgrading roads like Kathmandu–Pokhara and Narayanghat–Butwal, and better utilizing international airports in Bhairahawa and Pokhara.</p>\n<p>NTB aims to attract 2.5 million tourists annually, create 1.4 million jobs, and generate Rs 250 billion in tourism revenue in the coming years.</p>\n<p>Tourism Minister Badri Prasad Pandey lauded NTB’s efforts and emphasized ongoing policy and structural reforms. Committee members, including Chair Rajkishor Yadav, pledged support for easing procurement regulations, boosting infrastructure, and facilitating road and air connectivity.</p>', 'The Nepal Tourism Board (NTB) has presented a detailed briefing to the International Relations and Tourism Committee of the House of Representatives, outlining sectoral progress, challenges, and strategic plans to enhance tourism growth.', '3', NULL, 77, '/storage/photos/1/images/686654c048e68.jpeg', NULL, '/storage/photos/1/images/686654c048620.jpeg', 'Photo Courtesy: Nepal Tourism Board', '0', NULL, '0', NULL, 'The Nepal Tourism Board (NTB) has presented a detailed briefing to the International Relations and Tourism Committee of the House of Representatives, outlining sectoral progress, challenges, and strategic plans to enhance tourism growth.', 'NTB briefs lawmakers on tourism sector challenges and roadmap', NULL, NULL, '1', '1', 6, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-03T00:00', NULL, NULL, '2025-07-03 10:00:32', '2025-08-03 05:24:46'),
(91, '', 6, NULL, '175154617354573281', 'Nepal issues new guidelines for bungee jumping', 'nepal-issues-new-guidelines-for-bungee-jumping', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Government of Nepal has officially implemented the \"Adventure Sport Bungee Operation Standards, 2078,\" introducing a comprehensive set of rules aimed at enhancing safety, standardizing operations, and regulating costs for the popular adventure sport. The new regulations, issued by the Department of Tourism, apply to all bungee operators across the country and are now in effect.</p>\n<p>The primary goal of the new standards is to make bungee jumping more systematic, risk-free, and reliable for the thousands of tourists and locals who participate each year. Existing operators have been given a three-month grace period to comply with all provisions, while new companies must adhere to them immediately.</p>\n<p><strong>Key highlights of the new regulations include:</strong></p>\n<p><strong>Stringent safety and health protocols:</strong></p>\n<p><strong>Age and weight limits: </strong>Jumpers must be between 16 and 70 years of age and have a body weight between 40 kg and 130 kg.</p>\n<p><strong>Mandatory health screening:</strong> Operators are now required to conduct pre-jump health checks. Individuals with conditions such as heart disease, high blood pressure, epilepsy, or who are pregnant are prohibited from jumping.</p>\n<p><strong>Qualified jump masters: </strong>All sites must employ licensed jump masters with a minimum of five years of experience and international-level training.</p>\n<p><strong>Equipment standards: </strong>Bungee cords must be of international quality and are to be retired after 500-700 jumps or within six months, whichever comes first. All equipment, including harnesses and ropes, must be stored in temperature-controlled environments.</p>\n<p><strong>New operational and financial requirements for companies:</strong></p>\n<p><strong>Licensing and bank guarantee: </strong>To operate, companies must register with the Department of Tourism and submit a bank guarantee of NPR 10 lakh (1,000,000).</p>\n<p><strong>Site exclusivity: </strong>To prevent overcrowding and ensure site viability, a minimum distance of 20 kilometers is now required between any two bungee operations.</p>\n<p><strong>Environmentala ssessment</strong>: Before a license is granted, companies must submit an Initial Environmental Examination (IEE) to a government-appointed committee.</p>\n<p><strong>Standardized pricing and consumer benefits:</strong></p>\n<p><strong>Price cap: </strong>The maximum price for a single bungee jump has been capped at NPR 6,000 to ensure price transparency and uniformity.</p>\n<p><strong>Discounts for repeat jumps:</strong> In a move to reward enthusiasts, operators must offer a 50% discount for a second jump on the same day and a 60% discount for a third. A fourth jump on the same day will be free of charge.</p>\n<p>These standards aim to bolster Nepal\'s reputation as a premier destination for adventure tourism by ensuring that safety and quality are paramount. The Department of Tourism will be responsible for the final interpretation and enforcement of these rules, with provisions for future amendments as needed.</p>\n<p>The implementation of these standards marks a significant step in strengthening Nepal’s reputation as a global hub for adventure tourism while prioritizing visitor safety and sustainable practices.</p>', 'The Government of Nepal has officially implemented the \"Adventure Sport Bungee Operation Standards, 2078,\" introducing a comprehensive set of rules aimed at enhancing safety, standardizing operations, and regulating costs for the popular adventure sport. T', '3,6', NULL, 78, '/storage/photos/1/images/6866793db8cbe.jpg', 'Photo Courtesy: thelastresort', '/storage/photos/1/images/6866793db8a38.jpg', 'Photo Courtesy: thelastresort', '0', NULL, '0', NULL, 'The Government of Nepal has officially implemented the \"Adventure Sport Bungee Operation Standards, 2078,\" introducing a comprehensive set of rules aimed at enhancing safety, standardizing operations, and regulating costs for the popular adventure sport. T', 'Nepal issues new guidelines for bungee jumping', NULL, NULL, '1', '1', 28, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-03T00:00', NULL, NULL, '2025-07-03 12:36:13', '2025-08-03 05:24:46'),
(92, '', 6, NULL, '175162130045377577', 'Switzerland backs sustainable rural tourism development in Serbia', 'switzerland-backs-sustainable-rural-tourism-development-in-serbia', NULL, NULL, '<p><strong>KATHMANDU: </strong>Switzerland is supporting the promotion of sustainable rural tourism in Serbia through innovative green projects that integrate environmental protection, circular economy, and renewable energy. One of the most notable examples is the \"Gralo\" estate in Divci, near Valjevo, Serbia\'s first circular rural tourism and agricultural property.</p>\n<p>During a recent visit to Gralo, dignitaries including the Swiss Ambassador to Serbia, Anne Lugon-Moulin, Serbia’s Minister of Environmental Protection Sara Pavkov, UNDP Resident Representative Yakup Beris, and EU Delegation official Antoine Avignon, observed firsthand the successful implementation of eco-friendly practices made possible through Swiss financial support under the “EU for the Green Agenda in Serbia” project.</p>\n<p><strong>Eco-Innovation in Action</strong><br>With Swiss funding, Gralo has installed a wastewater treatment facility capable of purifying over 3 million liters of wastewater annually. The treated water is reused for irrigating green areas and energy willow plantations, the latter serving as a renewable source for pellet heating—significantly reducing freshwater use and greenhouse gas emissions.</p>\n<p>The estate also practices sustainable farming, raising over 100 sheep. The manure is converted into compost, replacing chemical fertilizers and contributing to soil health and lower methane emissions.</p>\n<p>“This project clearly demonstrates how wastewater, biomass, and renewable energy can be integrated to reduce environmental impact. Gralo shows that sustainable development is not only necessary but also inspiring,” said Ambassador Lugon-Moulin. Switzerland has funded 31 such green solutions in Serbia with over USD 2.1 million so far.</p>\n<p><strong>Circular Economy in Practice</strong><br>Serbia’s Minister Pavkov praised Gralo for fully embodying the principles of a circular economy and emphasized the importance of replicating such models nationwide. “This green household shows how development and environmental protection can go hand in hand,” she said.</p>\n<p>Yakup Beris of UNDP highlighted the rising threat of drought in Serbia and its impact on agriculture and rural livelihoods. He called on businesses to follow Gralo’s example, noting that “UNDP, with its partners, will continue to support green innovations to drive Serbia’s transition.”</p>\n<p>EU Delegation official Antoine Avignon reiterated the EU’s commitment to Serbia’s green transition, citing support for businesses to decarbonize, improve circularity, and protect biodiversity as central goals.</p>\n<p><strong>Green Agenda for Serbia</strong><br>The Gralo initiative is one of 89 green solutions supported under the “EU for Green Agenda in Serbia,” a comprehensive project implemented by UNDP with support from the EU, Switzerland, Sweden, Serbia, and the European Investment Bank (EIB). The initiative aims to accelerate Serbia’s shift toward a sustainable, low-carbon economy through technical, financial, and policy assistance.</p>', 'Switzerland is supporting the promotion of sustainable rural tourism in Serbia through innovative green projects that integrate environmental protection, circular economy, and renewable energy.', '10', NULL, 79, '/storage/photos/1/images/68679f1d0973c.png', 'Photo: Jakov Simović via UNDP Geneva', '/storage/photos/1/images/68679f1d085e0.png', 'Photo: Jakov Simović via UNDP Geneva', '0', NULL, '0', NULL, 'Switzerland is supporting the promotion of sustainable rural tourism in Serbia through innovative green projects that integrate environmental protection, circular economy, and renewable energy.', 'Switzerland backs sustainable rural tourism development in Serbia', NULL, NULL, '1', '1', 10, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-04T00:00', NULL, NULL, '2025-07-04 09:28:20', '2025-08-03 05:24:46'),
(93, '', 6, NULL, '175162246661881551', 'Tourism to hit $16 trillion by 2034; Report calls for smarter, sustainable growth', 'tourism-to-hit-16-trillion-by-2034-report-calls-for-smarter-sustainable-growth', NULL, NULL, '<p><strong>KATHMANDU:</strong>Despite growing backlash in popular destinations, the global tourism sector is projected to reach $16 trillion in GDP contribution by 2034, according to a new World Economic Forum report titled \"Travel and Tourism at a Turning Point: Principles for Transformative Growth.\"</p>\n<p>The report, published in collaboration with consulting firm Kearney, urges destinations to adopt more sustainable and inclusive strategies that benefit both communities and visitors, rather than curbing tourism altogether.</p>\n<p><strong>Growing Pressures, New Opportunities</strong><br>Mass protests in European cities like Barcelona and Venice, triggered by over-tourism, rising living costs, and environmental degradation, reflect rising tensions between residents and tourists. In response, some destinations have introduced entry fees or restricted access to iconic landmarks.</p>\n<p>Yet many under-visited areas stand to benefit from more balanced visitor distribution. The report highlights that while tourism supported 1 in 10 jobs globally in 2024, its long-term viability depends on managing environmental, social, and infrastructure impacts effectively.</p>\n<p>“Tourism is not the problem,” the report notes. “Poor management is.” Solutions lie in redistributing tourism flows, expanding offbeat experiences, and linking tourism with local development.</p>\n<p><strong>Global Case Studies in Sustainable Tourism</strong><br>The report highlights successful models worldwide:</p>\n<ul>\n<li><strong>Rwanda: </strong>Once conflict-ridden, the country has made tourism a pillar of growth, contributing 10% to its GDP. It diversified beyond gorilla tourism by investing in MICE (Meetings, Incentives, Conferences, and Exhibitions), which generated $84.8 million in 2024 through 115 high-profile events.</li>\n<li><strong>Mexico:</strong> In Barrancas del Cobre, the Indigenous Rarámuri people were historically excluded from tourism. Now, through the Experiencias Rarámuri initiative, they offer cultural experiences and nature adventures while reinvesting revenues into education, healthcare, and employment for 100+ families.</li>\n<li><strong>USA – Atlanta: </strong>The Mercedes-Benz Stadium project integrated community feedback to avoid displacement and resentment. Over 700 residents were trained, and more than 150 found employment in tourism-related roles.</li>\n<li><strong>USA – San Diego: </strong>Post-pandemic, the Tourism Accelerator programme supported 30 small, diverse businesses with marketing and PR training. Most participants reported revenue growth and job creation.</li>\n</ul>\n<p><strong>A Call for Smarter Growth</strong><br>As visitor-to-resident ratios rise, particularly in tourism hotspots, the report stresses the need to engage local communities, diversify experiences, and support small enterprises. Destinations must also align tourism with broader sustainability goals, including circular economy practices, environmental protection, and inclusive policy frameworks.</p>\n<p>The World Economic Forum’s report concludes that tourism’s growth offers not just economic potential but an opportunity to solve critical challenges if managed with foresight and equity.</p>', 'Despite growing backlash in popular destinations, the global tourism sector is projected to reach $16 trillion in GDP contribution by 2034, according to a new World Economic Forum report titled \"Travel and Tourism at a Turning Point: Principles for Transformative Growth.\"', '10', NULL, 80, '/storage/photos/1/images/6867a342d87b0.JPG', 'Mardi Trek. Photo Courtesy: Seven Summit Treks', '/storage/photos/1/images/6867a342d82d7.JPG', 'Mardi Trek. Photo Courtesy: Seven Summit Treks', '0', NULL, '0', NULL, 'Despite growing backlash in popular destinations, the global tourism sector is projected to reach $16 trillion in GDP contribution by 2034, according to a new World Economic Forum report titled \"Travel and Tourism at a Turning Point: Principles for Transformative Growth.\"', 'Tourism to hit $16 trillion by 2034; Report calls for smarter, sustainable growth', NULL, NULL, '1', '1', 17, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-04T00:00', NULL, NULL, '2025-07-04 09:47:46', '2025-08-03 05:24:46'),
(94, '', 6, NULL, '175162274268362307', 'UNDP, NTB have launch tourism project to create jobs for local communities', 'undp-ntb-have-launch-tourism-project-to-create-jobs-for-local-communities', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal Tourism Board (NTB) and the United Nations Development Program (UNDP) have jointly launched a new project “Sustainable Tourism Project (STP)” to generate employment and livelihood opportunities for local communities through improving tourism facilities and services, skilling tourism workforce and promotion of tourist destination.  </p>\n<p>The US$ 5 million project to be co-funded by NTB and UNDP, with each contributing US $1.5 million, and an additional US$ 2 million to be jointly mobilized. NTB and UNDP signed an agreement  on Friday, March 21, 2025, to collaborate on the project.</p>\n<p>Deepak Raj Joshi, CEO of NTB, and Kyoko Yokosuka (Japan), Resident Representative, UNDP-Nepal, signed the agreement on behalf of their respective organizations. Building on the success of the Sustainable Tourism for Livelihood Recovery Project (STLRP), the STP aims to create 2,500 sustainable jobs and enhance the tourism-related skills for 5,000 people through construction and improvement of small tourism infrastructures in priority destinations,  and trekking trails, and strengthen Nepal’s tourism digitalization efforts to improve efficiency and accessibility.</p>\n<p>Deepak Raj Joshi, CEO of NTB appreciated the support and partnership with UNDP and reiterated that this new project not only enhances the tourism experience in Nepal but also empowers local communities through employment and entrepreneurial opportunities. “By improving trekking facilities and strengthening local capacities, we are not only increasing visitor satisfaction but also positioning Nepal as a resilient, world-class tourism destination. This initiative aligns with our vision of a more inclusive and resilient tourism industry that benefits both the environment and the people of Nepal,” he added.</p>\n<p>Similarly, Kyoko Yokosuka, UNDP Resident Representative in Nepal, expressed optimism about the collaboration: “UNDP is proud to support Nepal in transforming its tourism sector. This project represents a strong commitment to building a resilient and environmentally sustainable tourism sector that benefits local communities, strengthens Nepal’s economic potential, and contributes to Nepal’s long-term development.”</p>\n<p>The three-year project (2025-2028) to be implemented through NTB envisions to support Nepal Government’s vision to establish Nepal as a world-class tourism destination by fostering inclusive, resilient, and sustainable development. It is aligned with Nepal’s 16th Plan, the Sustainable Development Goals (SDGs), and the envisioned priority of Nepal Tourism Decade (2023-2032)—which aims to increase the yearly tourist influx to 3.5 million by 2032 and make Nepal a more attractive and sustainable destination for travelers worldwide.</p>\n<p>By forging strategic partnerships with local stakeholders, government agencies, and the private sector and leveraging Nepal’s natural and cultural assets, by investing in infrastructure development, workforce capacity-building, and digital innovation, and by improving tourism services and facilities, the project aims to increase visitor satisfaction, encouraging longer stays, and boosting spending, and ultimately contribute to Nepal’s overall economy.</p>\n<p>The project comes after the success of the earlier Sustainable Tourism for Livelihood Recovery Project (STLRP) between NTB and UNDP, which started earlier in December 2020 to revive Nepal’s tourism sector hard-hit by the COVID pandemic. The programme created 1,600 jobs through construction and improvement of small tourism infrastructures and renovation of cultural heritage sites in selected tourist hotspots, including the Everest and Annapurna regions.</p>', 'Nepal Tourism Board (NTB) and the United Nations Development Program (UNDP) have jointly launched a new project “Sustainable Tourism Project (STP)” to generate employment and livelihood opportunities for local communities through improving tourism facilities and services, skilling tourism workforce and promotion of tourist destination.', '3', NULL, 81, '/storage/photos/1/images/6867a456eabaf.jpeg', 'Photo: UNDP Nepal/ Suraj Shakya', '/storage/photos/1/images/6867a456ea6bc.jpeg', 'Photo: UNDP Nepal/ Suraj Shakya', '0', NULL, '0', NULL, 'Nepal Tourism Board (NTB) and the United Nations Development Program (UNDP) have jointly launched a new project “Sustainable Tourism Project (STP)” to generate employment and livelihood opportunities for local communities through improving tourism facilities and services, skilling tourism workforce and promotion of tourist destination.', 'UNDP, NTB have launch tourism project to create jobs for local communities', NULL, NULL, '1', '1', 10, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-24T00:00', NULL, NULL, '2025-07-04 09:52:22', '2025-08-03 05:24:46');
INSERT INTO `cl_news` (`id`, `author`, `content_writer`, `template`, `uri`, `news_title`, `slug`, `sub_title`, `supporting_title`, `news_content`, `news_excerpt`, `news_type`, `news_category`, `ordering`, `news_banner`, `banner_caption`, `news_thumbnail`, `thumbnail_caption`, `thumbnail_status`, `news_video`, `video_status`, `meta_keyword`, `meta_description`, `meta_title`, `rough`, `custom_link`, `status`, `published`, `visiter`, `is_specialnews`, `is_headline`, `is_breaking_news`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `lang`, `date`, `hour`, `minute`, `created_at`, `updated_at`) VALUES
(95, '', 6, NULL, '17516264989799295', 'Parliamentarians push for swift passage of bills to split CAAN', 'parliamentarians-push-for-swift-passage-of-bills-to-split-caan', NULL, NULL, '<p><strong><em>KATHMANDU: </em></strong>Members of the International Relations and Tourism Committee of the House of Representatives have called on the government to expedite the passage of two long-pending bills aimed at splitting the Civil Aviation Authority of Nepal (CAAN) into separate regulatory and service-providing entities.</p>\n<p>During a committee meeting held Friday at Singha Durbar, members urged immediate advancement of the Nepal Civil Aviation Authority Bill and the Nepal Air Service Authority Bill, 2081, emphasizing that the delay is unjustified given the government\'s prior decision to restructure CAAN.</p>\n<p>Committee members argued that combining the roles of regulator and service provider within CAAN creates a conflict of interest, undermining both safety oversight and service delivery. “When the same entity is both judge and operator, neither function is performed effectively,” said one MP.</p>\n<p>The lawmakers highlighted that the failure to separate CAAN has been a key reason for the European Union\'s continued ban on Nepali airlines, which has remained in place since 2013. Despite the International Civil Aviation Organization (ICAO) lifting its safety-related ban in 2017, the European Commission has maintained restrictions, citing weak regulatory reforms and unresolved safety concerns.</p>\n<p>The failure to separate CAAN has been a key reason for the European Union\'s continued ban on Nepali airlines, which has remained in place since 2013. Despite the International Civil Aviation Organization (ICAO) lifting its safety-related ban in 2017, the European Commission has maintained restrictions, citing weak regulatory reforms and unresolved safety concerns.</p>\n<p>Some MPs suggested that if the bills cannot be passed through regular legislative procedures, the government should consider introducing them as ordinances to ensure timely implementation. “There’s no reason to delay further,” said a committee member. “The government has already committed to the split—what remains is execution.”</p>\n<p>Responding to the concerns, Minister for Culture, Tourism and Civil Aviation Badri Prasad Pandey agreed that passing the bills is an urgent national priority. He emphasized that the legislation has been prepared in consultation with relevant stakeholders and experts, and is aligned with international aviation standards recommended by the International Civil Aviation Organization (ICAO).</p>\n<p>The time to act is now, said Minister Pandey. while adding that these reforms are not only essential for international credibility but also for the safety of Nepali skies.</p>\n<p>The committee has scheduled its next meeting for Sunday to continue deliberations on the critical aviation reforms.</p>', 'Members of the International Relations and Tourism Committee of the House of Representatives have called on the government to expedite the passage of two long-pending bills aimed at splitting the Civil Aviation Authority of Nepal (CAAN) into separate regulatory and service-providing entities.', '4', NULL, 82, '/storage/photos/1/images/6867b3022178b.jpg', 'Photo: Ness', '/storage/photos/1/images/6867b3022143b.jpg', 'Photo: Ness', '0', NULL, '0', NULL, 'Members of the International Relations and Tourism Committee of the House of Representatives have called on the government to expedite the passage of two long-pending bills aimed at splitting the Civil Aviation Authority of Nepal (CAAN) into separate regulatory and service-providing entities.', 'Parliamentarians push for swift passage of bills to split CAAN', NULL, NULL, '1', '1', 14, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-04T00:00', NULL, NULL, '2025-07-04 10:54:58', '2025-08-03 05:24:46'),
(96, 'Emili Kolk', 6, NULL, '175162719574553974', 'Nepal: Tell me a story', 'nepal-tell-me-a-story', NULL, NULL, '<p>I spend my last night in Kathmandu at a small, dimly lit local establishment. There’s a vacant table next to the entrance. I sit down, order a thukpa and a glass of milk tea, and slowly gaze around the room. A peculiar group of people stands out—hunched around an elderly foreign gentleman dressed in a shabby suit, with a pointed moustache and oval spectacles. The others listen to him intently, occasionally bursting into laughter. I lean in ever so slightly while I wait for my supper, and listen in on the conversation, learning that the man is a well-travelled writer, telling stories of his adventures here and abroad.</p>\n<p>Captivatingly, he recounts the freeriders on the Trans-Siberian railway, the elegant yet unkempt ladies of Paris, the jarringly strong cigars of Italy, and the endless grey of America. He speaks of the brute sauna traditions of Constantinople, as well as the long, cold, dark winters of a faraway place he returns to for writing. I am enchanted as he paints such vivid pictures with mere words, enthralling the whole crowd.</p>\n<p>As the night progresses, one by one, people begin to leave. Finally, the gentleman stands up, gathers his hat and belongings, and prepares to be on his way. I stop him with a gentle gesture, introduce myself, and ask if I may have a moment of his time—confessing to eavesdropping and thanking him for the incredible stories. I invite him to sit at my table, and so he does.</p>\n<p>After a long pause, as if not knowing where to begin, he tells me he has just arrived in Kathmandu. Upon hearing that it’s my last night, he asks me about the local life and customs, and all the practical ins and outs. He listens absently for a while, then suddenly stops me mid-sentence with a mysterious smile on his face, hunches over the table, lowers his voice, and asks slowly: “Yes, yes, but what is Nepal as <em>you</em> know it?”</p>\n<p>I pause, look into his earnest, childlike eyes and respond, “You wonder? I shall tell you a story then:”</p>\n<p> </p>\n<p>All the roads in Nepal are winding and take you to unexpected places. I find myself standing in a ditch in the midday heat by an overwhelmingly chaotic street, trying to catch the right bus. The sun is ablaze, a few rugged dogs stoically cross the road, while scooters, cars, bikes, people, goats, cows, and trucks roll by in a never-ending symphony of dust clouds and loud horns.</p>\n<p>A scooter approaches from behind, slows down, and I hear a voice from beneath the helmet: “Hello, madam, which country?” I can’t help but smile. Indeed—<em>which</em> country is this, where I find myself? So different from my own—mine being one of order, plans, efficiency, straight paved highways. Amid this chaos, wandering along this dirt road, I try to remember why I left the hotel in the first place and where I’m heading, trying not to get entangled in the low-hanging electrical wires. I glance behind me now and then to see if there’s another bus coming. Soon, I am to meet <em>Him</em>.</p>\n<p><em>Him</em>—a young man in his early twenties, swaying out of the open door of the bus, shouting out names of main stops along the route in a quick-paced, rhythmic, melodic manner. I think I catch the name of my destination and step forward, repeating what I thought I heard. He quickly tilts his head from one side to the other, slaps the body of the rusty old vehicle with an open palm—signaling the driver to stop—and I climb aboard. Two slaps, and the journey begins.</p>\n<p>The dark, playful eyes of the boy reflect my own thoughts—why should a bus ride mean dozing off on a straight, boring highway when the journey could be so much more? You’re welcome—step aboard a real theme park ride! I look around in vain for a seat. No problem! Let’s make one! Like a magician, he pulls out a wooden slab and places it on metal pins jutting out from beneath the driver’s seat. Voilà, a seating arrangement. Fold your legs beneath you, straighten your soon-to-be-aching back, and enjoy the ride. Your baggage has already been thrown somewhere in the back of the bus.</p>\n<p>Bright ribbons dangle from the ceiling, along with curtain drapes and tiny bells. The steering wheel is wrapped in neon yellow fabric with decorative strings, and the dashboard is filled with statues of numerous gods and flowers. After all, our safe arrival depends on them and them alone.</p>\n<p>Without a doubt, the heart and soul of the bus is the young conductor. With a stack of rupees in one hand, he announces ticket fares—improvised numbers—while waving at people outside to hop aboard, even though by any conventional standard, the bus is already full to the brim. But the more, the merrier! His additional duty is to keep spirits high by shouting funny remarks and blasting traditional-style radio hits at a volume so loud there’s little mental space left to worry about the steep canyons beside the narrow, disintegrating dirt road. No need to check the map—we’re not far yet! The average road speed is 20 km/h, taking 10 hours to cross 200 kilometers.</p>\n<p>Now and then, he glances at me in his cheerful manner, as if to say this is the best ride of my life.</p>\n<p> </p>\n<p>Life passes by at an extraordinarily slow pace. Brown clay sheds with tea kettles on gas burners. Old men sitting in front of huts playing cards. Women washing laundry. Children playing on gravel piles. Dried-up riverbeds. In addition to millions of potholes that slow us down, we stop every thirty meters to let someone off or pick someone up.</p>\n<p>By now, my legs have gone numb. I peer at my fellow travelers—some eating, a few dozing, others just staring out the window. Beautiful gold-embroidered saris, golden rings, and patterned headscarves sway in a stoic rhythm as we bounce along, tabla drums pounding from the stereo. No complaints, no groaning—why bother?</p>\n<p>After ten hours in a tumbling machine, one tends to forget one’s desires, wishes, even purpose. Suddenly, in the middle of nowhere, the bus jolts to a stop, the music dies down, and the cheerful conductor, now with a plump stack of money, concludes with a loud, simple: “Finish!” Everyone slowly disembarks. We’ve arrived at the end of the world.</p>\n<p>The conductor confirms my sentiment by throwing my dusty backpack onto my lap and shouting a cheerful, “Bye, good luck!” Indeed—luck is needed in this world, and the way to earn it is by being a good person.</p>\n<p> </p>\n<p>I walk down a dusty path that seems to lead into the middle of nowhere. The bus disappears in the distance. After some time, an elderly mountain-born woman emerges from around a bend. She’s dressed in traditional red, with a bright sky-blue scarf wrapped around her waist. A thick band across her forehead supports a massive basket of green branches. She walks steadily down the sharp slope.</p>\n<p>As our paths cross, she stops briefly, greets me with a “Namaste,” smiles, and looks deep into my eyes. And there, in the few seconds of our meeting, I <em>see</em> it—in her eyes.</p>\n<p>I see all the altars painted red, ribbons of orange marigolds draped across them.<br>A clock inlaid in the granite statuette of a dancing goddess with four arms.<br>The bright blue eyes of another old woman I never knew.<br>An eagle gliding with motionless wings.<br>The kingfisher—his ultramarine diamond—my only compass at dawn.<br>I see eyes, consoling.<br>A wrinkled hand with red and gold bangles pouring tea.<br>Another hand swiftly setting ginger and garlic on a stone pavement, candlelit.<br>Hands taking my money, and hands refusing it.<br>A sewing machine in a field and a thread of fuchsia pink.<br>Laundry drying on a stone wall, painted red by the setting sun.<br>A revolution in the heart of a man.<br>I see him—searching, breaking.<br>I see loneliness and where to find it.<br>The day repeated again and again.<br>The bravery of a young salt-seller girl and the cowardice of a fruit grocer.<br>I see footprints on burnt clay tiles that no longer exist.<br>The temple that no longer exists.<br>The home that no longer exists.<br>A shed on the edge of a ravine, called home.<br>The holy man who fooled the crowd and the one who looked away.<br>Pigeons and incense on the square, as far as the eye can see.<br>Thousands of butter lamps, each carrying a prayer.<br>Fingers turning a mala.<br>The shunning eyes.<br>The smoke of the deceased.<br>A lightning bolt, thunder shaking you to the core.<br>A banana leaf unfolding, a day at a time.<br>The highest peak and the stone that started it all.<br>The desire to leave.<br>The tears of those who did.<br>A morning where every living being rejoiced.<br>The darkened eyes of a thief.<br>The pile of unread scriptures.<br>The impatience of the drummer boy.<br>The clouds from above, and eyes beckoning me forward.<br>The familiar sky.<br>The moon smiling at me.<br>Arrivals and departures—mine, theirs—again and again.<br>Years with no meaning.<br>The setting sun I know so well.<br>A stone on the ground—and everything that followed.<br>The green leaves behind the dark hair of a woman.<br>Behind it, my own reflection—gone again, leaving only a warm breeze.<br>Then vapor.<br>As if nothing had ever been there.</p>\n<p> </p>\n<p>I take a breath and pause my monologue. I set down the glass of milk tea, and our eyes meet across the table.</p>\n<p>“In other words, you met… <em>real</em> culture,” he says with a friendly smirk, finishing his glass.</p>\n<p>Behind the curtain, the dogs have started their nightly ritual—a concerto of howling and barking that will likely last until dawn.</p>\n<p>“Exactly—and one of a kind!” I say with laughter, suddenly comforted by the thought of departure.</p>\n<p>No one ever tells <em>just</em> one story—we continue, translate, rewrite, repeat. We play with words and create a picture we can call our own. Every story told is a word for the thousands. My story is in safe hands now.</p>\n<p>We order another round of <em>chiya</em>, and I ask the gentleman to tell me how he first got here.</p>\n<p>“Yes,” he begins, with a twinkle in his eye. “I imagine you too, who can envy cranes and gypsies, understand me. The story goes as thus…”</p>\n<ul>\n<li>Emili Kolk, Estonia</li>\n</ul>', 'I spend my last night in Kathmandu at a small, dimly lit local establishment.', '6', NULL, 83, '/storage/photos/1/images/6867b5bb1fb4c.jpeg', 'Basantapur. Photo: Ness', '/storage/photos/1/images/6867b5bb1f622.jpeg', 'Basantapur. Photo: Ness', '0', NULL, '0', NULL, 'I spend my last night in Kathmandu at a small, dimly lit local establishment.', 'Nepal – Tell Me a Story', NULL, NULL, '1', '1', 18, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-04T00:00', NULL, NULL, '2025-07-04 11:06:35', '2025-08-03 05:24:46'),
(97, '', 6, NULL, '175162759367147779', 'Kenton Cool sets new record with 19th Everest summit', 'kenton-cool-sets-new-record-with-19th-everest-summit', 'British mountaineer extends own record for most ascents by a foreign climber', NULL, '<p><strong>KATHMANDU: </strong>Renowned British climber Kenton Cool has made history once again by reaching the summit of Mt Everest for the 19th time, breaking his own record for the most ascents of the world’s highest peak by a foreign climber.</p>\n<p>Cool, 52, from Gloucestershire in South West England, reached the 8,848.86-metre summit along with Dorjee Gyaljen Sherpa at around 9:15 AM, according to base camp officials. This marks Dorjee Gyaljen’s 23rd successful ascent of Everest.</p>\n<p>With this latest climb, Cool also extends his own British record for the highest number of Everest summits.</p>\n<p>A veteran of high-altitude expeditions, Cool became the first British mountaineer to summit Mt Nuptse, Mt Everest, and Mt Lhotse in a single season in 2013. In 2021, he scaled Mt Lhotse less than 29 hours after summiting Everest, an impressive feat showcasing his enduring stamina and alpine skill.</p>\n<p>Cool’s continued success underscores both the international appeal of Everest and the enduring partnership between foreign climbers and Nepali Sherpas in Himalayan mountaineering.</p>', 'Renowned British climber Kenton Cool has made history once again by reaching the summit of Mt Everest for the 19th time, breaking his own record for the most ascents of the world’s highest peak by a foreign climber.', '2', NULL, 84, '/storage/photos/1/images/6867b74969d95.png', NULL, '/storage/photos/1/images/6867b749697c0.png', 'Photo Courtesy: Kenton Cool/instagram', '0', NULL, '0', NULL, 'Renowned British climber Kenton Cool has made history once again by reaching the summit of Mt Everest for the 19th time, breaking his own record for the most ascents of the world’s highest peak by a foreign climber.', 'Kenton Cool sets new record with 19th Everest summit', NULL, NULL, '1', '1', 8, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-18T00:00', NULL, NULL, '2025-07-04 11:13:13', '2025-08-03 05:24:46'),
(98, '', 6, NULL, '175162861632108924', 'Bangladeshi climber completes 1,400 km ‘Sea to Summit’ Everest Expedition in 84 days', 'bangladeshi-climber-completes-1400-km-sea-to-summit-everest-expedition-in-84-days', 'UNDP Youth Advocate Ikramul Hasan Shakil raises awareness on plastic pollution with historic trek from Bay of Bengal to Everest summit', NULL, '<p><strong>KATHMANDU: </strong>Bangladeshi mountaineer and UNDP Youth Advocate Ikramul Hasan Shakil has successfully scaled Mt Everest after walking more than 1,300 kilometres from Cox’s Bazar to the base of the world’s highest peak, completing his extraordinary \'Sea to Summit\' expedition in just 84 days.</p>\n<p>Shakil, 31, reached the 8,848.86-metre summit at 6:30 AM on Monday, May 19 (Nepali time), according to Lakpa Sherpa, Expedition Leader and Managing Director at 8K Expeditions, which managed his climb.</p>\n<p>The journey began on February 25 from Inani Beach on the shores of the Bay of Bengal in Cox’s Bazar. Along the way, Shakil swam 3 kilometres across the Jamuna River, trekked across diverse terrain, and crossed national borders before beginning his ascent to Everest.</p>\n<p>“This historic achievement makes Shakil a living link between the ocean depths and Himalayan heights,” said the Embassy of Nepal in Dhaka in a congratulatory message.</p>\n<p>Shakil was accompanied to the summit by seasoned climber Tashi Gyaljen Sherpa, who is attempting four Everest ascents in a single season.</p>\n<p>Through this ambitious journey, Shakil aimed to raise awareness about plastic pollution, environmental conservation, and sustainable living practices. Inspired by Australian mountaineer Tim Macartney-Snape, who pioneered the first \'Sea to Summit\' expedition in 1990, Shakil plans to apply for a Guinness World Record for his own version of the feat.</p>\n<p>“This expedition is not just about reaching the top of the world, but about reminding us of our responsibility to protect the Earth—from sea to summit,” Shakil said after his climb.</p>', 'Bangladeshi mountaineer and UNDP Youth Advocate Ikramul Hasan Shakil has successfully scaled Mt Everest after walking more than 1,300 kilometres from Cox’s Bazar to the base of the world’s highest peak, completing his extraordinary \'Sea to Summit\' expedition in just 84 days.', '2', NULL, 85, '/storage/photos/1/images/6867bb48ec908.jpeg', 'Ikramul Hasan Shakil', '/storage/photos/1/images/6867bb48ec637.jpeg', 'Ikramul Hasan Shakil', '0', NULL, '0', NULL, 'Bangladeshi mountaineer and UNDP Youth Advocate Ikramul Hasan Shakil has successfully scaled Mt Everest after walking more than 1,300 kilometres from Cox’s Bazar to the base of the world’s highest peak, completing his extraordinary \'Sea to Summit\' expedition in just 84 days.', 'Bangladeshi climber completes 1,400 km ‘Sea to Summit’ Everest Expedition in 84 days', NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-22T00:00', NULL, NULL, '2025-07-04 11:30:16', '2025-08-03 05:24:46'),
(99, '', 6, NULL, '175177819216452600', 'Mingma Gyalje Sherpa receives International Sagarmatha Award for pioneering high-altitude feats', 'mingma-gyalje-sherpa-receives-international-sagarmatha-award-for-pioneering-high-altitude-feats', 'Record-breaking mountaineer recognised for exceptional contributions to global alpinism', NULL, '<p><strong>KATHMANDU: </strong>Renowned Nepali mountaineer Mingma Gyalje Sherpa, famously known as Mingma G, was honoured with the International Sagarmatha Award 2082 during a special ceremony marking the 72nd International Sagarmatha Day and the World Summiteers’ Summit in Kathmandu.</p>\n<p>Prime Minister KP Sharma Oli conferred the prestigious award, praising Mingma G’s unwavering spirit, remarkable achievements in the Himalayas, and his role in inspiring generations of climbers across the world.</p>\n<p>Born and raised in the remote Rolwaling Valley at an altitude of 4,200 metres, Mingma G has built an extraordinary career in high-altitude mountaineering since 2006. He is the first Nepali climber to summit all 14 of the world’s 8,000-metre peaks without supplemental oxygen, a feat achieved by only a handful globally.</p>\n<p>Over the years, he has summited Everest six times, K2 five times, and Manaslu seven times, among numerous other 8,000ers including Lhotse, Annapurna, Kanchenjunga, Dhaulagiri, Makalu, Broad Peak, Cho Oyu, Shishapangma, Gasherbrum I &amp; II, and Nanga Parbat.</p>\n<p>In 2021, he was part of the historic team of 10 Nepali climbers who achieved the first winter ascent of K2, the world’s second-highest peak and one of the most dangerous. He was also the first to summit Nanga Parbat in autumn (2017), and has made pioneering ascents of lesser-known Himalayan peaks including Cheki-Go (6,257m), Bamongo (6,400m), and Chobuje (6,685m) via the west face.</p>\n<p>Mingma G has also ventured beyond the Himalayas. In December 2024, he completed the Seven Summits challenge—climbing the highest peaks on all seven continents—and reached the South Pole on skis, a rare accomplishment among Nepali explorers.</p>\n<p>In addition to his mountaineering accolades, Mingma G is an IFMGA/UIAGM certified mountain guide and the founder of Imagine Nepal Treks Pvt. Ltd. He also holds the record for the most Manaslu summits without oxygen, having reached the foresummit four times and the true summit three times—six of those ascents done without supplemental oxygen.</p>\n<p>His career is not only a testament to endurance and skill but also a reflection of Nepal’s evolving legacy in global adventure tourism and high-altitude climbing.</p>', 'Renowned Nepali mountaineer Mingma Gyalje Sherpa, famously known as Mingma G, was honoured with the International Sagarmatha Award 2082 during a special ceremony marking the 72nd International Sagarmatha Day and the World Summiteers’ Summit in Kathmandu.', '2', NULL, 86, '/storage/photos/1/images/686a0390b81bb.jpeg', NULL, '/storage/photos/1/images/686a0390b7aa8.jpeg', NULL, '0', NULL, '0', NULL, 'Renowned Nepali mountaineer Mingma Gyalje Sherpa, famously known as Mingma G, was honoured with the International Sagarmatha Award 2082 during a special ceremony marking the 72nd International Sagarmatha Day and the World Summiteers’ Summit in Kathmandu.', 'Mingma Gyalje Sherpa receives International Sagarmatha Award for pioneering high-altitude feats', NULL, NULL, '1', '1', 8, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-05-31T00:00', NULL, NULL, '2025-07-06 05:03:12', '2025-08-03 05:24:46'),
(100, '', 6, NULL, '17517785326548458', 'Himalayan Climate Charter 2025 launched in Kathmandu', 'himalayan-climate-charter-2025-launched-in-kathmandu', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Himalayan Climate Charter 2025 was officially launched on Saturday during the Summit for Earth in Kathmandu, a joint initiative led by BLACKYAK in collaboration with the Nepal Mountaineering Association (NMA), Khumbu Pasang Lhamu Rural Municipality, and the Sagarmatha Pollution Control Committee (SPCC).</p>\n<p>The charter, signed by representatives of various organizations, outlines a strategic roadmap to address the mounting climate crisis in the Himalayas. It calls for urgent global climate action, integration of local knowledge, community-based solutions, technological innovation, and stronger regional cooperation.</p>\n<p>BLACKYAK Chairperson Kang Tae Sun emphasized the symbolic importance of the Himalayas in the global climate narrative, stating the charter represents a unified call for climate justice.</p>\n<p>Speakers at the event, including NMA Chief Advisor Ang Tshering Sherpa, highlighted the urgent threats posed by glacial melting, biodiversity loss, and increased glacial lake outburst floods (GLOFs). Pasang Lhamu Rural Municipality Chair Migma Sherpa advocated for allocating mountaineering royalties to fund mountain clean-up efforts.</p>\n<p>During a panel discussion, experts including Dr. Maheshwor Dhakal (Ministry of Forests and Environment), Dr. Pasang Yanji Sherpa (University of British Columbia), Dr. Dhiraj Pradhananga (Tribhuvan University), Dr. Ghana Shyam Gurung (WWF Nepal), and Dr. Pema Gyamtsho (ICIMOD), stressed the need for evidence-based policy, localized climate data, citizen science, and transboundary cooperation in the Hindu Kush Himalayan region.</p>\n<p>Tourism Minister Badri Prasad Pandey reaffirmed the government’s commitment to environmental protection through the soon-to-be-launched Clean Mountain Strategy 2082, aimed at promoting responsible tourism and sustainable mountain conservation.</p>', 'The Himalayan Climate Charter 2025 was officially launched on Saturday during the Summit for Earth in Kathmandu, a joint initiative led by BLACKYAK in collaboration with the Nepal Mountaineering Association (NMA), Khumbu Pasang Lhamu Rural Municipality, and the Sagarmatha Pollution Control Committee (SPCC).', '5', NULL, 87, '/storage/photos/1/images/686a04e45513d.png', NULL, '/storage/photos/1/images/686a04e454ca8.png', NULL, '0', NULL, '0', NULL, 'The Himalayan Climate Charter 2025 was officially launched on Saturday during the Summit for Earth in Kathmandu, a joint initiative led by BLACKYAK in collaboration with the Nepal Mountaineering Association (NMA), Khumbu Pasang Lhamu Rural Municipality, and the Sagarmatha Pollution Control Committee (SPCC).', 'Himalayan Climate Charter 2025 launched in Kathmandu', NULL, NULL, '1', '1', 14, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-06T00:00', NULL, NULL, '2025-07-06 05:08:52', '2025-08-03 05:24:46'),
(101, '', 6, NULL, '175178083024064071', 'Multilingual Tourist Helpline offers real-time assistance to visitors in Nepal', 'multilingual-tourist-helpline-offers-real-time-assistance-to-visitors-in-nepal', 'Department of Tourism encourages wider use of service to improve visitor experience', NULL, '<p><strong>KATHMANDU: </strong>While many tourists still rely on guidebooks or translation apps to navigate Nepal, the Department of Tourism is urging visitors and tourism stakeholders to take full advantage of its Multilingual Tourist Helpline, designed to support travelers in real time and bridge language barriers.</p>\n<p>Launched earlier by the Ministry of Culture, Tourism and Civil Aviation, the helpline is useful for many foreign visitors in need of travel guidance, emergency support, or general information. The service aims to enhance the overall tourist experience by offering direct communication in several international languages.</p>\n<p>Currently, assistance is available in Nepali, Hindi, Korean, English, and Japanese, catering to a diverse group of travelers coming to Nepal each year. The helpline operates through a dedicated call center, where trained staff respond to queries and concerns in the caller’s chosen language—offering support without the need for translators or digital tools.</p>\n<p>In addition to route guidance and travel-related information, the helpline also forwards complaints or safety concerns to relevant authorities for timely response, thereby serving as a vital link between tourists and the government.</p>\n<p>Helpline Contact Information:</p>\n<p>Toll-Free (NTC only): 16600121452</p>\n<p>General Inquiry Number (Hunting Line): 01-5321452</p>\n<p>Language Extensions:<br> 1 – Nepali<br> 2 – Hindi<br> 3 – Korean<br> 4 – English<br> 5 – Japanese</p>\n<p>Travelers can also connect with the service through official Facebook, Twitter, or Email channels.</p>\n<p>Officials at the Department of Tourism emphasize that this service is not just for emergencies, but also for everyday questions—from transportation routes to cultural etiquette—making it a valuable tool for enhancing comfort, safety, and cultural understanding.</p>\n<p><br>\"Forget about translators, Talk to a real person and get your queries answered in no time, that too; in your own language. We welcome you to Nepal,\" the DoT said.</p>', 'While many tourists still rely on guidebooks or translation apps to navigate Nepal, the Department of Tourism is urging visitors and tourism stakeholders to take full advantage of its Multilingual Tourist Helpline, designed to support travelers in real time and bridge language barriers.', '3', NULL, 88, '/storage/photos/1/images/686a0e47ab39b.png', NULL, '/storage/photos/1/images/686a0e47aae03.png', NULL, '0', NULL, '0', NULL, 'While many tourists still rely on guidebooks or translation apps to navigate Nepal, the Department of Tourism is urging visitors and tourism stakeholders to take full advantage of its Multilingual Tourist Helpline, designed to support travelers in real time and bridge language barriers.', 'Multilingual Tourist Helpline offers real-time assistance to visitors in Nepal', NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-06T00:00', NULL, NULL, '2025-07-06 05:47:10', '2025-08-03 05:24:46'),
(102, '', 6, NULL, '175178260269041864', 'Tourism and culture in focus at Asia-Pacific executive training in Mongolia', 'tourism-and-culture-in-focus-at-asia-pacific-executive-training-in-mongolia', '\"UN Tourism brings together officials to strengthen culture-based tourism strategies\"', NULL, '<p><strong>KATHMANDU: </strong>Senior tourism officials from across the Asia-Pacific region convened in Ulaanbaatar, Mongolia, for the 19th edition of the Executive Training Programme on Tourism Policy and Strategy, organized by UN Tourism in collaboration with the Ministry of Culture, Sports, Tourism and Youth of Mongolia and sponsored by the Ministry of Culture, Sports and Tourism of the Republic of Korea.</p>\n<p>Held from May 19 to 22, the programme focused on the theme “Tourism and Culture: Optimizing Beneficial Impacts and Building Resilience,” highlighting the growing importance of culture-driven tourism in creating inclusive, resilient, and sustainable destinations.</p>\n<p>This marked the first time the executive training programme was hosted in Mongolia, offering 33 delegates from 21 UN Tourism Member and Associate Member States a firsthand experience of the country’s living nomadic heritage and evolving cultural tourism offerings.</p>\n<p>The training provided a high-level platform for knowledge exchange, including a special opening forum, four thematic sessions, and a technical tour. Discussions addressed the tourism-culture nexus with particular focus on, governance and policy frameworks, community-driven cultural tourism, enterprise development and innovation and future frontiers in cultural tourism.</p>\n<p>Countries including Indonesia, Thailand, Nepal, the Republic of Korea, Fiji, and Bhutan shared success stories, emphasizing stakeholder participation, inclusive approaches, and the preservation of tangible and intangible heritage.</p>\n<p>Leading sustainable tourism expert Professor Joseph M. Cheer guided the programme with global insights and local case studies. Keynote speakers in the opening session included Professor Cheer, Shin Hyun Chul of Jeju Tourism Organization, and Battulga Tumurdash, President of the Mongolian Tourism Organization.</p>\n<p>Harry Hwang, Director of UN Tourism’s Asia and the Pacific Regional Department, underlined the theme’s timeliness:</p>\n<p>“Culture is not just a source of identity; it is a transformative force in tourism. The stories, traditions, and creative energy embedded in our communities are essential for building more inclusive and resilient destinations.”</p>\n<p>Launched in 2006, the UN Tourism Asia-Pacific Executive Training Programme is a key capacity-building initiative aimed at equipping tourism leaders with practical tools and strategies. As tourism sectors recover and adapt post-pandemic, insights from Ulaanbaatar are expected to guide future planning rooted in culture, sustainability, and community empowerment.</p>', 'Senior tourism officials from across the Asia-Pacific region convened in Ulaanbaatar, Mongolia, for the 19th edition of the Executive Training Programme on Tourism Policy and Strategy, organized by UN Tourism in collaboration with the Ministry of Culture, Sports, Tourism and Youth of Mongolia and sponsored by the Ministry of Culture, Sports and Tourism of the Republic of Korea.', '10', NULL, 89, '/storage/photos/1/images/686a14ca2644d.jpg', NULL, '/storage/photos/1/images/686a14ca2609c.jpg', 'Photo Courtesy: UN Tourism', '0', NULL, '0', NULL, 'Senior tourism officials from across the Asia-Pacific region convened in Ulaanbaatar, Mongolia, for the 19th edition of the Executive Training Programme on Tourism Policy and Strategy, organized by UN Tourism in collaboration with the Ministry of Culture, Sports, Tourism and Youth of Mongolia and sponsored by the Ministry of Culture, Sports and Tourism of the Republic of Korea.', 'Tourism and culture in focus at Asia-Pacific executive training in Mongolia', NULL, NULL, '1', '1', 12, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-06T00:00', NULL, NULL, '2025-07-06 06:16:42', '2025-08-03 05:24:46'),
(103, '', 6, NULL, '175178493812650180', '9th South Asian Travel Awards set for Colombo this September', '9th-south-asian-travel-awards-set-for-colombo-this-september', 'Prestigious regional event returns to Sri Lanka after nearly a decade', NULL, '<p><strong>KATHMANDU: </strong>The 9th edition of the South Asian Travel Awards (SATA) is set to take place in Colombo, Sri Lanka, from September 19 to 20, 2025, marking a significant return of the event to the island nation.</p>\n<p>Celebrating excellence in travel and hospitality across the region, SATA 2025 has attracted over 200 nominations from six South Asian countries, covering a wide range of tourism categories including hotels, resorts, and service providers.</p>\n<p>Since its launch, SATA has been hosted in notable cities across South Asia, including Mount Lavinia, Galle, Bengaluru, Mumbai, Addu City, Kathmandu, and Malé Atoll. This year\'s edition will once again bring together key industry stakeholders, government officials, and tourism professionals for its grand Gala Ceremony in Colombo.</p>\n<p>SATA is endorsed by more than 18 tourism organizations and boards, including the Sri Lanka Tourism Promotion Bureau (SLTPB), Sri Lanka Association of Inbound Tour Operators (SLAITO), and The Hotels Association of Sri Lanka (THASL).</p>\n<p>With its growing regional significance, the awards continue to foster innovation, service excellence, and cross-border tourism collaboration across South Asia.</p>', 'The 9th edition of the South Asian Travel Awards (SATA) is set to take place in Colombo, Sri Lanka, from September 19 to 20, 2025, marking a significant return of the event to the island nation.', '3', NULL, 90, '/storage/photos/1/images/686a1dea8486c.jpg', 'Photo Courtesy: South Asian Travel Awards', '/storage/photos/1/images/686a1dea84468.jpg', 'Photo Courtesy: South Asian Travel Awards', '0', NULL, '0', NULL, 'The 9th edition of the South Asian Travel Awards (SATA) is set to take place in Colombo, Sri Lanka, from September 19 to 20, 2025, marking a significant return of the event to the island nation.', '9th South Asian Travel Awards set for Colombo this September', NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-06T00:00', NULL, NULL, '2025-07-06 06:55:38', '2025-08-03 05:24:46'),
(104, '', 6, NULL, '175179346522217630', 'SOTTO-Nepal elects new executive committee for 2025–2027', 'sotto-nepal-elects-new-executive-committee-for-2025-2027', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Society of Travel &amp; Tour Operators Nepal (SOTTO-Nepal) has elected a new Executive Committee for the 2025–2027 term.</p>\n<p> The announcement was made during the organization’s 17th Annual General Meeting and Election 2082 held in Kathmandu.</p>\n<p>Man Bahadur Shahi has been elected as the new President, succeeding Bhuban Bahadur Pandey, who will now serve as Immediate Past President (IP-President). The newly elected First Vice-President is Dr. Dinesh Basnet, while Madhav Kumar Kandel has been chosen as Second Vice-President. Kumar Parajuli has taken on the role of General Secretary, with Kamal Bahadur Magar serving as Secretary. Madhu Sudan Nepal and Ananda Kumar Chhetri Biswos will serve as Treasurer and Co-Treasurer, respectively.</p>\n<p>The elected executive members include Dasu Ram Gautam, Om Prakash Joshi, Bindu Pradhan, Anisha Gyawali, Prem Kumar Danuwar, Subodh Dhital, and Sujit Kumar Yadav. Together, the new team is expected to lead the organization in strengthening Nepal’s tourism sector through collaboration, advocacy, and professional development.</p>\n<p>Established in 2008, SOTTO-Nepal is a non profit organization representing over 300 members including travel agencies, tour operators, hotels, and restaurants. With the motto “A Collective Voice for Better Tourism,” the society works to promote, protect, and enhance the interests of Nepal’s travel and tourism industry.</p>', 'The Society of Travel & Tour Operators Nepal (SOTTO-Nepal) has elected a new Executive Committee for the 2025–2027 term.', '3', NULL, 91, '/storage/photos/1/images/686a3f395bd6c.jpg', 'Photo Courtesy: SOTTO Nepal/facebook', '/storage/photos/1/images/686a3f395b67f.jpg', 'Photo Courtesy: SOTTO Nepal/facebook', '0', NULL, '0', NULL, 'The Society of Travel & Tour Operators Nepal (SOTTO-Nepal) has elected a new Executive Committee for the 2025–2027 term.', 'SOTTO-Nepal elects new executive committee for 2025–2027', NULL, NULL, '1', '1', 12, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-06T00:00', NULL, NULL, '2025-07-06 09:17:45', '2025-08-03 05:24:46'),
(105, '', 6, NULL, '175180374923358666', 'Tourist Police Nepal: Ensuring safety of travellers', 'tourist-police-nepal-ensuring-safety-of-travellers', 'What to expect, where to find them, and how to reach out', NULL, '<p><strong>KATHMANDU: </strong>For foreign visitors exploring the mountains, heritage sites, and cultural cities of Nepal, Tourist Police Nepal serves as a dedicated safety and assistance unit that ensures a secure and hassle-free travel experience.</p>\n<p><strong>What is Tourist Police Nepal?</strong><br>Established on January 26, 1979, Tourist Police Nepal is a special unit under Nepal Police, operating in coordination with the Ministry of Culture, Tourism and Civil Aviation. With its slogan <strong>“Tourist Police for the Safety of Tourists,”</strong> the unit is committed to preventing crimes, helping resolve issues faced by tourists, and assisting in emergencies.</p>\n<p><strong>Tourist Police offer services like:</strong></p>\n<ul>\n<li>Helping recover lost or stolen items and documents</li>\n<li>Assisting during illness, accidents, or natural disasters</li>\n<li>Coordinating with embassies, families, and rescue services</li>\n<li>Providing verified travel information and legal guidance</li>\n<li>Offering 24/7 service in major tourist areas</li>\n</ul>\n<p>Their mission is to make every tourist’s experience in Nepal safe, smooth, and memorable.</p>\n<ul>\n<li><strong>What can tourists expect?</strong><br>Foreign visitors can expect:</li>\n<li>Friendly and multilingual officers trained in tourism handling</li>\n<li>Quick support in case of theft, lost belongings, or harassment</li>\n<li>Assistance in trekking and remote areas, including coordination during emergencies</li>\n<li>Information about safe travel practices, local customs, and laws</li>\n<li>Collaboration with embassies and tourism stakeholders for better service delivery</li>\n</ul>\n<p>Tourist Police are regarded as helpful, approachable, and proactive — making them a reliable support system for international travellers.</p>\n<p><strong>Where to find tourist police in Nepal?</strong><br>Tourist Police units are located in 29 key locations across Nepal, including:</p>\n<p><strong>Kathmandu Valley:</strong></p>\n<ul>\n<li>Head Office: Tourist Service Center, Bhrikutimandap</li>\n<li>Thamel, Basantapur, Pashupatinath, Swayambhu, Boudha, Airport</li>\n<li>Patan (Mangal Bazaar), Bhaktapur, Nagarkot</li>\n</ul>\n<p><strong>Other major locations:</strong></p>\n<ul>\n<li>Pokhara: Lakeside, Dhampus, Ghandruk, Birethanti</li>\n<li>Lumbini and Belahiya</li>\n<li>Everest Region: Lukla, Namche Bazaar</li>\n<li>Chitwan: Sauraha, Patihani</li>\n<li>Mustang and Manang: Jomsom, Chame, Dharapani</li>\n<li>Other key towns: Bandipur, Birgunj, Janakpur, Syafrubesi</li>\n</ul>\n<p>They also operate in trekking routes, border points, and cultural heritage sites.</p>\n<p><strong>How to contact Tourist Police Nepal?</strong><br>Tourists can reach the Tourist Police easily through multiple channels:</p>\n<p>📞 1144 — Toll-Free Tourist Police Hotline (24/7)</p>\n<p>📞 100 — General Police Help</p>\n<p>📞 103 — Traffic Police Help</p>\n<p>☎️ +977-9851289444 / +977-01-4247041 — Head Office, Kathmandu</p>\n<p>Website: https://cid.nepalpolice.gov.np/cid-wings/tourist-police/<br>Facebook: facebook.com/touristpolice.nepal<br>Twitter: twitter.com/dial1144</p>', 'For foreign visitors exploring the mountains, heritage sites, and cultural cities of Nepal, Tourist Police Nepal serves as a dedicated safety and assistance unit that ensures a secure and hassle-free travel experience.', '6', NULL, 92, '/storage/photos/1/images/686a676582892.png', 'Photo Courtesy: Tourist Police Nepal/facebook', '/storage/photos/1/images/686a676581f89.png', 'Photo Courtesy: Tourist Police Nepal/facebook', '0', NULL, '0', NULL, 'For foreign visitors exploring the mountains, heritage sites, and cultural cities of Nepal, Tourist Police Nepal serves as a dedicated safety and assistance unit that ensures a secure and hassle-free travel experience.', 'Tourist Police Nepal: Ensuring safety of travellers', NULL, NULL, '1', '1', 27, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-06T00:00', NULL, NULL, '2025-07-06 12:09:09', '2025-08-03 05:24:46'),
(106, '', 6, NULL, '175186737127689270', 'Bhaktapur Municipality increases entry fee for Non-SAARC tourists', 'bhaktapur-municipality-increases-entry-fee-for-non-saarc-tourists', NULL, NULL, '<p><strong>KATHMANDU: </strong>Bhaktapur Municipality has announced an increase in its entry fee for non-SAARC tourists visiting the ancient city. The new fee structure will be effective from July 17 the new entry fee will be USD 15 or Rs  2,000.</p>\n<p>Previously, the fee was collected as USD 15 or Rs 1,800 in Nepali Rupees. However, to account for fluctuations in the exchange rate, the municipal executive meeting held on June 16, 2025, decided to standardize the Nepali currency equivalent to NPR 2,000 while keeping the USD amount unchanged at 15.</p>\n<p>The municipality has informed concerned stakeholders, including the Trekking Agencies\' Association of Nepal (TAAN), and requested their support in enforcing the updated fee structure.</p>\n<p>Bhaktapur, a UNESCO World Heritage site, is celebrated for its preserved medieval art, architecture, and vibrant cultural traditions. The municipality oversees its administration and development, with tourist entry fees contributing to the conservation and maintenance of this heritage city.</p>', 'Bhaktapur Municipality has announced an increase in its entry fee for non-SAARC tourists visiting the ancient city.', '3', NULL, 93, '/storage/photos/1/images/686b5febaa633.png', 'Photo: Ness', '/storage/photos/1/images/686b5feba9f18.png', 'Photo: Ness', '0', NULL, '0', NULL, 'Bhaktapur Municipality has announced an increase in its entry fee for non-SAARC tourists visiting the ancient city.', 'Bhaktapur Municipality increases entry fee for Non-SAARC tourists', NULL, NULL, '1', '1', 14, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-07T00:00', NULL, NULL, '2025-07-07 05:49:31', '2025-08-03 05:24:46'),
(107, '', 6, NULL, '175186968366816329', 'Three held for robbing Indian tourists in Kathmandu', 'three-held-for-robbing-indian-tourists-in-kathmandu', NULL, NULL, '<p><strong>KATHMANDU: </strong>In a concerning incident for tourism sector, three individuals have been arrested in Kathmandu for robbing Indian tourists under the guise of assisting them in finding accommodation.</p>\n<p>According to the Kathmandu Valley Crime Investigation Office, the suspects lured Indian visitors near Gongabu Chowk, one of the capital’s busiest transport and lodging hubs, offering to help them locate a hotel. The tourists were then led to the sixth floor of Dhurba Tara Complex, where they were assaulted and robbed.</p>\n<p>Following swift investigation, police apprehended the suspects from the Nayabazar area of Kathmandu Metropolitan City-16 on July 4. They have been identified as Pasang Tamang (22), Kiran Kumar Moktan (26), and Nir Kumar Tamang (28).</p>\n<p>The case has been handed over to the District Police Office for further investigation and legal proceedings.</p>\n<p>Such incidents, while isolated, pose reputational risks to Nepal’s image as a welcoming and safe destination. Tourists are urged to remain cautious when seeking help from strangers and advised tourism-related businesses to remain vigilant and proactive in supporting visitor safety.</p>\n<p>Bhaktapur, Thamel, Gongabu, and other popular tourist areas need to be have increased patrol and monitoring, particularly as Nepal continues to recover its international tourism market post-pandemic.</p>\n<p>As the tourism industry rallies around improving standards and safeguarding traveler experiences, such incidents underscore the importance of strong coordination between law enforcement, the hospitality sector, and local communities to uphold Nepal’s longstanding tradition of hospitality.</p>', 'In a concerning incident for tourism sector, three individuals have been arrested in Kathmandu for robbing Indian tourists under the guise of assisting them in finding accommodation.', '6', NULL, 94, '/storage/photos/1/images/686b68f30ad50.png', 'Photo Courtesy: Nepal Police/facebook', '/storage/photos/1/images/686b68f30aa1f.png', 'Photo Courtesy: Nepal Police/facebook', '0', NULL, '0', NULL, 'In a concerning incident for tourism sector, three individuals have been arrested in Kathmandu for robbing Indian tourists under the guise of assisting them in finding accommodation.', 'Three held for robbing Indian tourists in Kathmandu', NULL, NULL, '1', '1', 15, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-07T00:00', NULL, NULL, '2025-07-07 06:28:03', '2025-08-03 05:24:46');
INSERT INTO `cl_news` (`id`, `author`, `content_writer`, `template`, `uri`, `news_title`, `slug`, `sub_title`, `supporting_title`, `news_content`, `news_excerpt`, `news_type`, `news_category`, `ordering`, `news_banner`, `banner_caption`, `news_thumbnail`, `thumbnail_caption`, `thumbnail_status`, `news_video`, `video_status`, `meta_keyword`, `meta_description`, `meta_title`, `rough`, `custom_link`, `status`, `published`, `visiter`, `is_specialnews`, `is_headline`, `is_breaking_news`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `lang`, `date`, `hour`, `minute`, `created_at`, `updated_at`) VALUES
(108, '', 6, NULL, '175188268258629562', 'A journey of learning, certified by Nepal itself', 'a-journey-of-learning-certified-by-nepal-itself', 'Nepal Specialist Program’ invites the world to explore—and promote—the Himalayan nation like never before', NULL, '<p><strong>KATHMANDU: </strong>Imagine being certified to talk about Nepal—not by any travel agency or influencer, but by Nepal itself.</p>\n<p>The Nepal Tourism Board has rolled out a unique global initiative called the Nepal Specialist Program, a free and flexible online course designed to transform curious travelers and tourism professionals into certified experts on the country. </p>\n<p>Whether you’re a seasoned tour operator or a passionate adventurer, this self-paced program offers a deep dive into Nepal’s cultural soul, natural beauty, and commitment to sustainable tourism.</p>\n<p>The first step is the Nepal Travel Specialist – Basic course, which equips participants with in-depth knowledge and practical skills to craft exceptional travel experiences across Nepal—from the towering peaks of the Himalayas to the rich cultural heritage of its ancient cities, the Nepal Tourism Board stated.</p>\n<p>Through 10 thoughtfully crafted modules and 39 engaging lessons, participants will walk—virtually—through the valleys of Kathmandu, the peaks of the Himalayas, and the quiet trails of community-based tourism initiatives. The content, delivered in English, includes videos, interactive segments, and real-world insights from tourism insiders.</p>\n<p>Upon completion, learners are awarded the Nepal Specialist certificate—a credential that comes not only with knowledge, but with purpose and unlock new content and recognition in our global community, the NTB said. For travel agents and tour designers, it opens the door to crafting authentic, meaningful itineraries that go beyond the ordinary. For travelers and culture lovers, it’s a way to explore Nepal more deeply—even before landing at Tribhuvan International Airport.</p>\n<p>The course includes practical tools too: how to navigate permit systems, plan multi-region trips, incorporate wellness and adventure into travel packages, and design experiences that respect local traditions and environments.</p>\n<p>It’s not just education—it’s connection. Graduates also join a global network of Nepal enthusiasts, creating opportunities for collaboration and community among people who share a passion for this extraordinary country.</p>\n<p><strong>Snapshot of the Nepal Specialist Program</strong></p>\n<p>Course Title: Nepal Travel Specialist – Basic</p>\n<p>Duration: 10 weeks (self-paced)</p>\n<p>Language: English</p>\n<p>Lessons: 39</p>\n<p>Certificate: Yes (endorsed by Nepal Tourism Board)</p>\n<p>Fee: Absolutely Free</p>\n<p>Ideal For: Travel agents, guides, students, adventurers, and Nepal lovers everywhere</p>\n<p>As the world slowly reimagines tourism in a more ethical and sustainable way, this program invites people not just to visit Nepal—but to understand it, represent it, and care for it.</p>\n<p>To enroll or learn more, visit the official Nepal Tourism Board website.</p>\n<p> </p>', 'Imagine being certified to talk about Nepal—not by any travel agency or influencer, but by Nepal itself.', '3', NULL, 95, '', 'Photo Courtesy: SST', '/storage/photos/1/images/686b9bddcad43.JPG', 'Photo Courtesy: SST', '0', NULL, '0', NULL, 'Imagine being certified to talk about Nepal—not by any travel agency or influencer, but by Nepal itself.', 'A Journey of Learning, Certified by Nepal Itself', NULL, NULL, '1', '1', 47, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-07T00:00', NULL, NULL, '2025-07-07 10:04:42', '2025-08-03 05:24:46'),
(109, '', 6, NULL, '175214390543892118', 'Pem Dorjee’s ‘Beyond Everest’ tells an inspiring story of triumph and resilience', 'pem-dorjees-beyond-everest-tells-an-inspiring-story-of-triumph-and-resilience', 'Beyond Everest: A Sherpa’s Summit and Hope for Nepal', NULL, '<p><strong>ANN ARBOR: </strong>Beyond Everest: A Sherpa’s Summit and Hope for Nepal is more than a mountaineering memoir—it’s the gripping true story of Pem Dorjee Sherpa’s rise from poverty in the Himalayas to triumph atop Everest, and ultimately, to a new life in America.</p>\n<p>At just twelve years old, Pem fled his remote village of Chyangba, escaping an abusive, alcoholic father and a grueling existence of subsistence farming. With no roads or vehicles, life meant backbreaking labor—tending crops, hauling water, and caring for livestock—all on steep, unforgiving terrain. Seeking a better future, he set out for the Everest region, where he began working in teahouses owned by relatives.</p>\n<p>His early years were spent fetching firewood, cooking, and cleaning for trekkers. Slowly, he climbed the ranks to become a porter, carrying loads heavier than his own body along the brutal 38-mile trail from Lukla to Everest Base Camp. The work was punishing—racing ahead of clients to prepare meals, then packing up and sprinting to the next stop—but for the first time, he had enough food and a sense of purpose.</p>\n<p><strong>The climb that changed everything</strong></p>\n<p>At 22, Pem joined Wongchu Sherpa’s Peak Promotion team, supporting a historic $6.5 million IMAX expedition led by filmmaker David Breashears. Despite being a novice climber, he braved the deadly Khumbu Icefall—crossing rickety aluminum ladders over gaping crevasses and dodging falling ice seracs—all without a helmet and in crampons he’d never worn before. His mission? To assist Nawang Sherpa, an amputee attempting to summit Everest with a prosthetic leg. Against all odds, their success made Nawang the first person to achieve this feat.</p>\n<p>A year later, Pem returned to Everest as part of Moni Mulepati’s Rotary Nepal Expedition. Underfunded and overshadowed by larger teams, they faced relentless challenges: a three-day blizzard, lost oxygen tanks, Moni’s snow blindness, and even a helicopter crash during evacuation. But their greatest obstacle was cultural—Pem and Moni’s secret marriage defied Newari tradition, risking family estrangement.</p>\n<p><strong>From Everest to America</strong></p>\n<p>Their triumphant summit—and scandalous elopement—catapulted them into the spotlight. Pem shed the anonymity of a typical porter, becoming a recognized mountaineer, while Moni emerged as a trailblazer for Nepali women. The publicity opened doors to the U.S., but their new life came with struggles: financial instability during the 2009 recession, cultural alienation, and the burden of supporting family back in Nepal.</p>\n<p>Just after their daughter’s birth, Pem faced another crisis—his mother’s suicide attempt—while he was thousands of miles away, guiding a client on a trek.</p>\n<p><strong>A story of resilience and hope</strong></p>\n<p>Beyond Everest goes beyond adventure, delving into Sherpa culture, the moral complexities of mountain tourism, and the harsh realities of life in Nepal’s remote villages. It’s a story of survival, ambition, and redemption—from Pem’s childhood in Chyangba to his journey as an immigrant striving to uplift his community.</p>\n<p>Today, Pem remains deeply connected to Nepal, raising funds to rebuild his village after the 2015 earthquakes and advocating for Sherpa rights. His story is a testament to the power of perseverance—proving that even the most insurmountable peaks, whether literal or societal, can be conquered with courage and hope.</p>', 'Beyond Everest: A Sherpa’s Summit and Hope for Nepal is more than a mountaineering memoir—it’s the gripping true story of Pem Dorjee Sherpa’s rise from poverty in the Himalayas to triumph atop Everest, and ultimately, to a new life in America.', '2', NULL, 96, '/storage/photos/1/images/686f98cd3de55.png', NULL, '/storage/photos/1/images/686f98cd3d91b.png', NULL, '0', NULL, '0', NULL, 'Beyond Everest: A Sherpa’s Summit and Hope for Nepal is more than a mountaineering memoir—it’s the gripping true story of Pem Dorjee Sherpa’s rise from poverty in the Himalayas to triumph atop Everest, and ultimately, to a new life in America.', 'Pem Dorjee’s ‘Beyond Everest’ tells an inspiring story of triumph and resilience', NULL, NULL, '1', '1', 64, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-10T00:00', NULL, NULL, '2025-07-10 10:38:25', '2025-08-03 05:24:46'),
(110, '', 6, NULL, '175214480257659225', 'Nepal submits ambitious NDC 3.0, seeks global support to tackle climate crisis', 'nepal-submits-ambitious-ndc-30-seeks-global-support-to-tackle-climate-crisis', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal has submitted its third Nationally Determined Contribution (NDC 3.0) under the Paris Agreement, outlining climate targets and actions through 2035 while calling for international climate finance, technology transfer, and capacity building.</p>\n<p>The document, submitted in accordance with Articles 4.2 and 4.11 of the Paris Agreement, comes in the wake of the first Global Stocktake and is informed by Nepal\'s Long-term Strategy for Net-zero Emissions (2021), which aims for carbon neutrality by 2045.</p>\n<p>Though Nepal contributes minimally to global greenhouse gas (GHG) emissions, it faces disproportionately high climate risks due to its fragile geography and socio-economic conditions, the NDC noted. </p>\n<p>NDC 3.0 expands Nepal’s mitigation and adaptation ambitions and aligns with its long-term goal of achieving net-zero carbon emissions by 2045.</p>\n<p>According tot he NDC 3.0, the country aims to reduce net GHG emissions by 17.12% by 2030 and 26.79% by 2035, compared to business-as-usual projections. Around 96% of these reductions depend on international financial support. The total cost is estimated at USD 73.74 billion, of which Nepal will contribute 14.68%.</p>\n<p>The NDC also highlights the rising loss and damage from extreme climate events. Notable impacts include the September 2024 floods, which killed 249 people and displaced 11,000 families, and glacier lake outburst floods in August that swept away villages in eastern Nepal. Nepal stresses the need for loss and damage financing, referencing growing risks from permafrost thaw, glacial retreat, and erratic rainfall.</p>\n<p>Prepared through a nationwide consultative process, NDC 3.0 incorporates principles of just transition, gender equality, disability, and social inclusion. Implementation is expected to deliver multiple co-benefits, clean air, energy security, biodiversity conservation, eco-tourism, and improved livelihoods, contributing to the Sustainable Development Goals (SDGs).</p>\n<p>Nepal reaffirmed its commitment to climate action but emphasized that meeting its targets depends on timely and adequate global support, especially from dedicated climate funds such as the Green Climate Fund and the new Fund for Responding to Loss and Damage.</p>', 'Nepal has submitted its third Nationally Determined Contribution (NDC 3.0) under the Paris Agreement, outlining climate targets and actions through 2035 while calling for international climate finance, technology transfer, and capacity building.', '5', NULL, 97, '/storage/photos/1/images/686f9ba277d21.png', NULL, '/storage/photos/1/images/686f9ba277abb.png', NULL, '0', NULL, '0', NULL, 'Nepal has submitted its third Nationally Determined Contribution (NDC 3.0) under the Paris Agreement, outlining climate targets and actions through 2035 while calling for international climate finance, technology transfer, and capacity building.', 'Nepal submits ambitious NDC 3.0, seeks global support to tackle climate crisis', NULL, NULL, '1', '1', 7, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-10T00:00', NULL, NULL, '2025-07-10 10:53:22', '2025-08-03 05:24:46'),
(111, '', 6, NULL, '175214509472927301', 'Video: Citizen science led springs sources mapping in Kavrepalanchok district, Nepal', 'video-citizen-science-led-springs-sources-mapping-in-kavrepalanchok-district-nepal', NULL, NULL, '', NULL, '8', NULL, 98, '', NULL, '', NULL, '0', 'pmiku8iDwtI', '0', 'ICMOD, Kavrepalanchok,  Citizen science , Nepal', NULL, 'Citizen science led springs sources mapping in Kavrepalanchok district, Nepal', NULL, NULL, '1', '1', 1, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-10', NULL, NULL, '2025-07-10 10:58:14', '2025-08-03 05:24:46'),
(112, '', 6, NULL, '175222486749925910', 'Nepal\'s tourism recovery surpasses pre-pandemic levels in June 2025', 'nepals-tourism-recovery-surpasses-pre-pandemic-levels-in-june-2025', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal’s tourism industry has achieved a major milestone in its recovery journey, with international tourist arrivals in June 2025 reaching 76,425, exceeding pre-pandemic June 2019 figures by 102.1%, according to the latest data from the Nepal Tourism Board.</p>\n<p>Although the monthly figure shows a marginal 0.4% dip from June 2024 (76,736), the January–June 2025 cumulative arrivals remain strong at 577,689, reflecting a 100.7% recovery compared to the same six-month period in 2019. This number is just slightly below the 583,016 arrivals during the first half of 2024, representing a 99.1% recovery.</p>\n<p><strong>Top source markets</strong><br>India continues to lead as Nepal’s largest source market, contributing 32,662 visitors in June alone—42.7% of total arrivals. The United States followed with 9,696 visitors (12.7%), and China ranked third with 6,736 arrivals (8.8%).</p>\n<p>From January to June 2025, Indian visitors totaled 147,839 (25.6%), while the USA and China contributed 58,326 (10.1%) and 52,514 (9.1%) respectively.</p>\n<p><strong>Regional visitor trends</strong><br>SAARC nations (mainly South Asia) accounted for 52.4% of June arrivals (40,023 visitors).</p>\n<p>The Americas contributed 14% (10,735), while other Asian countries made up 16.6% (12,674).</p>\n<p>In the first six months, South Asia brought in 203,242 visitors (35.2%), other Asian countries 132,750 (23%), and Europe 102,524 (17.7%).</p>\n<p><strong>Foreign exchange earnings on the rise</strong><br>Tourism-related foreign exchange earnings are also growing steadily. In Baisakh 2081/82 (Mid-April to Mid-May 2025), Nepal earned NPR 9.16 billion (USD 67.2 million), up 2.21% from the same month last fiscal year.</p>\n<p>From Shrawan to Baisakh (Mid-July 2024 to Mid-May 2025), total earnings reached NPR 75.71 billion (USD 555.77 million), an 8.57% increase year-on-year, as per Nepal Rastra Bank’s data.</p>\n<p><strong>Outlook</strong><br>The steady rise in both international arrivals and tourism revenue reflects a resilient and growing tourism sector, aided by increasing interest from core markets and the government\'s ongoing promotional and infrastructure efforts.</p>\n<p>With the tourism sector showing signs of full post-pandemic recovery, stakeholders are optimistic about sustained momentum through the rest of 2025.</p>', 'Nepal’s tourism industry has achieved a major milestone in its recovery journey, with international tourist arrivals in June 2025 reaching 76,425, exceeding pre-pandemic June 2019 figures by 102.1%, according to the latest data from the Nepal Tourism Board.', '6', NULL, 100, '/storage/photos/1/images/6870d4638d938.jpeg', 'Photo Courtesy: Ness', '/storage/photos/1/images/6870d4638d074.jpeg', 'Photo Courtesy: Ness', '0', NULL, '0', NULL, 'Nepal’s tourism industry has achieved a major milestone in its recovery journey, with international tourist arrivals in June 2025 reaching 76,425, exceeding pre-pandemic June 2019 figures by 102.1%, according to the latest data from the Nepal Tourism Board.', 'Nepal\'s tourism recovery surpasses pre-pandemic levels in June 2025', NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-11T00:00', NULL, NULL, '2025-07-11 09:07:47', '2025-08-03 05:24:46'),
(113, '', 6, NULL, '175230818740282205', 'TAAN urges action after Miteri Bridge collapse; suggests alternate Kailash Mansarovar routes', 'taan-urges-action-after-miteri-bridge-collapse-suggests-alternate-kailash-mansarovar-routes', 'Miteri Bridge collapse disrupts cross-border tourism', NULL, '<p><strong>KATHMANDU: </strong>The Trekking Agencies’ Association of Nepal (TAAN) has expressed deep concern over the July 8 collapse of the Miteri Bridge at Rasuwagadhi, Rasuwa district, which completely halted cross-border movement between Nepal and China. The bridge, located at a key border point in Timure, was swept away by the flooded Bhotekoshi River around 3:00 AM, following a devastating flash flood.</p>\n<p>According to TAAN, the disaster has left around 20 individuals missing, with some confirmed dead. The flood has also caused significant damage to government and private properties, road infrastructure, hydropower installations, transport vehicles, and livestock along the Syafrubesi–Rasuwagadhi corridor.</p>\n<p>On behalf of its executive committee and member agencies, TAAN has extended heartfelt condolences to the families of the victims and urged the Government of Nepal and relevant authorities to expedite rescue and relief operations. The association has also called on trekking agencies, guides, porters, and tourism operators to support ongoing humanitarian efforts.</p>\n<p>The collapse of the Miteri Bridge has stranded thousands of Nepali and foreign pilgrims and tourists en route to Kailash Mansarovar in the Tibet Autonomous Region of China via Rasuwagadhi. In response, TAAN has requested the Ministry of Foreign Affairs, the Ministry of Home Affairs, and the Ministry of Culture, Tourism and Civil Aviation to engage in urgent diplomatic dialogue with China to open alternative routes via Tatopani (Sindhupalchok), Korala (Mustang), and Hilsa (Humla).</p>\n<p>TAAN further raised concerns over visa delays faced by foreign pilgrims and tourists in Kathmandu at the start of the Kailash Mansarovar pilgrimage season. The association highlighted how slow visa issuance and underdeveloped border infrastructure have disrupted travel plans and caused financial setbacks for the tourism sector.</p>\n<p>TAAN has appealed to the Government of Nepal to streamline border procedures and facilitate visa processing from Kathmandu itself, stressing the need for timely political and logistical coordination to safeguard Nepal’s tourism and pilgrimage reputation.</p>\n<p><img src=\"/storage/photos/1/518273490_750890544129826_2842005026652773956_n.jpg\" alt=\"\" width=\"500\" height=\"713\"></p>', 'The Trekking Agencies’ Association of Nepal (TAAN) has expressed deep concern over the July 8 collapse of the Miteri Bridge at Rasuwagadhi, Rasuwa district, which completely halted cross-border movement between Nepal and China.', '6', NULL, 100, '/storage/photos/1/images/687219db674b3.jpg', 'Photo Courtesy: Nepali Army/facebook', '/storage/photos/1/images/687219db670d9.jpg', 'Photo Courtesy: Nepali Army/facebook', '0', NULL, '0', NULL, 'The Trekking Agencies’ Association of Nepal (TAAN) has expressed deep concern over the July 8 collapse of the Miteri Bridge at Rasuwagadhi, Rasuwa district, which completely halted cross-border movement between Nepal and China.', 'TAAN urges govt action after Miteri Bridge collapse disrupts cross-border tourism; recommends alternate routes to Kailash Mansarovar', NULL, NULL, '1', '1', 8, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-12T00:00', NULL, NULL, '2025-07-12 08:16:27', '2025-08-03 05:24:46'),
(114, '', 6, NULL, '175238770161224087', 'Nepal showcased as a top travel destination in New York', 'nepal-showcased-as-a-top-travel-destination-in-new-york', NULL, NULL, '<p><strong>KATHMANDU: </strong>Nepal\'s breathtaking landscapes and rich culture were at the heart of a special interaction and networking event held in New York on July 11.</p>\n<p>Organized by the Consulate General of Nepal in collaboration with the Nepal Tourism Board (NTB) and the Pacific Asia Travel Association (PATA) New York Chapter, the event aimed to inspire US travelers to explore Nepal’s unique travel experiences.</p>\n<p>Speaking at the event, Consul General Dadhiram Bhandari highlighted the rising number of American visitors to Nepal and stressed the importance of branding the country’s natural and cultural beauty to attract more high-end travelers.</p>\n<p>Nepal’s Permanent Representative to the United Nations, Ambassador Lok Bahadur Thapa, described tourism as one of the country’s key economic sectors. He encouraged guests to help position Nepal as a destination where visitors not only discover nature and culture but also contribute to sustainability and local empowerment.</p>\n<p><img src=\"/storage/photos/1/518139968_2929984827187914_2698807876694275063_n.jpg\" alt=\"Photo Courtesy: Nepal Consulate General in New York/facebook\" width=\"650\" height=\"434\"></p>\n<p><em>Photo Courtesy: Nepal Consulate General in New York/facebook</em></p>\n<p>Travel writer and producer Erin Levi, whose article on Bardia’s Burhan Wilderness Camp was featured in TIME’s World’s Greatest Places of 2024, called Nepal one of the safest places to visit for people of all ages and genders. She also shared personal experiences from her visits to Nepal.</p>\n<p>Adding to the event’s tourism flavor, Nishchal Banskota of Nepal Tea Collective introduced the idea of “Immersive Tea Tourism.” His initiative has brought dozens of US visitors to tea estates in eastern Nepal, offering a unique way to experience the country’s landscapes and local life.</p>\n<p>PATA New York Chapter Executive Director Elizabeth Chin and her team emphasized the value of working together to promote Nepal as a must-visit destination for US travelers. They offered their support in providing more information about Nepal to interested visitors.</p>\n<p>A visual presentation showcased promotional materials from the NTB, with the Consul General pointing out that American tourists tend to stay longer and spend more in Nepal. He stressed the importance of continued joint promotion and regular outreach activities.</p>\n<p><img src=\"/storage/photos/1/515437240_2929980803854983_4586568845473015351_n.jpg\" alt=\"Photo Courtesy: Nepal Consulate General in New York/facebook\" width=\"650\" height=\"377\"></p>\n<p><em>Photo Courtesy: Nepal Consulate General in New York/facebook</em></p>\n<p>The event brought together more than fifty participants from New York’s travel, tourism, and hospitality sectors, along with Nepali entrepreneurs, media personalities, and friends of Nepal. Guests enjoyed Nepali cuisine and received locally made gift items as part of the cultural experience.</p>', 'Nepal\'s breathtaking landscapes and rich culture were at the heart of a special interaction and networking event held in New York on July 11.', '3', NULL, 101, '/storage/photos/1/images/6873507540969.jpg', 'Photo Courtesy: Nepal Consulate General in New York/facebook', '/storage/photos/1/images/687350753fc4d.jpg', 'Photo Courtesy: Nepal Consulate General in New York/facebook', '0', NULL, '0', NULL, 'Nepal\'s breathtaking landscapes and rich culture were at the heart of a special interaction and networking event held in New York on July 11.', 'Nepal showcased as a top travel destination in New York', NULL, NULL, '1', '1', 9, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-13T00:03', NULL, NULL, '2025-07-13 06:21:41', '2025-08-03 05:24:46'),
(115, '', 6, NULL, '175248448186809130', 'Kinshasa to host first World Music and Tourism Festival this July', 'kinshasa-to-host-first-world-music-and-tourism-festival-this-july', 'Three-day event in the DRC will celebrate Rumba, cultural exchange, and tourism as tools for peace and development', NULL, '<p><strong>KATHMANDU: </strong>Kinshasa, the vibrant capital of the Democratic Republic of the Congo, is set to host the inaugural World Music and Tourism Festival from 16 to 18 July 2025. With the theme “The Rumba Route for Peace,” the festival will bring together music, tourism, and cultural heritage to foster dialogue, development, and shared understanding.</p>\n<p>The event is being organized with UN Tourism as a supporting partner, recognizing the deep connection between culture, tourism, and sustainable growth.</p>\n<p>The festival will celebrate Congolese Rumba, a musical tradition that was inscribed on UNESCO’s Representative List of the Intangible Cultural Heritage of Humanity in 2021. Through performances, exhibitions, policy roundtables, and a cultural village, the festival will showcase how music can bring people together, strengthen communities, and drive local economies.</p>\n<p>The three-day programme includes:</p>\n<ul>\n<li>Roundtables on music diplomacy, artist rights, tourism branding, and youth innovation</li>\n<li>Performances by Congolese and international artists</li>\n<li>Cultural exhibitions and a Rumba-themed Gala Dinner</li>\n<li>A \"Fair Play\" Masterclass for artists and entrepreneurs</li>\n<li>Guided cultural tours in Kinshasa</li>\n</ul>\n<p>The event also aims to strengthen links between the creative sector and tourism. As Minister of Tourism Didier M’Pambia Musanga noted, music not only shapes lives but creates economic opportunities and fosters innovation and unity.</p>\n<p>Partners such as UNESCO, ARIPO, Sony Music, and Sound Diplomacy are supporting the event, alongside cultural leaders from Africa, Latin America, and Europe.</p>\n<p>UN Tourism Secretary-General Zurab Pololikashvili praised the initiative, saying, “This festival is a valuable opportunity to celebrate Congolese creativity while promoting regional cooperation and international understanding.”</p>\n<p>The Festival is open to the public, youth, professionals, and cultural enthusiasts alike. It invites everyone to discover how music and tourism together can build bridges, celebrate identity, and drive lasting peace.</p>', 'Kinshasa, the vibrant capital of the Democratic Republic of the Congo, is set to host the inaugural World Music and Tourism Festival from 16 to 18 July 2025.', '10', NULL, 102, '/storage/photos/1/images/6874cae45e240.png', 'Photo Courtesy: UN Tourism', '/storage/photos/1/images/6874cae45d053.png', 'Photo Courtesy: UN Tourism', '0', NULL, '0', NULL, 'Kinshasa, the vibrant capital of the Democratic Republic of the Congo, is set to host the inaugural World Music and Tourism Festival from 16 to 18 July 2025.', 'Kinshasa to host first World Music and Tourism Festival this July', NULL, NULL, '1', '1', 9, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-14T00:00', NULL, NULL, '2025-07-14 09:14:41', '2025-08-03 05:24:46'),
(119, '', 6, NULL, '175257234321073000', 'Dr. Basant Giri presents low-cost health research at Science Journalists’ Forum', 'dr-basant-giri-presents-low-cost-health-research-at-science-journalists-forum', 'KIAS scientist highlights innovations in drug testing, microscopy, and iodine monitoring in Nepal', NULL, '<p><strong>KATHMANDU: </strong>At a recent gathering of science journalists, researchers, and educators in Kathmandu, Dr. Basant Giri, a senior scientist at the Kathmandu Institute of Applied Sciences (KIAS), spotlighted how research in Nepal is delivering real-world health solutions. Speaking at the seventh “Meet the Scientist” event hosted by the Nepal Forum of Science Journalists (NFSJ), he emphasized the power of local innovation to address urgent health issues.</p>\n<p>Under the theme “Science That Serves: Impacting Lives Through Research in Nepal,” Dr. Giri detailed research on counterfeit drug detection, AI-assisted smartphone microscopy, face mask efficiency, and iodine content in salt. He cited data showing 13.6 percent of medical products in low- and middle-income countries are substandard or falsified, with over 100,000 deaths annually.</p>\n<p>Dr. Giri also showcased several low-cost and practical tools designed to meet Nepal’s public health needs. Among them: a paper test to detect counterfeit antidiabetic drugs costing just Rs. 50 per test, and a smartphone microscope powered by AI for parasite detection in remote areas.</p>\n<p>He also discussed findings from a large-scale citizen-science project that tested iodine levels in household salt. Results showed an average of 547 micrograms per day, more than three times the WHO-recommended amount, raising questions about potential over-iodization.</p>\n<p>Dr. Giri, whose works are published in top global science journals, shared that “science in Nepal is not easy, but it’s possible and powerful.” He stressed the importance of collaboration, creativity, and belief in the ability of science to improve lives.</p>\n<p>The event was praised by NFSJ President Rajan Pokhrel for making complex science understandable to the public, while World Federation of Science Journalists Vice President Chhatra Karki underlined the importance of such forums to strengthen science journalism in Nepal.  \"Journalists should be aware about scientific facts and findings to make story reliable.... Such program should be organized regularly to enhance the capacity of science journalists,\" Karki added.</p>', 'At a recent gathering of science journalists, researchers, and educators in Kathmandu, Dr. Basant Giri, a senior scientist at the Kathmandu Institute of Applied Sciences (KIAS), spotlighted how research in Nepal is delivering real-world health solutions.', '9', NULL, 104, '/storage/photos/1/images/687621b73fc9a.jpeg', NULL, '/storage/photos/1/images/687621b73ec35.jpeg', NULL, '0', NULL, '0', NULL, 'At a recent gathering of science journalists, researchers, and educators in Kathmandu, Dr. Basant Giri, a senior scientist at the Kathmandu Institute of Applied Sciences (KIAS), spotlighted how research in Nepal is delivering real-world health solutions.', 'Dr. Basant Giri presents low-cost health research at Science Journalists’ Forum', NULL, NULL, '1', '1', 13, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-15T00:00', NULL, NULL, '2025-07-15 09:39:03', '2025-08-03 05:24:46'),
(120, '', 6, NULL, '175257302620260689', 'Rasuwagadhi flood disrupts travel and trade as experts urge better monitoring of Himalayan hazards', 'rasuwagadhi-flood-disrupts-travel-and-trade-as-experts-urge-better-monitoring-of-himalayan-hazards', 'Flash flood damages key tourism route and cross-border infrastructure; scientists warn of rising glacial lake risks', NULL, '<p><strong>KATHMANDU: </strong>A devastating flash flood that entered Nepal through the Rasuwagadhi border point early on July 8 has left at least 20 people missing and caused major damage to cross-border trade and infrastructure in northern Rasuwa. Among the missing are three Nepal Police personnel, six Chinese nationals, and 11 Nepali citizens.</p>\n<p>The flood, which struck around 3:00 AM, swept away the Miteri Bridge, a vital cross-border link to China, and damaged the Rasuwagadhi Hydropower Project, customs office, and dozens of electric vehicles and trucks. Travel and trade along the Syafrubesi–Rasuwagadhi road remain suspended, cutting off access to the Langtang region and nearby trekking areas.</p>\n<p>Rescue teams, including the Nepali Army, police, and volunteers, having rescued 55 people in the aftermath of the flood. High alert remains in place as continued rainfall in Tibet raises the risk of further flooding.</p>\n<p>While early reports had speculated about heavy rainfall, experts from the International Centre for Integrated Mountain Development (ICIMOD) say extreme rain was not the trigger. Instead, a glacial lake breach at the Purepu Glacier—first identified as a small pond in late 2024—has been confirmed as the flood source. The lake expanded rapidly before bursting.</p>\n<p>ICIMOD scientists warn that the Hindu Kush Himalaya region is seeing an unprecedented rise in glacial-origin floods. Small, short-lived supraglacial lakes, often invisible in standard satellite imagery, are now triggering deadly events. The Rasuwa and Upper Mustang floods occurred just 24 hours apart.</p>\n<p>Despite efforts underway through UNDP and Asian Development Bank-supported projects, ICIMOD says much more needs to be done to safeguard mountain communities and critical tourism infrastructure from these unpredictable hazards.</p>\n<p>\"We\'re talking about a huge expanse of terrain where these sorts of lakes can develop, and the monitoring data and method to keep on top of pace of changes we\'re now seeing simply does not yet exist,\" says Qianggong Zhang, head of Climate and Environmental Risks at ICIMOD.</p>\n<p>At present, only two lakes-Imja and Tsho Rolpa-have early warning systems. The absence of real-time monitoring for hundreds of smaller lakes leaves mountain communities exposed, he added.</p>\n<p>The tourism and trekking sector, already sensitive to road access and weather hazards, faces added pressure as these new types of glacial floods become more frequent. Experts are calling for urgent investment in monitoring high-altitude lakes, updating hazard maps, and expanding early warning systems beyond just a few known lakes like Imja and Tsho Rolpa.</p>', 'A devastating flash flood that entered Nepal through the Rasuwagadhi border point early on July 8 has left at least 20 people missing and caused major damage to cross-border trade and infrastructure in northern Rasuwa. Among the missing are three Nepal Police personnel, six Chinese nationals, and 11 Nepali citizens.', '5', NULL, 105, '/storage/photos/1/images/6876246210bc0.jpeg', 'Photo Courtesy: Nepali Army/facebook', '/storage/photos/1/images/68762462107af.jpeg', 'Photo Courtesy: Nepali Army/facebook', '0', NULL, '0', NULL, 'A devastating flash flood that entered Nepal through the Rasuwagadhi border point early on July 8 has left at least 20 people missing and caused major damage to cross-border trade and infrastructure in northern Rasuwa. Among the missing are three Nepal Police personnel, six Chinese nationals, and 11 Nepali citizens.', 'Rasuwagadhi flood disrupts travel and trade as experts urge better monitoring of Himalayan hazards', NULL, NULL, '1', '1', 14, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-15T00:00', NULL, NULL, '2025-07-15 09:50:26', '2025-08-03 05:24:46'),
(122, '', 6, NULL, '175257687835836083', 'Upper Mustang GLOF sparks alarm over growing risk from high-altitude lakes', 'upper-mustang-glof-sparks-alarm-over-growing-risk-from-high-altitude-lakes', NULL, NULL, '<p><em>\"Recent glacial lake outburst destroyed bridges, disrupted travel, and highlights urgent need for early warning systems in Nepal’s mountain regions\"</em></p>\n<p><strong>KATHMANDU: </strong>A sudden glacial lake outburst flood (GLOF) in Upper Mustang has renewed concerns over the increasing threat posed by high-altitude glacial lakes in Nepal. </p>\n<p>The flood, which occurred on July 8, was caused by the rapid drainage of a seasonal ice-dammed lake at 5,900 meters near an unnamed glacier feeding the Chhuhama River, a tributary of the Kali Gandaki.</p>\n<p>According to a Rapid Hazard and Risk Assessment published by HiRISK, the lake had grown to 0.016 square kilometers before draining subglacially over 500 meters. The resulting flood damaged four bridges and left sediment deposits stretching 35 kilometers downstream. Damages have been estimated at Rs 15 million.</p>\n<p>Residents in Chumjung and Lo Manthang spotted the flood early and warned others, allowing for timely evacuation and preventing serious casualties.</p>\n<p>Experts warn the region remains vulnerable to further events due to loose sediments and the presence of several similar ice-marginal lakes. These lakes form during warmer months and are difficult to detect using common satellite tools, making real-time monitoring more important than ever.</p>\n<p>This GLOF ranks as the third highest documented in High Mountain Asia and comes just hours after a similar flood struck Rasuwagadhi in Rasuwa district, sweeping away the Miteri Bridge and leaving at least 20 people missing.</p>\n<p>The back-to-back floods have prompted urgent calls from scientists and agencies such as ICIMOD for better early warning systems and climate resilience planning. Currently, only a few glacial lakes in Nepal, like Imja and Tsho Rolpa, are equipped with early warning infrastructure.</p>\n<p>With glacial lakes forming even at elevations above 6,000 meters, and rising temperatures accelerating glacier melt, experts say Nepal must invest in high-resolution monitoring and preparedness to protect mountain communities and tourism routes in the Himalayas.</p>', 'A sudden glacial lake outburst flood (GLOF) in Upper Mustang has renewed concerns over the increasing threat posed by high-altitude glacial lakes in Nepal.', '5', NULL, 106, '/storage/photos/1/images/6876344e90a0b.png', 'Photo Courtesy: Carsten.nebel/ Wikipedia', '/storage/photos/1/images/6876344e90214.png', 'Photo Courtesy: Carsten.nebel/ Wikipedia', '0', NULL, '0', NULL, 'A sudden glacial lake outburst flood (GLOF) in Upper Mustang has renewed concerns over the increasing threat posed by high-altitude glacial lakes in Nepal.', 'Upper Mustang GLOF sparks alarm over growing risk from high-altitude lakes', NULL, NULL, '1', '1', 37, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-15', NULL, NULL, '2025-07-15 10:54:38', '2025-08-03 05:24:46'),
(129, '', 6, NULL, '175273170719294276', 'Nepal promotes tourism and business potential at networking event in Bahrain', 'nepal-promotes-tourism-and-business-potential-at-networking-event-in-bahrain', 'Embassy of Nepal hosts successful promotional event in Manama to boost tourism, investment, and bilateral ties', NULL, '<p><strong>KATHMANDU: </strong>In a vibrant effort to promote Nepal’s tourism and investment prospects, the Embassy of Nepal in Manama, Bahrain, organized a “Nepal Tourism and Business Networking Event” on 13 July 2025 at the Crowne Plaza, Manama. </p>\n<p>The event brought together government officials, business leaders, tour operators, investors, journalists, and Nepali well-wishers to explore deeper economic and tourism ties between Nepal and Bahrain.</p>\n<p><img src=\"/storage/photos/1/25f1be2e-d4db-454d-9cbe-84868579b36b%20(1).jpeg\" alt=\"\" width=\"800\" height=\"601\"></p>\n<p>Ambassador Tirtha Raj Wagle, in his welcome address, emphasized the untapped opportunities for collaboration between the two countries. He proposed the creation of a Nepal-Bahrain Business and Friendship Forum and highlighted Nepal’s growing popularity among Gulf-region travelers. Stressing the need for improved air connectivity, he underscored Nepal’s diverse tourism offerings, from adventure and culture to trade and investment opportunities.</p>\n<p>Deputy Chief of Mission Sujana Aryal presented on Nepal’s tourism potential and investment climate, sharing key contacts for those interested in pursuing opportunities.</p>\n<p>The event featured displays of traditional Nepali musical instruments, woodcrafts, and promotional materials showcasing Nepal’s attractions. Videos highlighting Nepal’s tourism, as well as Nepali products like tea, coffee, pashmina, herbs, and spices, were also played.</p>\n<p><img src=\"/storage/photos/1/4681c504-8fb9-4471-a661-24737c43d676.jpeg\" alt=\"\" width=\"800\" height=\"640\"></p>\n<p>Distinguished guests included MP Mohamed Husain Janahi of the Bahrain Parliament, officials from the Bahrain Chamber, Bahrain Businessmen’s Association, and the Bahrain SME Society. Anju Sharma Marasini from Nepal Airlines’ Dammam office was also in attendance.</p>\n<p>Guests received Nepali tea, brochures, and photographs promoting tourism. The evening concluded with a Nepali dinner, giving attendees a taste of Nepal’s culinary culture. The event, attended by around 100 participants, was emceed by Third Secretary Deep Raj Joshi.</p>', 'In a vibrant effort to promote Nepal’s tourism and investment prospects, the Embassy of Nepal in Manama, Bahrain, organized a “Nepal Tourism and Business Networking Event” on 13 July 2025 at the Crowne Plaza, Manama.', '3', NULL, 107, '/storage/photos/1/images/6878903bef67e.jpeg', 'Photo Courtesy: Embassy of Nepal, in Manama, Kingdom of Bahrain', '/storage/photos/1/images/6878903bee5f9.jpeg', 'Photo Courtesy: Embassy of Nepal, in Manama, Kingdom of Bahrain', '0', NULL, '0', NULL, 'In a vibrant effort to promote Nepal’s tourism and investment prospects, the Embassy of Nepal in Manama, Bahrain, organized a “Nepal Tourism and Business Networking Event” on 13 July 2025 at the Crowne Plaza, Manama.', 'Nepal promotes tourism and business potential at networking event in Bahrain', NULL, NULL, '1', '1', 7, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-17T11:34', NULL, NULL, '2025-07-17 05:55:07', '2025-08-03 05:24:46'),
(130, '', 6, NULL, '175273218653946810', 'Nepal highlights tourism opportunities at promotion seminar in Hong Kong', 'nepal-highlights-tourism-opportunities-at-promotion-seminar-in-hong-kong', 'Event highlights Nepal’s natural charm, calls for innovation and diaspora engagement in tourism growth', NULL, '<p><strong>KATHMANDU:</strong> The Consulate-General of Nepal in Hong Kong hosted the Nepal Tourism Promotion Seminar 2025 on July 15, bringing together local tourism representatives, academics, and community leaders to discuss how Nepal’s tourism offerings can better connect with the interests of Hong Kong travellers.</p>\n<p>Professor Kaye Chon, Dean of the School of Hotel and Tourism Management at Hong Kong Polytechnic University, was the special guest. Sharing his personal experiences visiting Nepal, he praised the country’s natural beauty and cultural richness, while encouraging further development in tourism infrastructure and innovation.</p>\n<p><img src=\"/storage/photos/1/WhatsApp%20Image%202025-07-15%20at%2021.13.56_44eb9b81.jpg\" alt=\"\" width=\"800\" height=\"535\"></p>\n<p>A panel discussion on the theme “Harmonising Nepal tourism products to Hong Kong tourists’ priorities” featured tourism and hospitality experts including Prof. Catherine Cheung, Prof. Ada Lo, and Prof. Roshis Krishna Shrestha.</p>\n<p>They discussed tourist preferences, use of AI and digital platforms in tourism entrepreneurship, and the importance of diversifying tourism beyond traditional attractions. The discussion was moderated by Consul Satish Gurung.</p>\n<p><img src=\"/storage/photos/1/WhatsApp%20Image%202025-07-15%20at%2021.14.03_c266e2ef%20(1).jpg\" alt=\"\" width=\"800\" height=\"535\"></p>\n<p>Consul-General Dr. Bindeswar Prasad Lekhak emphasized the opportunities in Nepal’s tourism sector and called on the Nepali diaspora in Hong Kong to play an active role in promoting tourism and investing in Nepal.</p>\n<p>Brief presentations were also made by  Migee K C, Country Manager for Nepal Airlines in Hong Kong, and Prakash Pun, a known tourism promoter for Nepal in the region.</p>\n<p><img src=\"/storage/photos/1/WhatsApp%20Image%202025-07-15%20at%2021.14.04_2a36d4ad.jpg\" alt=\"\" width=\"800\" height=\"534\"></p>\n<p>The event was attended by travel and hospitality professionals, academics, and community representatives from across Hong Kong, contributing to an open exchange of ideas on enhancing Nepal’s visibility as a preferred destination.</p>', 'The Consulate-General of Nepal in Hong Kong hosted the Nepal Tourism Promotion Seminar 2025 on July 15, bringing together local tourism representatives, academics, and community leaders to discuss how Nepal’s tourism offerings can better connect with the interests of Hong Kong travellers.', '3', NULL, 108, '/storage/photos/1/images/6878921a986b7.jpg', 'Photo Courtesy: Consulate-General of Nepal, Hong Kong', '/storage/photos/1/images/6878921a9842f.jpg', 'Photo Courtesy: Consulate-General of Nepal, Hong Kong', '0', NULL, '0', NULL, 'The Consulate-General of Nepal in Hong Kong hosted the Nepal Tourism Promotion Seminar 2025 on July 15, bringing together local tourism representatives, academics, and community leaders to discuss how Nepal’s tourism offerings can better connect with the interests of Hong Kong travellers.', 'Nepal highlights tourism opportunities at promotion seminar in Hong Kong', NULL, NULL, '1', '1', 58, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-17T11:43', NULL, NULL, '2025-07-17 06:03:06', '2025-08-03 05:24:46'),
(133, '', 6, NULL, '175275702473279125', 'NTB announces Rs 1.59 billion tourism budget for 2082/83', 'ntb-announces-rs-159-billion-tourism-budget-for-208283', '\"Board prioritises infrastructure, global promotion, and regional tourism events in landmark early announcement\"', NULL, '<p><strong>KATHMANDU: </strong>The Nepal Tourism Board (NTB) has unveiled a budget of Rs 1.59 billion for the fiscal year 2082/83, placing a strong emphasis on improving tourism infrastructure, expanding global promotions, and preparing for emergencies. </p>\n<p>Highlights of the budget include over Rs 436 million for tourism market promotion, Rs 129.5 million for communications and PR, Rs 26.7 million for research, planning, and monitoring, and Rs 186.3 million for resource development. A separate Rs 91.9 million has been allocated to manage and monitor the TIMS system, while over Rs 116 million will go to the Gandaki Province office in Pokhara and Rs 111 million for regional and international offices.</p>\n<p>NTB will continue to represent Nepal at global travel fairs such as WTM London, ITB Berlin, ATM Dubai, Tourism Expo Japan (JATA) 2025, ITB China 2026, OTM Mumbai, SATTE New Delhi, and launch sales missions across ASEAN, India, China, and South Asia. Branding campaigns will tap into diaspora tourism, film tie-ups, digital media, and influencer marketing, with PR agencies being hired in key markets.</p>\n<p>Regional activities are also getting a boost, with programs like the Pokhara Street Festival, Pokhara Travel Mart, and tourism trail development included in this year’s plans. In the tourism assets and resource development which includes Namaste Center construction, trail signage, joint post construction at Sagarmatha National Park, trail improvements, cultural event support, training programs, and tourism infrastructure development. NTB also plans to strengthen its presence with new offices in Lumbini, Sudurpaschim, and India.</p>\n<p>Special events such as the Buddhist International Travel Mart, Himalayan Travel Mart, Adventure Travel Mart, and Safari Tourism Mart are also on the calendar, reflecting NTB’s push for diversified and sustainable tourism growth.</p>\n<p>This is the first time NTB has presented its annual budget at the start of the fiscal year, marking a notable step toward better planning and execution, according to Rishi Ram Bhandari, coordinator of the budget formation sub-committee. This early announcement aims to ensure timely rollout of programs and increased efficiency.</p>', 'The Nepal Tourism Board (NTB) has unveiled a budget of Rs 1.59 billion for the fiscal year 2082/83, placing a strong emphasis on improving tourism infrastructure, expanding global promotions, and preparing for emergencies.', '6', NULL, 110, '/storage/photos/1/images/6878f320e4612.jpeg', 'Photo: Ness', '/storage/photos/1/images/6878f320e2ae4.jpeg', 'Photo: Ness', '0', NULL, '0', NULL, 'The Nepal Tourism Board (NTB) has unveiled a budget of Rs 1.59 billion for the fiscal year 2082/83, placing a strong emphasis on improving tourism infrastructure, expanding global promotions, and preparing for emergencies.', 'NTB announces Rs 1.59 billion tourism budget for 2082/83', NULL, NULL, '1', '1', 63, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-17T18:39', NULL, NULL, '2025-07-17 12:57:04', '2025-08-03 05:24:46');
INSERT INTO `cl_news` (`id`, `author`, `content_writer`, `template`, `uri`, `news_title`, `slug`, `sub_title`, `supporting_title`, `news_content`, `news_excerpt`, `news_type`, `news_category`, `ordering`, `news_banner`, `banner_caption`, `news_thumbnail`, `thumbnail_caption`, `thumbnail_status`, `news_video`, `video_status`, `meta_keyword`, `meta_description`, `meta_title`, `rough`, `custom_link`, `status`, `published`, `visiter`, `is_specialnews`, `is_headline`, `is_breaking_news`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `lang`, `date`, `hour`, `minute`, `created_at`, `updated_at`) VALUES
(136, '', 6, NULL, '175283812955790690', 'Hotel Yak & Yeti wins Tripadvisor Travellers’ Choice Award 2025', 'hotel-yak-yeti-wins-tripadvisor-travellers-choice-award-2025', NULL, NULL, '<p><strong>KATHMANDU:</strong> Hotel Yak &amp; Yeti, a celebrated luxury heritage hotel nestled in the heart of Kathmandu, has been honored with the Tripadvisor Travellers’ Choice Award 2025, placing it among the top 10% of hotels worldwide based on consistent excellence in guest reviews and ratings over the past year.</p>\n<p>General Manager Gopinath Gopalan expressed gratitude to the hotel’s global guests and credited the achievement to the passion of the Yak &amp; Yeti team. “This award reflects the timeless elegance and unique charm of our hotel, and we thank our guests for their continued trust,” he said.</p>\n<p>Housed in a historic Rana palace and surrounded by lush gardens, Hotel Yak &amp; Yeti offers 241 well-appointed rooms, refined dining experiences, and top-tier event and conference facilities. From fine-dining at The Chimney, bold Indian flavours at Spice Room, to relaxed sophistication at Lounge 77, the hotel has long been a favorite of leisure and business travelers alike.</p>\n<p>The recognition adds to the hotel’s growing list of accolades and reaffirms its place as a premier destination blending Nepali heritage with global standards of hospitality.</p>\n<p> </p>', 'Hotel Yak & Yeti, a celebrated luxury heritage hotel nestled in the heart of Kathmandu, has been honored with the Tripadvisor Travellers’ Choice Award 202', '3', NULL, 113, '/storage/photos/1/images/687a2ff18891a.jpeg', 'Photo Courtesy: Yak and Yeti Hotel', '/storage/photos/1/images/687a3042efca4.jpeg', 'Photo Courtesy: Yak and Yeti Hotel', '0', NULL, '0', NULL, 'Hotel Yak & Yeti, a celebrated luxury heritage hotel nestled in the heart of Kathmandu, has been honored with the Tripadvisor Travellers’ Choice Award 202', 'Hotel Yak & Yeti wins Tripadvisor Travellers’ Choice Award 2025', NULL, NULL, '1', '1', 6, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-06-21T17:12', NULL, NULL, '2025-07-18 11:28:49', '2025-08-03 05:24:46'),
(137, '', 6, NULL, '175283984486517759', 'Kathmandu earns triple honors in Tripadvisor’s 2025 global travel rankings', 'kathmandu-earns-triple-honors-in-tripadvisors-2025-global-travel-rankings', 'The capital city is listed among Top World Destinations, Best Solo Travel Spots, and Best Cultural Cities', NULL, '<p><strong>KATHMANDU:</strong> In a remarkable international recognition, Kathmandu has earned three major accolades in the Tripadvisor Travelers’ Choice Awards Best of the Best 2025.</p>\n<p>The capital has been listed among the Top 25 World Destinations, ranked in the Best Solo Travel, World category, and placed 7th in the Best Culture, World list.</p>\n<p>Tripadvisor’s prestigious Best of the Best recognition is awarded to fewer than 1% of its 8 million listings, based on the highest volume of outstanding traveler reviews and ratings collected over the past year.</p>\n<p>“These destinations are our top spots for good reason, they’ve got everything travelers are looking for and more,” notes the Tripadvisor website.</p>\n<p>Kathmandu impressed global travelers with its blend of timeless heritage, spiritual atmosphere, and local warmth, qualities that make it especially appealing for solo explorers and cultural enthusiasts alike.</p>\n<p>Tripadvisor highlights Kathmandu as a city surrounded by a valley of ancient shrines, monuments, and vibrant villages. </p>\n<p>\"Mingle with locals and animals amid Durbar Square’s monuments, or join mountain trekkers in the bustling Thamel District. Explore shops for exquisite work by local artisans, carpets and paper prints are specialties,\" it noted.</p>\n<p>Solo travelers particularly enjoy wandering through Durbar Square, shopping for handmade carpets and paper art, and embarking on multi-day hikes from the bustling Thamel district.</p>\n<p>In the Top 25 World Destinations category, Kathmandu ranks 21st, below Edinburgh and New Delhi, with London, Bali, and Dubai taking the top spots. </p>\n<p>For Solo Travel – World, it ranks just below Seoul, South Korea. </p>\n<p>Meanwhile, in the Best Culture – World category, Kathmandu is placed at No. 7, reflecting its deep cultural roots and heritage appeal.</p>', 'In a remarkable international recognition, Kathmandu has earned three major accolades in the Tripadvisor Travelers’ Choice Awards Best of the Best 2025.', '3', NULL, 114, '/storage/photos/1/images/687a36a49d256.png', 'Photo Courtesy: Trip Advisor', '/storage/photos/1/images/687a36a49c588.png', 'Photo Courtesy: Trip Advisor', '0', NULL, '0', NULL, 'In a remarkable international recognition, Kathmandu has earned three major accolades in the Tripadvisor Travelers’ Choice Awards Best of the Best 2025.', 'Kathmandu earns triple honors in Tripadvisor’s 2025 Global Travel rankings', NULL, NULL, '1', '1', 614, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-18T17:40', NULL, NULL, '2025-07-18 11:57:24', '2025-08-03 05:24:46'),
(138, '', 6, NULL, '175299036326906510', 'Call to integrate climate change strategies into annual policies', 'call-to-integrate-climate-change-strategies-into-annual-policies', NULL, NULL, '<div>\n<div><strong>KATHMANDU: </strong>In a significant move aimed at enhancing climate resilience across Nepal, the Ministry of Federal Affairs and General Administration (MoFAGA) has formally requested all 753 local governments to incorporate national goals and programs focused on climate change adaptation and mitigation into their annual policies and plans. This initiative follows a directive from the Office of the Prime Minister and Council of Ministers, underlining the urgency of addressing climate change at the local governance level.<br><br>As communities across Nepal face increasing threats from climate change, including erratic monsoon patterns, rising temperatures, and extreme weather events, the MoFAGA\'s directive serves as a crucial step in fostering local-level action. The integration of climate-related strategies into local policies is expected to empower municipalities to tailor responses to their unique environmental challenges, ensuring that national goals resonate with ground realities.<br><br>According to the MoFAGA, local governments play a pivotal role in implementing climate change policies. By aligning their plans with national goals, we not only strengthen local resilience but also contribute to the broader vision of sustainable development in Nepal. The MoFAGA\'s request emphasizes the importance of local engagement in tackling climate issues that directly impact communities, such as food security, water management, and disaster preparedness. By integrating climate adaptation and mitigation strategies into their policies, they can develop tailored solutions that are more effective than one-size-fits-all approaches.<br><br>The effectiveness of this initiative will depend on the resources and training available to local governments. Many local bodies lack the technical expertise and financial resources required to implement comprehensive climate strategies. The government must ensure that these entities are adequately supported to make meaningful progress.<br><br>The request from MoFAGA is also aligned with Nepal’s commitments to international climate agreements, including the Paris Agreement and the Sendai Framework for Disaster Risk Reduction. By embedding climate goals into local governance, the country seeks to enhance resilience and reduce vulnerability among its population, particularly in rural areas where communities are often the most affected by climatic shifts.<br><br>It a;so marks a vital commitment to addressing climate change at the grassroots level. By aligning local policies with national goals, Nepal aims to create a coordinated and comprehensive approach to climate resilience that empowers communities, supports sustainable development, and ultimately safeguards the environment for future generations, said the MOFAGA.</div>\n</div>', 'In a significant move aimed at enhancing climate resilience across Nepal, the Ministry of Federal Affairs and General Administration (MoFAGA) has formally requested all 753 local governments to incorporate national goals and programs focused on climate change adaptation and mitigation into their annual policies and plans.', '5', NULL, 115, '/storage/photos/1/images/687c829bc383b.jpg', 'Ministry of Federal Affairs and General Administration (MoFAGA)', '/storage/photos/1/images/687c829bc32ba.jpg', 'Ministry of Federal Affairs and General Administration (MoFAGA)', '0', NULL, '0', NULL, 'In a significant move aimed at enhancing climate resilience across Nepal, the Ministry of Federal Affairs and General Administration (MoFAGA) has formally requested all 753 local governments to incorporate national goals and programs focused on climate change adaptation and mitigation into their annual policies and plans.', 'Call to integrate climate change strategies into annual policies', NULL, NULL, '1', '1', 8, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-20T11:28', NULL, NULL, '2025-07-20 05:46:03', '2025-08-03 05:24:46'),
(139, '', 6, NULL, '175299094687983137', 'Saurya Airlines crash report submitted after year-long probe', 'saurya-airlines-crash-report-submitted-after-year-long-probe', 'Tourism Ministry vows to act on probe findings as European Commission extends air safety restrictions for 12th year', NULL, '<p><strong>KATHMANDU: </strong>The Ministry of Culture, Tourism and Civil Aviation has received the final report from the investigation committee formed to probe the Saurya Airlines crash that occurred near the Tribhuvan International Airport on July 24, 2023.</p>\n<p>The report, submitted nearly a year after the committee’s formation, was handed over by Chairperson Ratish Chandra Lal Suman to Minister Badri Prasad Pandey amid a formal ceremony at the Ministry on Friday.</p>\n<p>Minister Pandey noted that the report was submitted without any reservations and assured that the Ministry would implement its recommendations. The Ministry made the findings public on its official website shortly after receiving the document.</p>\n<p>The Saurya Airlines aircraft (9N-AME) was en route from Kathmandu to Pokhara for base maintenance when it crashed near the runway, claiming the lives of 18 people onboard. Remarkably, pilot Manish Shakya survived the otherwise fatal incident.</p>\n<p>Following the crash, the government had immediately formed an investigative committee on the same day under the leadership of former Director General Suman. </p>\n<p>The final report is expected to inform future aviation safety protocols and policies, a crucial aspect for ensuring safe air travel in Nepal’s challenging terrain as the <br>Nepal’s aviation sector continues to face international scrutiny, with the European Commission (EC) continuing its ban on all Nepali airlines from operating in EU airspace for 12 consecutive years.</p>\n<p>The EC has cited the need for structural reforms, particularly the separation of regulatory and operational functions within the Civil Aviation Authority of Nepal (CAAN). The ban covers all types of flights, including scheduled, non-scheduled, charter, and repatriation flights.</p>', 'The Ministry of Culture, Tourism and Civil Aviation has received the final report from the investigation committee formed to probe the Saurya Airlines crash that occurred near the Tribhuvan International Airport on July 24, 2023.', '4', NULL, 116, '/storage/photos/1/images/687c8548b9423.png', 'Photo Courtesy: Wikipedia', '/storage/photos/1/images/687c8548b9021.png', 'Photo Courtesy: Wikipedia', '0', NULL, '0', NULL, 'The Ministry of Culture, Tourism and Civil Aviation has received the final report from the investigation committee formed to probe the Saurya Airlines crash that occurred near the Tribhuvan International Airport on July 24, 2023.', 'Saurya Airlines crash report submitted after year-long probe', NULL, NULL, '1', '1', 14, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-20T11:39', NULL, NULL, '2025-07-20 05:55:46', '2025-08-03 05:24:46'),
(140, '', 6, NULL, '175299538812995117', 'Sashko Kedev becomes first Macedonian to summit all 14 peaks above 8,000m', 'sashko-kedev-becomes-first-macedonian-to-summit-all-14-peaks-above-8000m', 'Imagine Nepal-led Gasherbrum I 2025 expedition achieves milestone as climbers from Macedonia, China, and Nepal reach summit', NULL, '<p><strong>KATHMANDU:</strong> Dr. Sashko Kedev has become the first climber from Macedonia to scale all 14 of the world’s 8,000-meter peaks, following the successful summit of Gasherbrum I (G1) on July 20, 2025. The climb was led by Imagine Nepal, a prominent Nepali expedition company.</p>\n<p>The summit team also included Chinese climber Wang Zhong and renowned Nepali high-altitude guides Dawa Gyalje Sherpa and Ngima Nuru Sherpa, with the ascent taking place at 10:44 AM PKT, according to Mingma G Sherpa, Managing Director of Imagine Nepal.</p>\n<p>With the ascent of G1, which stands at 8,080 meters, Dr. Kedev has now completed the full list of the 14 eight-thousanders, including Everest, K2, Kanchenjunga, Lhotse, Makalu, Cho Oyu, Dhaulagiri, Manaslu, Nanga Parbat, Annapurna, Shishapangma, Broad Peak, Gasherbrum II, Mingma G added.</p>\n<p>Chinese climber Wang Zhong also made a significant stride toward his own 14-peak goal. With G1, he has now climbed nine of the world’s highest mountains, with five more to go, Imagine Nepal stated.</p>\n<p>For Dawa Gyalje Sherpa, this marked his second ascent of Gasherbrum I. Dawa, from Nepal’s Rolwaling region, completed all 14 eight-thousanders in October 2024 and has an impressive record of 16 Everest summits, among others.</p>\n<p>Ngima Nuru Sherpa, from Thame village, reached his 11th eight-thousander with this climb. He now has three peaks left—Gasherbrum II, Dhaulagiri, and Broad Peak—to complete the 14-peak challenge.</p>', 'Dr. Sashko Kedev has become the first climber from Macedonia to scale all 14 of the world’s 8,000-meter peaks, following the successful summit of Gasherbrum I (G1) on July 20, 2025.', '2,4', NULL, 116, '/storage/photos/1/images/687c963c8f9f7.jpg', 'Photo Courtesy: Imagine Nepal/facebook', '/storage/photos/1/images/687c963c8f759.jpg', 'Photo Courtesy: Imagine Nepal/facebook', '0', NULL, '0', NULL, 'Dr. Sashko Kedev has become the first climber from Macedonia to scale all 14 of the world’s 8,000-meter peaks, following the successful summit of Gasherbrum I (G1) on July 20, 2025.', 'Sashko Kedev becomes first Macedonian to summit all 14 peaks above 8,000m', NULL, NULL, '1', '1', 21, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-20T12:52', NULL, NULL, '2025-07-20 07:09:48', '2025-08-03 05:24:46'),
(141, '', 6, NULL, '175299625022389578', 'Double-amputee Gurkha veteran Hari Budha Magar summits Mt. Olympus in Greece', 'double-amputee-gurkha-veteran-hari-budha-magar-summits-mt-olympus-in-greece', 'Inspirational climber continues disability awareness mission with ascent of Greece’s highest peak', NULL, '<p><strong>KATHMANDU:</strong> Hari Budha Magar, a former British Gurkha soldier and double above-knee amputee, has become the first person with his condition to summit Mt. Olympus, the highest peak in Greece.</p>\n<p>Magar, 43, who lost both legs to an IED blast in Afghanistan in 2010, continues to break barriers in mountaineering to raise awareness about disability. </p>\n<p>“I don’t climb for records, name and money,” he said. \"The purpose of climbing Mt. Olympus was also to make awareness of disability and inspire others to climb their own mountains and conquer their own dreams, I believe that I did that.\"</p>\n<p>\"No mountain is too small &amp; easy for for me, every step is a torturous journey but I believe it’s worth it,\" Magar said.</p>\n<p>Born in Nepal’s remote Rolpa district,  and now a resident of Canterbury, UK, Magar has already completed numerous major climbs around the world. </p>\n<p>Magar previously made headlines as the first double above-knee amputee to summit Mount Everest, in May 2023. He has also climbed Mera Peak, Surya Kunda, Thorong La Pass, Mt Blanc, and Ben Nevis using specially designed short prosthetic legs.</p>\n<p>An ambassador for the Gurkha Welfare Trust, Magar was recently honoured with the Member of the Order of the British Empire (MBE) and won the Inspiration Award at the Soldiering On Awards 2024 through public vote.</p>\n<p>Hari Magar’s latest feat was celebrated by the UK-based nonprofit Blesma – The Limbless Veterans, which wrote: “You continue to inspire us all, Hari.”</p>\n<p>From the Himalayas to Europe’s peaks, Magar’s story continues to motivate trekkers, veterans, and individuals with physical challenges across the world.</p>', 'Hari Budha Magar, a former British Gurkha soldier and double above-knee amputee, has become the first person with his condition to summit Mt. Olympus, the highest peak in Greece.', '2', NULL, 118, '/storage/photos/1/images/687c999aea0a9.jpg', 'Photo Courtesy: Blesma, The Limbless Veterans /facebook', '/storage/photos/1/images/687c99ad4e773.jpg', 'Photo Courtesy: Blesma, The Limbless Veterans /facebook', '0', NULL, '0', NULL, 'Hari Budha Magar, a former British Gurkha soldier and double above-knee amputee, has become the first person with his condition to summit Mt. Olympus, the highest peak in Greece.', 'Double-amputee Gurkha veteran Hari Budha Magar summits Mt. Olympus in Greece', NULL, NULL, '1', '1', 22, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-20T13:06', NULL, NULL, '2025-07-20 07:24:10', '2025-08-03 05:24:46'),
(145, '', 6, NULL, '175317671130296856', '‘Kailash Kora’ recounts pilgrimage experience to sacred Kailash Mansarovar', 'kailash-kora-recounts-pilgrimage-experience-to-sacred-kailash-mansarovar', 'New book offers cultural, spiritual, and logistical insights into the revered journey through Nepal', NULL, '<p><strong>KATHMANDU:</strong> Travel writer Rajendraman Dangol has released a new memoir, Kailash Kora, which recounts his spiritual and physical journey to Kailash Mansarovar, one of Asia’s holiest pilgrimage sites.</p>\n<p>Published by Nepalaya, the 158-page book presents a narrative blend of travel experience, spiritual reflection, and practical advice for those planning the Kailash Yatra via Nepal. The memoir comes at a time when pilgrimage traffic to the site is increasing steadily, especially via routes accessible from Nepal.</p>\n<p>Dangol, who undertook the two-week journey last year, said the book attempts to present “the spiritual essence and geographic truths of the origins of four great rivers: Brahmaputra, Sutlej, Indus, and Karnali.”</p>\n<p>Prominent pilgrimage tour operator Jyoti Adhikari described Kailash Kora as a work that “transcends words,” highlighting how past journeys by noted personalities like Narayana Wagle and Amrit Gurung have deepened public appreciation for the yatra.</p>\n<p>Known for his previous works including Kanchanjunga Lai Niyalda, Dangol’s writing is part of Nepal’s school curriculum and has earned him recognition, including a Padmashree Literary Award nomination.</p>\n<p>The book includes 11 chapters and route maps, is priced at Rs 395, and is now available globally through Amazon and locally on Thuprai.com in print and digital formats.</p>', 'Travel writer Rajendraman Dangol has released a new memoir, Kailash Kora, which recounts his spiritual and physical journey to Kailash Mansarovar, one of Asia’s holiest pilgrimage sites.', '3', NULL, 121, '/storage/photos/1/Kailash Kora.png', NULL, '/storage/photos/1/Kailash Kora.png', NULL, '0', NULL, '0', NULL, 'Travel writer Rajendraman Dangol has released a new memoir, Kailash Kora, which recounts his spiritual and physical journey to Kailash Mansarovar, one of Asia’s holiest pilgrimage sites.', '‘Kailash Kora’ recounts pilgrimage experience to sacred Kailash Mansarovar', NULL, NULL, '1', '1', 9, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-22T15:13', NULL, NULL, '2025-07-22 09:31:51', '2025-08-03 05:24:46'),
(146, '', 6, NULL, '175317933274304221', 'Greenpeace urges 75% cut in plastic production to avert public health crisis', 'greenpeace-urges-75-cut-in-plastic-production-to-avert-public-health-crisis', 'New report reveals over 50 million people globally face toxic air pollution from plastic-linked petrochemical facilities', NULL, '<p><strong>KATHMANDU: </strong>A new Greenpeace International report has found that over 50 million people across 11 countries are at risk of breathing hazardous air pollutants released by petrochemical facilities linked to plastic production—prompting renewed calls to drastically cut plastic manufacturing at its source.</p>\n<p>The report, titled Every Breath You Take: Air Pollution Risks from Petrochemical Production for the Plastics Supply Chain, underscores the health risks faced by communities living near plastic-linked industrial plants, particularly in the United States and parts of Europe.</p>\n<p>“What this report shows is that the plastics crisis is a public health emergency,” said Graham Forbes, Global Plastics Campaign Lead at Greenpeace USA. “Without a treaty that cuts production, the plastic crisis will only grow worse. The Global Plastics Treaty must deliver a 75% cut in plastic production by 2040 to reduce escalating threats to human and planetary health.”</p>\n<p>The Greenpeace report highlights how petrochemical plants emit harmful airborne pollutants, including volatile organic compounds (VOCs), nitrogen oxides (NOₓ), sulfur oxides (SOₓ), and particulate matter (PM). These emissions are known to increase the risk of cancer, respiratory illness, and premature death among people living nearby.</p>\n<p><strong>Key Findings:</strong></p>\n<ul>\n<li>Over 51 million people live within 10 km of plastic-linked petrochemical facilities; 16 million are within 5 km.</li>\n<li>The United States tops the list, with 13 million people—especially in Texas and Louisiana—living in high-risk zones.</li>\n<li>In the Netherlands, 25.6% of the population (4.5 million) live near such facilities—the highest proportion among countries studied.</li>\n<li>The pollution is transboundary, with petrochemical plants near national borders impacting communities in Austria, Poland, Belgium, France, Germany, and Singapore.</li>\n<li>Some locations have been declared \"sacrifice zones\" by the UN due to their chronic exposure and health toll.</li>\n</ul>\n<p>The report also raises alarms about industry plans to expand global plastic production until 2050, warning this would deepen environmental injustices, increase waste in low-income nations, and worsen the climate crisis.</p>\n<p>Greenpeace is demanding that the upcoming Global Plastics Treaty talks, scheduled from August 5 to 14, 2025, in Geneva, commit to a production cut of at least 75% by 2040, in order to protect global health, the climate, and ecosystems.</p>', 'A new Greenpeace International report has found that over 50 million people across 11 countries are at risk of breathing hazardous air pollutants released by petrochemical facilities linked to plastic production—prompting renewed calls to drastically cut plastic manufacturing at its source.', '5', NULL, 122, '/storage/photos/1/de35474f-gp0stxul9.jpg', 'Riverside trash accumulated at the shores connected to Manila bay. The plastic trash is so dense, it formed a walkable moat, making it hard for the fishermen to move their boats. Tangos, Navotas. Photo Courtesy:  Jilson Tiu / Greenpeace', '/storage/photos/1/de35474f-gp0stxul9.jpg', 'Riverside trash accumulated at the shores connected to Manila bay. The plastic trash is so dense, it formed a walkable moat, making it hard for the fishermen to move their boats. Tangos, Navotas. Photo Courtesy:  Jilson Tiu / Greenpeace', '0', NULL, '0', NULL, 'A new Greenpeace International report has found that over 50 million people across 11 countries are at risk of breathing hazardous air pollutants released by petrochemical facilities linked to plastic production—prompting renewed calls to drastically cut plastic manufacturing at its source.', 'Greenpeace urges 75% cut in plastic production to avert public health crisis', NULL, NULL, '1', '1', 9, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-22T15:46', NULL, NULL, '2025-07-22 10:15:32', '2025-08-03 05:24:46'),
(147, '', 6, NULL, '175318651418369549', 'Marco Confortola, Pasang Ngima, and Lakpa Tasi Sherpa summit Gasherbrum I', 'marco-confortola-pasang-ngima-and-lakpa-tasi-sherpa-summit-gasherbrum-i', 'Italian climber ascends without supplemental oxygen; more Seven Summit Treks members to follow', NULL, '<p><strong>KATHMANDU: </strong>Italian mountaineer Marco Confortola and Nepali climbers Pasang Ngima Sherpa and Lakpa Tasi Sherpa successfully reached the summit of Gasherbrum I (8,080 meters) in Pakistan’s Karakoram range, according to Seven Summit Treks (SST).</p>\n<p>They summited the peak at around 11:50 AM on July 20, the SST said in its facebook post.</p>\n<p>Confortola, a senior UIAGM/IFMGA-certified mountain guide since 1993, achieved the ascent without using supplemental oxygen. The team is currently descending to lower camps.</p>\n<p>Seven Summit Treks also confirmed that other members of their Karakoram expedition are preparing for their final summit push in the coming days, it added.</p>\n<p>The successful climb marks another highlight in the ongoing summer mountaineering season in the Karakoram, drawing attention to international and Nepali climbers collaborating on high-altitude ascents.</p>', 'Italian mountaineer Marco Confortola and Nepali climbers Pasang Ngima Sherpa and Lakpa Tasi Sherpa successfully reached the summit of Gasherbrum I (8,080 meters) in Pakistan’s Karakoram range, according to Seven Summit Treks (SST).', '2', NULL, 123, '/storage/photos/6/Gasherbrum I-SST.jpg', 'Photo Courtesy: SST/facebook', '/storage/photos/6/Gasherbrum I-SST.jpg', 'Photo Courtesy: SST/facebook', '0', NULL, '0', NULL, 'Italian mountaineer Marco Confortola and Nepali climbers Pasang Ngima Sherpa and Lakpa Tasi Sherpa successfully reached the summit of Gasherbrum I (8,080 meters) in Pakistan’s Karakoram range, according to Seven Summit Treks (SST).', 'Marco Confortola, Pasang Ngima, and Lakpa Tasi Sherpa summit Gasherbrum I', NULL, NULL, '1', '1', 19, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-20T17:56', NULL, NULL, '2025-07-22 12:15:14', '2025-08-03 05:24:46'),
(148, '', 6, NULL, '175318685178857692', 'Four climbers summit Gasherbrum I with 8K Expeditions despite tough conditions', 'four-climbers-summit-gasherbrum-i-with-8k-expeditions-despite-tough-conditions', NULL, NULL, '<p><strong>KATHMANDU: </strong>A four-member international team supported by Nepal-based 8K Expeditions successfully summited Gasherbrum I (8,080 meters) in Pakistan\'s Karakoram range on July 20.</p>\n<p>According to the 8K Expedition, they summitted the peak at 11:08 AM (PST), overcoming dry weather, reduced support, and unpredictable mountain conditions.</p>\n<p>The successful climbers include:</p>\n<ul>\n<li>Pavlo Sydorenko (Ukraine)</li>\n<li>Magdalena Arcimowicz (Poland)</li>\n<li>Migma Dorchi Sherpa (Nepal)</li>\n<li>Pem Lakpa Sherpa (Nepal)</li>\n</ul>\n<p>8K Expeditions praised the team\'s determination and resilience, calling the summit a testament to their hard work amid one of the season’s most challenging conditions. \"This accomplishment reflects their hard work and dedication in the face of extreme challenges. We wish the entire team a safe and successful descent,\" it posted.</p>\n<p>While Gasherbrum I has seen some success, 8K noted that prospects for other major peaks in the Karakoram, including K2, Gasherbrum II, and Broad Peak, remain uncertain. Difficulties in setting up Camp III on K2 and a poor weather forecast are likely to delay or disrupt further summit attempts.</p>\n<p>The expedition was conducted in partnership with @8000club and logistics provided by @summitkarakoram. The team continues to monitor the situation for future climbs while prioritizing climbers\' safety.</p>', 'A four-member international team supported by Nepal-based 8K Expeditions successfully summited Gasherbrum I (8,080 meters) in Pakistan\'s Karakoram range on July 20.', '2', NULL, 124, '/storage/photos/6/520892039_18058725971582412_9034494837808646266_n (1).jpg', 'Photo Courtesy: 8K Expedition/facebook', '/storage/photos/6/520892039_18058725971582412_9034494837808646266_n (1).jpg', 'Photo Courtesy: 8K Expedition/facebook', '0', NULL, '0', NULL, 'A four-member international team supported by Nepal-based 8K Expeditions successfully summited Gasherbrum I (8,080 meters) in Pakistan\'s Karakoram range on July 20.', 'Four climbers summit Gasherbrum I with 8K Expeditions despite tough conditions', NULL, NULL, '1', '1', 19, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-21T09:03', NULL, NULL, '2025-07-22 12:20:51', '2025-08-03 05:24:46'),
(149, '', 6, NULL, '175326417672627591', 'International Solar Alliance, ICIMOD join hands to accelerate solar energy deployment in Hindu Kush Himalaya', 'international-solar-alliance-icimod-join-hands-to-accelerate-solar-energy-deployment-in-hindu-kush-himalaya', NULL, NULL, '<p><strong>KATHMANDU: </strong>The International Centre for Integrated Mountain Development (ICIMOD) and the International Solar Alliance (ISA) have signed a Memorandum of Understanding (MoU) to foster cooperation in scaling up solar energy solutions across the common member countries.</p>\n<p>The MoU formalises a strategic partnership aimed at promoting decentralised solar technologies, improving energy access in remote mountain communities, and supporting climate-resilient development in the common member countries. Through this collaboration, ISA, a treaty-based global intergovernmental organisation dedicated to advancing solar power adoption for a carbon-neutral future, and ICIMOD will work together to identify scalable solar interventions across sectors, co-develop proposals, projects and programmes, strengthen technical capacity and technology transfer, and facilitate knowledge sharing and advocacy among common member countries.</p>\n<p>Pema Gyamtsho, Director General of ICIMOD, stated, “This partnership with ISA marks a significant step toward bringing clean, reliable, and context-specific solar solutions to the mountains. It reinforces our shared commitment to sustainable energy transitions and climate resilience in the Hindu Kush Himalaya region.”</p>\n<p>Ashish Khanna, Director General of ISA, emphasised, “Our MoU with ICIMOD, signed at ISA’s 7th Regional Committee Meeting in Colombo, supports our strategy to move from Ambition to Action through Productive Use of Renewable Energy (PURE) initiatives across the Hindu Kush Himalaya, beginning with the ISA Country Partnership Strategy for Bhutan as a pioneering model for mountain-focused renewable energy transitions, as part of our broader engagement.”</p>\n<p>The partnership aligns with both organisations’ vision to accelerate the uptake of renewable energy, contribute to national climate goals and Sustainable Development Goals (SDGs), and promote regional cooperation for a greener, more equitable future.</p>', 'The International Centre for Integrated Mountain Development (ICIMOD) and the International Solar Alliance (ISA) have signed a Memorandum of Understanding (MoU) to foster cooperation in scaling up solar energy solutions across the common member countries.', '5', NULL, 125, '/storage/photos/6/Press-release-MoU-ICIMOD-ISA-STM.jpg', 'Photo Courtesy: ICIMOD', '/storage/photos/6/Press-release-MoU-ICIMOD-ISA-STM.jpg', 'Photo Courtesy: ICIMOD', '0', NULL, '0', NULL, 'The International Centre for Integrated Mountain Development (ICIMOD) and the International Solar Alliance (ISA) have signed a Memorandum of Understanding (MoU) to foster cooperation in scaling up solar energy solutions across the common member countries.', 'International Solar Alliance, ICIMOD join hands to accelerate solar energy deployment in Hindu Kush Himalaya', NULL, NULL, '1', '1', 9, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-23T15:32', NULL, NULL, '2025-07-23 09:49:36', '2025-08-03 05:24:46'),
(150, '', 6, NULL, '175334687771886245', 'UN Tourism partners with E1 Series to boost sustainable sports tourism', 'un-tourism-partners-with-e1-series-to-boost-sustainable-sports-tourism', NULL, NULL, '<p><strong>KATHMANDU: </strong>UN Tourism, the United Nations agency for sustainable and accessible tourism, has teamed up with the E1 Series, the world’s first all-electric raceboat championship, to jointly promote sustainable mobility and tourism through global sport.</p>\n<p>The partnership was formalized with the signing of a Memorandum of Understanding (MoU) in Monaco, a hub for clean marine mobility, during the E1 Monaco race. UN Tourism Secretary-General Zurab Pololikashvili and E1 Series Founder Alejandro Agag signed the agreement, marking a significant step toward leveraging sports for positive environmental and economic impact.</p>\n<p>Agag, recently appointed UN Tourism’s Special Ambassador for Sport, emphasized the power of sport to drive environmental change, saying: “By combining E1’s electric marine technology with UN Tourism’s global reach, we can deliver memorable experiences while protecting our marine environments.”</p>\n<p>The collaboration aims to support several UN Sustainable Development Goals (SDGs), including, SDG 8 – Decent Work and Economic Growth, SDG 9 – Industry, Innovation and Infrastructure, SDG 11 – Sustainable Cities and Communities, and SDG 14 – Life Below Water.</p>\n<p>Together, the organizations will raise awareness around marine conservation and promote action to protect coastal ecosystems.</p>\n<p>The E1 Series hosts electric boat races in iconic coastal cities such as Jeddah, Doha, and Dubrovnik, with upcoming events planned in Lagos and Miami. These races offer a new, eco-conscious way to connect fans, communities, and destinations, aligning with UN Tourism’s efforts to promote responsible travel.</p>\n<p><strong>Sports Tourism on the Rise</strong></p>\n<p>According to UN Tourism, over 180 million international tourists travel annually to attend sports events. Valued at approximately USD 685 billion in 2024 and growing at 17.5% annually, sports tourism is one of the fastest-growing sectors in global tourism. It plays a vital role in economic diversification, social development, and cross-cultural exchange.</p>\n<p>The UN Tourism–E1 partnership is expected to further strengthen global recognition of sustainable sports tourism and its potential to foster innovation and inclusive economic growth.</p>', 'UN Tourism, the United Nations agency for sustainable and accessible tourism, has teamed up with the E1 Series, the world’s first all-electric raceboat championship, to jointly promote sustainable mobility and tourism through global sport.', '10', NULL, 126, '/storage/photos/6/GwXqaeJXUAAvBDl.jpeg', 'Photo Courtesy: UN Tourism', '/storage/photos/6/GwXqaeJXUAAvBDl.jpeg', 'Photo Courtesy: UN Tourism', '0', NULL, '0', NULL, 'UN Tourism, the United Nations agency for sustainable and accessible tourism, has teamed up with the E1 Series, the world’s first all-electric raceboat championship, to jointly promote sustainable mobility and tourism through global sport.', 'UN Tourism partners with E1 Series to boost sustainable sports tourism', NULL, NULL, '1', '1', 6, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-24T14:27', NULL, NULL, '2025-07-24 08:47:57', '2025-08-03 05:24:46'),
(151, '', 6, NULL, '175334758367566124', 'Global Tourism Forum 2025 to be held in Brussels', 'global-tourism-forum-2025-to-be-held-in-brussels', NULL, NULL, '<p><strong>KATHMANDU:</strong> The Global Tourism Forum (GTF) Annual Meeting 2025, a leading international platform for the travel industry, will be held on October 20–21, 2025, at the Square Brussels Convention Centre in Brussels, Belgium. The event is part of the broader World Travel Week 2025, a week-long showcase set to redefine the future of global tourism.</p>\n<p>Expected to draw over 3,000 delegates from around the world, including industry leaders, policymakers, investors, innovators, and academics, the forum will explore the evolving landscape of global tourism with a strong focus on sustainability, innovation, investment, and cultural exchange.</p>\n<p><strong>A Global Collaboration for Sustainable Growth</strong></p>\n<p>The Global Tourism Forum serves as a vital collaboration platform aimed at addressing emerging challenges in travel and tourism. By uniting government agencies, industry stakeholders, and academia, the GTF promotes sustainable development models, especially for emerging travel markets.</p>\n<p>The event’s opening ceremony will be a prestigious gathering of heads of state, tourism ministers, and other VIPs, who will share their vision and policies for the future of tourism.</p>\n<p><strong>Key Highlights of GTF 2025:</strong></p>\n<ul>\n<li><strong>High-Level Keynote Sessions and Panel Discussions: </strong>Exploring strategic tourism issues, innovative solutions, and cross-sector collaboration.</li>\n<li><strong>Investors Round Table: </strong>A dedicated session for venture capitalists, investors, and tourism industry leaders to discuss emerging trends and opportunities.</li>\n<li><strong>Tourism CEO Club:</strong> Bringing together top CEOs in tourism to foster innovation and inclusivity in global tourism strategy.</li>\n<li><strong>Tourism 20 (T20): </strong>A significant forum for 40 tourism ministers to share national strategies and deliver the host country\'s “Tourism Declaration.”</li>\n<li><strong>World Tourism Awards: </strong>Recognizing and rewarding excellence in global tourism, open to service providers and industry suppliers.</li>\n<li><strong>Gala Dinner: </strong>A cultural and networking highlight, offering a relaxed setting for delegates, leaders, and officials to celebrate achievements and build partnerships.</li>\n</ul>\n<p><strong>A Venue That Reflects Heritage and Innovation</strong><br>The Square Brussels Convention Centre, formerly the Palais des Congrès, offers a blend of classic architecture and modern design. Overlooking Albertina Park and surrounded by renowned museums, the venue also features breathtaking murals by Paul Delvaux, René Magritte, and Louis Van Lint, making it an inspiring location for global discourse.</p>\n<p>With a 4,000-square-meter expo space, targeted networking sessions, and parallel events, GTF 2025 is set to be a landmark event in global tourism, helping shape the future of a more innovative, sustainable, and inclusive travel industry.</p>', 'The Global Tourism Forum (GTF) Annual Meeting 2025, a leading international platform for the travel industry, will be held on October 20–21, 2025, at the Square Brussels Convention Centre in Brussels, Belgium.', '10', NULL, 127, '/storage/photos/6/Gwh49CnXIAAzk5o.jpeg', 'Photo Courtesy: Global Tourism Forum', '/storage/photos/6/Gwh49CnXIAAzk5o.jpeg', 'Photo Courtesy: Global Tourism Forum', '0', NULL, '0', NULL, 'The Global Tourism Forum (GTF) Annual Meeting 2025, a leading international platform for the travel industry, will be held on October 20–21, 2025, at the Square Brussels Convention Centre in Brussels, Belgium.', 'Global Tourism Forum 2025 to be held in Brussels', NULL, NULL, '1', '1', 9, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-24T14:42', NULL, NULL, '2025-07-24 08:59:43', '2025-08-03 05:24:46'),
(152, '', 6, NULL, '175334869430325346', 'CAAN allocates Rs 31.40 billion budget for FY 2082/83', 'caan-allocates-rs-3140-billion-budget-for-fy-208283', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Civil Aviation Authority of Nepal (CAAN) has allocated a budget of Rs 31.40 billion for the fiscal year 2082/83. This is down by Rs 2.71 billion compared to the previous fiscal year.</p>\n<p><strong>Budget Breakdown (in NPR):</strong></p>\n<ul>\n<li>Total Budget FY 2082/83: Rs 31.40 billion</li>\n<li>Previous FY 2081/82 Budget: Rs 34.12 billion</li>\n</ul>\n<p><strong>Capital Expenditure:</strong></p>\n<ul>\n<li>FY 2082/83: Rs 12.39 billion</li>\n<li>FY 2081/82: Rs 11.52 billion</li>\n</ul>\n<p><strong>Operational Expenditure:</strong></p>\n<ul>\n<li>FY 2082/83: Rs 6.15 billion</li>\n<li>FY 2081/82: Rs 6.52 billion</li>\n</ul>\n<p><strong>Financial Management Allocation: </strong>Rs 12.85 billion</p>\n<p>According to the Civil Aviation Authority of Nepal (CAAN), the focus this fiscal year is on increasing capital investment while cutting down on operational costs. The authority also stressed the need to revise airport fees and passenger service charges to boost revenue and tackle shrinking financial resources.</p>\n<p>CAAN noted that efforts are ongoing to ensure the effective operation of Gautam Buddha International Airport in Bhairahawa and Pokhara International Airport.</p>\n<p>This year’s budget prioritizes infrastructure upgrades across several airports. Notably, NPR 10 million each has been allocated for the construction of a new terminal building and control tower at Mahendranagar Airport, along with an additional NPR 20 million for its overall strengthening.</p>\n<p>Similarly, NPR 10 million has been earmarked for upgrades at Jumla Airport, along with NPR 40 million for land acquisition. Bharatpur Airport will receive NPR 40 million for expansion and strengthening works. At Simikot Airport, NPR 79 million has been allocated for runway extension and land procurement.</p>', 'The Civil Aviation Authority of Nepal (CAAN) has allocated a budget of Rs 31.40 billion for the fiscal year 2082/83.', '4', NULL, 126, '/storage/photos/6/CAAN.jpg', 'Photo: Ness', '/storage/photos/6/CAAN.jpg', 'Photo: Ness', '0', NULL, '0', NULL, 'The Civil Aviation Authority of Nepal (CAAN) has allocated a budget of Rs 31.40 billion for the fiscal year 2082/83.', 'CAAN allocates Rs 31.40 billion budget for FY 2082/83', NULL, NULL, '1', '1', 15, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-23T17:00', NULL, NULL, '2025-07-24 09:18:14', '2025-08-03 05:24:46'),
(153, 'Ness', 6, NULL, '175342214834813363', 'Gathemangal Festival brings Bhaktapur to life with tradition and fire', 'gathemangal-festival-brings-bhaktapur-to-life-with-tradition-and-fire', NULL, NULL, '<p><strong>BHAKTAPUR: </strong>The ancient city of Bhaktapur came alive on Tuesday (July 23) as locals from the Newa community celebrated the Gathemangal festival with enthusiasm, colour, and community spirit.</p>\n<p>The festival, also known as Gathamuga or Ghantakarna Chaturdashi, is marked every year on the 14th day of the waning moon in the Nepali month of Shrawan.</p>\n<p>At the heart of the celebration is the burning of a large straw effigy representing a demon named Ghantakarna. Made from reeds, straw, taro leaves, and nanglo (a bamboo-matted tray), the effigy often takes the shape of a giant figure resembling an elephant. The symbolic burning is believed to cleanse the community of evil spirits and negative energies.</p>\n<p>Traditionally, the effigy is set up at a major junction in each locality and burned at dusk, accompanied by traditional music, dancing, and cheers. As the demon goes up in flames, women perform a purification ritual at home, cleaning rooms, burning incense, and preparing small rituals to drive away spirits.</p>\n<p>According to local legends, Ghantakarna was a fearsome demon who terrorized villagers, especially women and children, and demanded offerings. With a terrifying appearance, painted red, blue, and black—he wore large bells on his ears, which gave him his name (ghanta meaning bell, karna meaning ear). Myth has it that a frog helped drown the demon during the monsoon, leading to the celebration of his defeat.</p>\n<p>As part of the rituals, families prepare a makal, a clay pot filled with charcoal, herbs, nails, and paper charms. It is lit and waved around rooms to ward off evil spirits. Special food offerings like rice, garlic, raw meat, and spices are also placed at entrances.</p>\n<p><img src=\"/storage/photos/6/Gathemangal-joshi-kriti.jpeg\" alt=\"Photo Courtesy: Kriti Joshi\" width=\"800\" height=\"1200\"></p>\n<p><em>Photo Courtesy: Kriti Joshi</em></p>\n<p>Children, considered more vulnerable to bad spirits, are sometimes made to step over a burning straw pile, believed to protect them for the year ahead. In the evening, one person painted head to toe roams the community dressed as the demon, accompanied by others with torches, collecting alms or food.</p>\n<p>The festival also carries a deeper message about cleanliness. Locals collect funds to build the effigy, and the act of taking it away from the settlement to burn it symbolises the removal of waste and negative forces from the community.</p>\n<p>While most stories depict Ghantakarna as a villain, some versions acknowledge the demon as once being helpful during a shortage of manpower in the valley’s rice fields. But when he and others began demanding too much in return, the villagers had to chase them away.</p>\n<p>Whether as a celebration of cleansing or a tribute to old beliefs, Gathemangal continues to connect Bhaktapur’s people with their past—and with each other.</p>', 'The ancient city of Bhaktapur came alive on Tuesday (July 23) as locals from the Newa community celebrated the Gathemangal festival with enthusiasm, colour, and community spirit.', '6', NULL, 128, '/storage/photos/6/gathemangal-Kriti-joshi.jpeg', 'Photo Courtesy: Kriti Joshi', '/storage/photos/6/gathemangal-Kriti-joshi.jpeg', 'Photo Courtesy: Kriti Joshi', '0', NULL, '0', NULL, 'The ancient city of Bhaktapur came alive on Tuesday (July 23) as locals from the Newa community celebrated the Gathemangal festival with enthusiasm, colour, and community spirit.', 'Gathemangal Festival brings Bhaktapur to life with tradition and fire', NULL, NULL, '1', '1', 12, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-25T11:24', NULL, NULL, '2025-07-25 05:42:28', '2025-08-03 05:24:46'),
(154, 'Ness', 6, NULL, '175344183849288386', 'Nepal ranks 95th in Henley Passport Index 2025, slightly up from last year', 'nepal-ranks-95th-in-henley-passport-index-2025-slightly-up-from-last-year', 'Visa-free access to 38 destinations; India ranks 77th, Singapore retains top spot for world’s most powerful passport', NULL, '<p><strong>KATHMANDU:</strong> Nepal has been ranked 95th in the Henley Passport Index 2025, granting its citizens visa-free access to 38 destinations. This marks a modest improvement from its 98th position in 2024, although the number of visa-free destinations has decreased slightly from 40 to 38.</p>\n<p>The Henley Passport Index is regarded as the world’s most authoritative ranking of passports, based on the number of destinations their holders can travel to without a prior visa. The data is compiled by Henley &amp; Partners, using exclusive input from the International Air Transport Association (IATA), and supplemented through ongoing research and open-source validation.</p>\n<p>Singapore once again leads the global list, offering its citizens visa-free or visa-on-arrival access to 193 destinations, followed by Japan and South Korea in second place with 190 destinations. Several European nations, including Germany, France, and Italy, tied for third place with access to 189 destinations.</p>\n<p>In contrast, Nepal finds itself just above Pakistan (ranked 96th, 32 destinations) and countries like Somalia, Yemen, and Iraq, while Afghanistan remains at the bottom, ranked 99th, with access to just 25 destinations.</p>\n<p>India holds the 77th position, with visa-free access to 59 countries, an improvement from its 80th ranking in 2024. However, its visa-free tally has dropped from 62 destinations last year.</p>\n<p>The visa-free score represents the number of destinations a passport holder can visit without requiring a visa in advance. These include destinations offering visa-free entry, visa-on-arrival (VOA), or Electronic Travel Authorizations (ETA).</p>\n<p>The Index is updated monthly and includes 199 different passports and 227 destinations. Henley &amp; Partners emphasizes that less than 1% of all passports grant visa-free access to over 190 destinations.</p>\n<p>Nepal’s slight rise in ranking, despite fewer visa-free destinations, reflects shifts in global mobility dynamics and ongoing visa policy changes worldwide.</p>', 'Nepal has been ranked 95th in the Henley Passport Index 2025, granting its citizens visa-free access to 38 destinations.', '6', NULL, 128, '/storage/photos/6/Screenshot 2025-07-25 5.00.41 PM.png', NULL, '/storage/photos/6/Screenshot 2025-07-25 5.00.41 PM.png', NULL, '0', NULL, '0', NULL, 'Nepal has been ranked 95th in the Henley Passport Index 2025, granting its citizens visa-free access to 38 destinations.', 'Nepal ranks 95th in Henley Passport Index 2025, slightly up from last year', NULL, NULL, '1', '1', 9, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-25T16:53', NULL, NULL, '2025-07-25 11:10:38', '2025-08-03 05:24:46');
INSERT INTO `cl_news` (`id`, `author`, `content_writer`, `template`, `uri`, `news_title`, `slug`, `sub_title`, `supporting_title`, `news_content`, `news_excerpt`, `news_type`, `news_category`, `ordering`, `news_banner`, `banner_caption`, `news_thumbnail`, `thumbnail_caption`, `thumbnail_status`, `news_video`, `video_status`, `meta_keyword`, `meta_description`, `meta_title`, `rough`, `custom_link`, `status`, `published`, `visiter`, `is_specialnews`, `is_headline`, `is_breaking_news`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `lang`, `date`, `hour`, `minute`, `created_at`, `updated_at`) VALUES
(155, '', 6, NULL, '175345556086014310', 'NMA announces Central Executive Committee election for August 23–24', 'nma-announces-central-executive-committee-election-for-august-23-24', 'Two-day voting to be held at Nepal Academy under provisions of the association’s bylaws', NULL, '<p><strong>KATHMANDU: </strong>The Nepal Mountaineering Association (NMA) has officially scheduled its Central Executive Committee election for August 23–24, 2025, inviting participation from its members across Nepal’s vibrant mountaineering and tourism sectors.</p>\n<p>As per a notice issued by the NMA’s Central Secretariat and published in the Gorkhapatra National Daily, elections for positions under Article 16(1)(Ka) of the NMA Election Bylaws will be held on Saturday, 23 August. Elections for posts under Article 16(1)(Cha) are scheduled for Sunday, 24 August.</p>\n<p>The NMA has stated that further information regarding the election process will be made public through an upcoming notice. Members have been advised to monitor official channels for updates.</p>\n<p>Established in 1973, the Nepal Mountaineering Association is a non-governmental, non-profit alpine club that promotes mountaineering, mountain tourism, and environmental conservation. It is the only authorized body to issue climbing permits for 27 designated peaks across the country.</p>\n<p>Often seen as the institutional backbone of Nepal’s mountain tourism industry, the NMA’s leadership transition will shape its strategic direction in a time of growing global interest in Himalayan travel.</p>', 'The Nepal Mountaineering Association (NMA) has officially scheduled its Central Executive Committee election for August 23–24, 2025, inviting participation from its members across Nepal’s vibrant mountaineering and tourism sectors.', '2', NULL, 129, '/storage/photos/6/7OKZ3dab_400x400.jpeg', NULL, '/storage/photos/6/7OKZ3dab_400x400.jpeg', NULL, '0', NULL, '0', NULL, 'The Nepal Mountaineering Association (NMA) has officially scheduled its Central Executive Committee election for August 23–24, 2025, inviting participation from its members across Nepal’s vibrant mountaineering and tourism sectors.', 'NMA announces Central Executive Committee election for August 23–24', NULL, NULL, '1', '1', 12, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-25T20:42', NULL, NULL, '2025-07-25 14:59:20', '2025-08-03 05:24:46'),
(156, '', 6, NULL, '175345688715794620', 'SPCC signs MoU with University of British Columbia for research in Khumbu', 'spcc-signs-mou-with-university-of-british-columbia-for-research-in-khumbu', 'Partnership aims to promote community-based climate resilience and ethical data practices through Jomolangma Research Hub', NULL, '<p><strong>KATHMANDU: </strong>The Sagarmatha Pollution Control Committee (SPCC) has signed a Memorandum of Understanding (MoU) with the University of British Columbia (UBC) to collaborate on community-focused research and climate resilience in the Khumbu region.</p>\n<p>The agreement, led by Dr. Pasang Yangjee Sherpa, Assistant Professor at UBC, seeks to establish ethical research practices and data sovereignty through the newly inaugurated Jomolangma Research and Innovation Hub in Thamo.</p>\n<p>Established in 1991, SPCC is a local environmental organization overseeing waste management across trekking routes, settlements, and mountain peaks in the Everest Region. According to SPCC, it manages garbage collection on over 60 peaks, including Mt. Everest, and recycles approximately 300 tons of waste annually.</p>\n<p>In collaboration with more than 5,000 local communities and volunteers, SPCC also leads seasonal cleanup campaigns, maintains material recovery facilities, and promotes source segregation of waste to support a circular economy in the region.</p>\n<p>Since 1997, the committee has also been contracted by the Ministry of Culture, Tourism and Civil Aviation to construct and maintain the Khumbu Icefall Route, a hazardous section between Everest Base Camp and Camp II. A team of eight Icefall Doctors is deployed annually to manage the route during the spring climbing season.</p>\n<p>The partnership with UBC is expected to enhance local resilience against climate impacts while creating frameworks for sustainable research and development in one of the world’s most environmentally sensitive regions.</p>\n<p> </p>', 'The Sagarmatha Pollution Control Committee (SPCC) has signed a Memorandum of Understanding (MoU) with the University of British Columbia (UBC) to collaborate on community-focused research and climate resilience in the Khumbu region.', '5', NULL, 130, '/storage/photos/6/519692962_1237159715105448_5284617480518426362_n.jpg', 'Photo Courtesy: Sagarmatha Pollution Control Committee/facebook', '/storage/photos/6/519692962_1237159715105448_5284617480518426362_n.jpg', 'Photo Courtesy: Sagarmatha Pollution Control Committee/facebook', '0', NULL, '0', NULL, 'The Sagarmatha Pollution Control Committee (SPCC) has signed a Memorandum of Understanding (MoU) with the University of British Columbia (UBC) to collaborate on community-focused research and climate resilience in the Khumbu region.', 'SPCC signs MoU with University of British Columbia for research in Khumbu', NULL, NULL, '1', '1', 12, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-26T09:02', NULL, NULL, '2025-07-25 15:21:27', '2025-08-03 05:24:46'),
(157, '', 6, NULL, '175358964722032330', 'Widespread monsoon showers likely, heavy rain forecast in hilly regions', 'widespread-monsoon-showers-likely-heavy-rain-forecast-in-hilly-regions', 'Kathmandu to see thundershowers; public urged to stay alert in high-risk zones', NULL, '<p><strong>KATHMANDU:</strong> Nepal continues to remain under the strong influence of the monsoon system, with cloud cover and rainfall expected across much of the country. </p>\r\n<p>According to the Department of Hydrology and Meteorology, the monsoon trough is presently positioned near its average location, sustaining active weather conditions nationwide.</p>\r\n<p>As per Sunday morning’s forecast, most of the country will experience generally cloudy skies throughout the day. Moderate rainfall accompanied by thunder and lightning is likely in several hilly areas, particularly in Koshi, Bagmati, Gandaki, Karnali, and Sudurpaschim Provinces. There is also a chance of isolated heavy downpours in some of these regions. </p>\r\n<p>Meanwhile, gusty winds may sweep across parts of the Terai, especially in Madhesh and Lumbini Provinces.</p>\r\n<p>Nighttime weather is expected to follow a similar pattern, with continued cloudiness and scattered rainfall in hill areas. Heavier showers are likely in eastern and far western hilly districts, while other regions may receive light to moderate rain.</p>\r\n<p>In the Kathmandu Valley, the weather will remain generally cloudy with rain or thundershowers. The maximum temperature is forecast to range between 28°C and 30°C, while the nighttime minimum could drop to 21°C to 23°C. The chance of rain stands at 60 percent during the day and 70 percent at night.</p>\r\n<p>Given the potential for heavy rainfall in elevated areas, the weather office has issued a 24-hour alert, urging the public, travelers, and concerned agencies to remain cautious. </p>\r\n<p>Risks of flash floods, landslides, and road blockages remain high, and people are advised to stay updated with the latest weather bulletins.</p>', 'Nepal continues to remain under the strong influence of the monsoon system, with cloud cover and rainfall expected across much of the country.', '5', NULL, 131, '/storage/photos/6/Rain, Rainfall, kathmandu-Ness.jpg', 'Photo: Ness', '/storage/photos/6/Rain, Rainfall, kathmandu-Ness.jpg', 'Photo: Ness', '0', NULL, '0', NULL, 'Nepal continues to remain under the strong influence of the monsoon system, with cloud cover and rainfall expected across much of the country.', 'Widespread monsoon showers likely, heavy rain forecast in hilly regions', NULL, NULL, '1', '1', 10, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-27T09:55', '0', '0', '2025-07-27 04:14:07', '2025-08-03 05:24:46'),
(158, 'Ness', 6, NULL, '175360960583722297', 'Tourism on the rise in Nepal’s only hunting reserve, Dhorpatan', 'tourism-on-the-rise-in-nepals-only-hunting-reserve-dhorpatan', 'Over 23,000 visitors explored the remote Himalayan reserve last year, drawn by trekking trails, unique wildlife, and improved infrastructure', NULL, '<p><strong>KATHMANDU: </strong>Tucked into the Dhaulagiri Himal range of western Nepal, Dhorpatan Hunting Reserve, the country’s only designated hunting reserve, is gaining momentum as a unique destination for trekkers, wildlife enthusiasts, and adventure travelers alike.</p>\n<p>According to the Dhorpatan Hunting Reserve Office in Baglung, the region recorded over 23,000 visitors in the fiscal year 2024/25 (2081/82 BS), a notable increase from just over 15,000 the year before. The vast majority were domestic tourists, but the reserve also increasingly atttracting international travelers, a sign of growing global interest in this off-the-beaten-path region.</p>\n<p>Tourism officials credit the surge to expanded promotion, enhanced local infrastructure, and a renewed focus on trekking tourism. Dhorpatan is gradually moving beyond its reputation as just a hunting destination, visitors are increasingly coming to explore its natural beauty, alpine meadows, cultural landmarks, and biodiversity.</p>\n<p><strong><img src=\"/storage/photos/6/Screenshot%202025-07-27%203.29.53%20PM.png\" alt=\"\" width=\"800\" height=\"558\"></strong></p>\n<p><em>Photo Courtesy: Dhorpatan Hunting Reserve</em></p>\n<p><strong>A reserve beyond hunting</strong><br>Established in 1983 and officially gazetted in 1987, Dhorpatan spans an area of 1,325 sq. km across the districts of Rukum, Myagdi, and Baglung. Nestled at altitudes ranging from 3,000 to over 7,000 meters, the reserve offers snow-capped Himalayan views year-round and features flat meadows above the tree line, known locally as patans — prime grazing grounds for blue sheep and other herbivores.</p>\n<p>Divided into six blocks for wildlife management, the reserve allows regulated hunting of blue sheep and other game through licenses issued by Nepal’s Department of National Parks and Wildlife Conservation (DNPWC). A 2007 survey recorded 852 blue sheep in the reserve, a prized species for trophy hunters.</p>\n<p>While international tourists often visit for licensed hunting, domestic travelers are drawn to sites like Dhorpatan Valley, Niseldhor, Dhorbarah Temple, Bukipatan, and Jaljala. These culturally rich and ecologically diverse areas are becoming highlights on trekking itineraries.</p>\n<p><strong>Wildlife and ecology</strong><br>The reserve is home to an array of rare and endangered species. Besides blue sheep, wildlife includes leopards, Himalayan tahr, goral, musk deer, serow, red pandas, and Himalayan black bears. It hosts 137 species of birds, with a healthy population of pheasants and partridges, which supports a system of controlled bird hunting.</p>\n<p>Dhorpatan’s vegetation is equally rich, characterized by alpine, sub-alpine, and temperate forests, including fir, pine, birch, oak, rhododendron, spruce, and juniper. Over 50% of the reserve at higher elevations is covered in pasturelands.</p>\n<p>The surrounding communities, primarily of Magar, Thakali, and Gurung heritage, rely on the reserve for fuelwood, fodder, and grazing. More than 80,000 livestock are herded into the area annually between February and October.</p>\n<p><strong>Boost to local economy and access</strong><br>Tourism is not only helping to promote conservation but is also economically uplifting local communities. Over NPR 2 million (USD ~15,000) was collected last year from entrance fees alone, with domestic visitors charged NPR 100 per entry.</p>\n<p>In response to rising demand, approximately two dozen homestays and lodges have sprung up in Dhorpatan Valley. Local entrepreneurs say tour packages and improved transport access have made visits easier and more comfortable for all kinds of travelers.</p>\n<p><strong>Climate and best time to visit</strong><br>Dhorpatan experiences a monsoon season lasting until early October. Winters can be bitterly cold due to strong winds, with snow falling even at lower elevations into April. The best time to visit is from March to April, when weather conditions are favorable and the landscape is at its most vibrant.</p>\n<p><strong>Cultural and scenic attractions</strong><br>Among the spiritual highlights is Dhorbaraha Temple, a Hindu pilgrimage site along the Uttarganga River, which hosts a major festival each August on Janai Purnima. The Barse, Dogari, and Gustang blocks offer panoramic views of the Dhaulagiri Himal, while the Seng and Sundaha blocks are prized for wildlife observation.</p>\n<p><strong>Getting there</strong><br>Access to Dhorpatan is improving but still offers an adventurous journey.</p>\n<p><strong>By Road: </strong>Public buses connect Kathmandu to Burtibang via Baglung Bazaar, with alternative routes through Tansen-Tamghas (Gulmi).</p>\n<p><strong>By Trek: </strong>From Beni in Myagdi, visitors can reach Dhorpatan in a three-day trek.</p>\n<p><strong>By Air: </strong>Chartered helicopter services are available from Kathmandu or Pokhara, depending on weather and availability.</p>\n<p>With its rare combination of wildlife conservation, high-altitude ecosystems, traditional Himalayan culture, and growing accessibility, Dhorpatan Hunting Reserve is fast emerging as one of Nepal’s most intriguing destinations for those seeking a remote yet rewarding travel experience.</p>', 'Tucked into the Dhaulagiri Himal range of western Nepal, Dhorpatan Hunting Reserve, the country’s only designated hunting reserve, is gaining momentum as a unique destination for trekkers, wildlife enthusiasts, and adventure travelers alike.', '3', NULL, 132, '/storage/photos/6/Dhorpatan2.jpg', 'Photo Courtesy: Lakshmanbasnet/wikipedia', '/storage/photos/6/Dhorpatan2.jpg', 'Photo Courtesy: Lakshmanbasnet/wikipedia', '0', NULL, '0', NULL, 'Tucked into the Dhaulagiri Himal range of western Nepal, Dhorpatan Hunting Reserve — the country’s only designated hunting reserve — is gaining momentum as a unique destination for trekkers, wildlife enthusiasts, and adventure travelers alike.', 'Tourism on the rise in Nepal’s only hunting reserve, Dhorpatan', NULL, NULL, '1', '1', 16, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-27T15:28', NULL, NULL, '2025-07-27 09:46:45', '2025-08-03 05:24:46'),
(159, '', 6, NULL, '175361982960335854', 'Nepal Tourism Board invites applications for global travel fairs', 'nepal-tourism-board-invites-applications-for-global-travel-fairs', 'Tourism companies encouraged to apply for international events in Istanbul, Dhaka, Paris, Tokyo, London, and Bangkok before July 31', NULL, '<p><strong>KATHMANDU: </strong>The Nepal Tourism Board (NTB) has issued a notice inviting Nepali tourism companies to participate in a series of prominent international tourism fairs scheduled between August and November 2025.</p>\n<p>Earlier, NTB had unveiled a budget of Rs 1.59 billion for the fiscal year 2082/83, placing a strong emphasis on improving tourism infrastructure, expanding global promotions, and preparing for emergencies. The budget also included over Rs 436 million for tourism market promotion, Rs 129.5 million for communications and PR.</p>\n<p>The NTB budget also stated that NTB will continue to represent Nepal at global travel fairs such as WTM London, ITB Berlin, ATM Dubai, Tourism Expo Japan (JATA) 2025, ITB China 2026, OTM Mumbai, SATTE New Delhi, and launch sales missions across ASEAN, India, China, and South Asia. Branding campaigns will tap into diaspora tourism, film tie-ups, digital media, and influencer marketing, with PR agencies being hired in key markets.</p>\n<p>According to the notice published on July 26, the announcement outlines six major events being held in Turkey, Bangladesh, France, Japan, the United Kingdom, and Thailand, offering valuable platforms for Nepal’s travel businesses to network, promote products, and enhance their international presence.</p>\n<p>The upcoming fairs include the GlobeMeets B2B Networking Event in Istanbul (September 11–12), ATF Dhaka in Bangladesh (September 18–20), IFTM Top Resa in Paris (September 23–25), Tourism Expo Japan (JATA) in Tokyo (September 25–28), World Travel Market (WTM) in London (November 4–6), and PATA Travel Mart (PTM) in Thailand (August 26–28). Participation fees for these events range from NPR 45,000 to NPR 2,50,000, depending on the destination. Each fair has a capped number of companies that can participate, with slots ranging from 5 to 35.</p>\n<p>Interested companies must submit their applications online via the official NTB portal at https://tenders.ntb.gov.np. The online application opens from office hours on July 27, and the deadline for all submissions is July 31, 2025. Applications will be considered on a first-come, first-served basis, subject to the submission of complete documentation, the notice stated.</p>\n<p>To be eligible, companies must upload the following: Company Registration Certificate, VAT/PAN Registration Certificate, Tax Clearance Certificate for Fiscal Year 2080/81, a valid tourism license from the concerned authority, and a Foreign Currency Exchange Certificate from Nepal Rastra Bank (except for ATF Dhaka). Additionally, proof of at least three years of company operation is required for all events except ATF Dhaka.</p>\n<p>NTB has clarified that participating companies are responsible for all travel logistics, including transportation, accommodation, visa processing, and other associated expenses. Shortlisted companies will be notified via email by the respective NTB desk regarding payment procedures and deadlines.</p>', 'The Nepal Tourism Board (NTB) has issued a notice inviting Nepali tourism companies to participate in a series of prominent international tourism fairs scheduled between August and November 2025.', '6', NULL, 133, '/storage/photos/6/Nepal Tourism Board,NTB.jpeg', 'Photo: Ness', '/storage/photos/6/Nepal Tourism Board,NTB.jpeg', 'Photo: Ness', '0', NULL, '0', NULL, 'The Nepal Tourism Board (NTB) has issued a notice inviting Nepali tourism companies to participate in a series of prominent international tourism fairs scheduled between August and November 2025.', 'Nepal Tourism Board invites applications for global travel fairs', NULL, NULL, '1', '1', 10, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-28T09:21', NULL, NULL, '2025-07-27 12:37:09', '2025-08-03 05:24:46'),
(160, '', 6, NULL, '175368621067707328', 'Pokhara delegation visits Chengdu to strengthen tourism ties, launch direct flights', 'pokhara-delegation-visits-chengdu-to-strengthen-tourism-ties-launch-direct-flights', 'Sichuan Airlines to operate chartered flights on Pokhara–Chengdu route; tourism promotion events organized to mark Nepal-China 70th anniversary and Visit Nepal Year 2025', NULL, '<p><strong>KATHMANDU:</strong> A 126-member Nepali delegation, led by Mayor Dhana Raj Acharya of Pokhara Metropolitan City, arrived in Chengdu, China on March 18 aboard a chartered Sichuan Airlines flight, marking a milestone in the effort to establish direct air connectivity between Pokhara and Chengdu. This inaugural flight sets the stage for enhanced bilateral tourism cooperation as Nepal and China celebrate 70 years of diplomatic relations in 2025.</p>\n<p>The delegation was warmly welcomed at Tianfu International Airport by representatives of the Sichuan Provincial Government. According to officials, Sichuan Airlines has expressed its intention to operate at least 10 chartered flights—one per week—on the Pokhara–Chengdu route, with the goal of eventually launching regular commercial operations.</p>\n<p>The delegation includes a diverse mix of stakeholders from the Nepali tourism sector, including the Chief Administrative Officer of Pokhara, local government representatives, members of the Nepal Tourism Board (Gandaki Province), the Pokhara Tourism Council, hoteliers, tour operators, and other tourism professionals.</p>\n<p><img src=\"/storage/photos/6/Participants-stage.jpg\" alt=\"\" width=\"800\" height=\"533\"></p>\n<p><em>Photo Courtesy: Consulate General of Nepal, Chengdu</em></p>\n<p>The visit coincides with broader efforts to promote Visit Nepal Year 2025 in China. On March 19, the delegation co-hosted a major tourism promotion event, \"Nepal Sales Mission – 2025\", in Chengdu. The event was jointly organized by the Nepal Tourism Board Gandaki Province, the Consulate General of Nepal in Chengdu, and the Pokhara Tourism Council, drawing participation from over 250 tourism industry representatives from both Nepal and China.</p>\n<p>In his opening remarks, the Chairperson of the Pokhara Tourism Council reiterated the city\'s commitment to becoming a world-class tourist destination. A detailed presentation by Maniraj Lamichhane, Director of the Nepal Tourism Board Gandaki Province, showcased Pokhara’s appeal to Chinese travelers.</p>\n<p>Speaking at the event, Mayor Acharya emphasized the importance of direct connectivity between Pokhara and Chengdu, highlighting the cities’ shared status as major tourism hubs. The Deputy Director General of the Sichuan Foreign Affairs Office also underscored the potential for multi-destination travel packages and deeper cooperation between the two regions.</p>\n<p><img src=\"/storage/photos/6/Delegation%20at%20airport.jpg\" alt=\"\" width=\"800\" height=\"533\"></p>\n<p><em>Photo Courtesy: Consulate General of Nepal, Chengdu</em></p>\n<p>Delivering the vote of thanks, the Consul General of Nepal in Chengdu expressed gratitude to all stakeholders and reaffirmed the Consulate’s commitment to facilitating trade and tourism efforts across the Himalayas, particularly in support of Visit Nepal Year 2025 in China.</p>\n<p>Following Chengdu, the delegation is scheduled to host a similar promotional event in Chongqing on March 22. During their week-long visit, they will also explore other nearby tourism destinations, including Leshan, Dujiangyan, Luzhou, and Chongqing.</p>\n<p>The Mayor and his team also held a meeting with the Sichuan Provincial Department of Culture and Tourism on March 19 and are expected to meet with the Mayor of Luzhou City on March 20, before concluding their visit and returning to Nepal on March 21.</p>\n<p>The mission, organized under the coordination of the Consulate General of Nepal in Chengdu, represents a significant effort to deepen tourism ties and expand Nepal’s presence in the Chinese travel market ahead of the landmark Visit Nepal Year 2025.</p>', 'A 126-member Nepali delegation, led by Mayor Dhana Raj Acharya of Pokhara Metropolitan City, arrived in Chengdu, China on March 18 aboard a chartered Sichuan Airlines flight, marking a milestone in the effort to establish direct air connectivity between Pokhara and Chengdu.', '3', NULL, 134, '/storage/photos/6/NTB presentation.jpg', 'Photo Courtesy: Consulate General of Nepal, Chengdu', '/storage/photos/6/NTB presentation.jpg', 'Photo Courtesy: Consulate General of Nepal, Chengdu', '0', NULL, '0', NULL, 'A 126-member Nepali delegation, led by Mayor Dhana Raj Acharya of Pokhara Metropolitan City, arrived in Chengdu, China on March 18 aboard a chartered Sichuan Airlines flight, marking a milestone in the effort to establish direct air connectivity between Pokhara and Chengdu.', 'Pokhara delegation visits Chengdu to strengthen tourism ties, launch direct flights', NULL, NULL, '1', '1', 5, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-03-20T12:46', NULL, NULL, '2025-07-28 07:03:30', '2025-08-03 05:24:46'),
(161, '', 6, NULL, '175368659169295251', 'PATA Nepal Chapter strengthens tourism ties in India ahead of NICE 2025', 'pata-nepal-chapter-strengthens-tourism-ties-in-india-ahead-of-nice-2025', 'Nepal-India-China Expo gains momentum as tourism leaders in New Delhi express strong support for regional collaboration', NULL, '<p><strong>KATHMANDU: </strong>In a strategic push to boost international collaboration ahead of the Nepal-India-China Expo (NICE 2025), the PATA Nepal Chapter concluded a highly productive visit to New Delhi, India, from January 15–17, 2025. The delegation was led by Suresh Singh Budal, CEO of PATA Nepal Chapter, and Upaul Majumdar, Goodwill Ambassador for NICE 2025 in India.</p>\n<p>The visit focused on deepening ties with the PATA India Chapter, a strategic partner for the expo, and building broader alliances across India’s tourism and hospitality sector. NICE 2025, scheduled to take place in Pokhara, Nepal from February 24–26, 2025, is envisioned as a landmark platform to foster regional tourism cooperation and cross-border business exchanges.</p>\n<p>During their three-day visit, Budal and Majumdar held extensive discussions with leading figures in India’s travel and tourism industry, including:</p>\n<ul>\n<li>Greesh Bindra, veteran tourism and hospitality professional</li>\n<li>Neeraj Malhotra, Chair, Northern Region, Travel Agents Association of India (TAAI)</li>\n<li>Runnep Shang and Poonam Rajpoot, Executive Director and Manager, PATA India</li>\n<li>Rajesh Arya and Pranav Bansal, President and General Secretary, Global Association of Events and Hospitality Professionals (GAEPH)</li>\n<li>Chander Mansharamani and Anuj Wadhawa, Vice Chair and Executive Director, India Convention Promotion Bureau (ICPB)</li>\n<li>Sharvan Bhalla, Vice President, Outbound Tour Operators Association of India (OTOAI), and his team</li>\n<li>Divita Yadav, Senior Strategic Account Manager, Agoda</li>\n<li>Priti Khanna, Executive Director, Events and Entertainment Management Association (EEMA)</li>\n</ul>\n<p>The series of high-level meetings focused on identifying collaborative opportunities, sharing industry insights, and gathering support for a successful NICE 2025. Participants emphasized the significance of the upcoming expo in promoting tourism, enhancing bilateral and trilateral cooperation, and creating a dynamic marketplace for registered buyers and sellers in the region.</p>\n<p>All dignitaries welcomed the initiative and expressed their commitment to supporting Nepal’s tourism efforts, underscoring the shared goal of fostering regional tourism growth and sustainable partnerships. The PATA Nepal Chapter noted that such collaborative engagements are key to ensuring the success of NICE 2025 and amplifying Nepal’s profile as a leading destination in South and East Asia.</p>', 'In a strategic push to boost international collaboration ahead of the Nepal-India-China Expo (NICE 2025), the PATA Nepal Chapter concluded a highly productive visit to New Delhi, India, from January 15–17, 2025.', '3', NULL, 135, '/storage/photos/6/Screenshot 2025-07-28 12.53.58 PM.png', 'Photo Courtesy: PATA Nepal Chapter', '/storage/photos/6/Screenshot 2025-07-28 12.53.58 PM.png', 'Photo Courtesy: PATA Nepal Chapter', '0', NULL, '0', NULL, 'In a strategic push to boost international collaboration ahead of the Nepal-India-China Expo (NICE 2025), the PATA Nepal Chapter concluded a highly productive visit to New Delhi, India, from January 15–17, 2025.', 'PATA Nepal Chapter strengthens tourism ties in India ahead of NICE 2025', NULL, NULL, '1', '1', 8, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-01-20T15:50', NULL, NULL, '2025-07-28 07:09:51', '2025-08-03 05:24:46'),
(162, '', 6, NULL, '175368723340405717', 'Intrepid Travel achieves highest-ever B Corp score amid strengthened social, environmental commitment', 'intrepid-travel-achieves-highest-ever-b-corp-score-amid-strengthened-social-environmental-commitment', 'As global brands pull back from DEI and ESG, Intrepid doubles down—earning 102.5 in B Corp recertification with expanded equity, sustainability, and community impact', NULL, '<p><strong>KATHMANDU:</strong> Intrepid Travel, a global leader in responsible tourism, has achieved a record B Corp score of 102.5 in its second recertification, reaffirming its place among the world’s top purpose-driven businesses.</p>\n<p>This latest score, up from 91.2 in 2021, reflects the company’s deepened commitment to diversity, sustainability, and inclusive growth at a time when many companies are scaling back on their environmental, social, and governance (ESG) efforts, according to the press release issued by the Intrepid Travel.</p>\n<p>The B Corp certification—awarded to businesses that meet rigorous standards in social and environmental performance—is one of the most respected designations for mission-led companies. Businesses must score at least 80 points to be certified; Intrepid’s 102.5 places it among elite peers like Ben &amp; Jerry’s (96), Natura &amp; Co (101), and Patagonia (166). Notably, only 20% of B Corps with more than 1,000 employees have achieved a score over 100.</p>\n<p>Meegan Marshall, Intrepid’s Chief People &amp; Purpose Officer, emphasized the importance of staying the course in challenging times. “As other companies are pulling back from their DEI and ESG commitments, Intrepid is doubling down on our efforts,” she said. “Now is the time for businesses to reaffirm their role in building a more inclusive, equitable, and regenerative economy.”</p>\n<p>According to the Intrepid Travel,  since its last recertification in 2021, Intrepid has made notable progress in multiple areas:</p>\n<ul>\n<li><strong>Diversifying Its Supply Chain:</strong> The company increased its engagement with women and underrepresented suppliers from 17% to 27%, thanks to targeted measurement and outreach.</li>\n<li><strong>Progressing Global Employment Equity:</strong> Intrepid created 33% more job opportunities globally while ensuring employees are paid a living wage in line with WageIndicator benchmarks.</li>\n<li><strong>Empowering Customers:</strong> The company added carbon labels to over 500 trips, expanded its range of active travel offerings, and prioritized education about local environments, cultures, and histories.</li>\n<li><strong>Doubling Community Investment: </strong>Through The Intrepid Foundation, community contributions doubled from AU$728,444 in 2020 to AU$1.4 million in 2023, supporting grassroots NGOs like Blue Dragon in Vietnam.</li>\n</ul>\n<p>These efforts reflect Intrepid’s ambition to balance profit with purpose through a triple bottom line approach. As part of its ongoing journey, the company will soon launch its 2030 Impact Strategy to drive further progress in governance, sustainability, and social responsibility, the company said.</p>\n<p>Intrepid originally became a B Corp in 2018, when fewer than 20 travel companies held the certification. Today, that number is nearly 200, signaling the sector’s growing recognition of ethical business practices. The recertification also comes after a record-breaking year in revenue and passenger growth for Intrepid.</p>\n<p>With 35 years of experience, Intrepid Travel operates over 900 tours globally, built around local culture, responsible travel, and sustainability. The company manages its own destination management network across 28 countries, giving it unique local insights. Intrepid was the first tour operator to set science-based climate targets, and its not-for-profit arm, The Intrepid Foundation, has raised over $17.37 million for more than 160 partners. </p>', 'Intrepid Travel, a global leader in responsible tourism, has achieved a record B Corp score of 102.5 in its second recertification, reaffirming its place among the world’s top purpose-driven businesses.', '3', NULL, 136, '/storage/photos/6/travel, trekking, trek, photo-Intrepid Travel.png', 'Photo Courtesy: Intrepid Travel', '/storage/photos/6/travel, trekking, trek, photo-Intrepid Travel.png', 'Photo Courtesy: Intrepid Travel', '0', NULL, '0', NULL, 'Intrepid Travel, a global leader in responsible tourism, has achieved a record B Corp score of 102.5 in its second recertification, reaffirming its place among the world’s top purpose-driven businesses.', 'Intrepid Travel achieves highest-ever B Corp score amid strengthened social, environmental commitment', NULL, NULL, '1', '1', 16, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-01-30T16:58', NULL, NULL, '2025-07-28 07:20:33', '2025-08-03 05:24:46'),
(163, '', 6, NULL, '175369078022199462', 'Widespread rainfall expected across Nepal, showers likely in Kathmandu', 'widespread-rainfall-expected-across-nepal-showers-likely-in-kathmandu', 'Heavy downpours forecast in select hilly and Terai regions as monsoon remains active', NULL, '<p><strong>KATHMANDU: </strong>As monsoon conditions continue to influence Nepal’s weather patterns, the country is bracing for another day of widespread cloud cover and rainfall. According to the latest forecast, moderate rain accompanied by thunder and lightning is likely across various parts of the country, with heavier spells expected in select regions.</p>\n<p>Throughout the day, Bagmati, Gandaki, and Lumbini provinces, especially their hilly areas, are expected to receive moderate rainfall. Similar conditions may occur in some parts of the Terai, with the possibility of heavy rainfall in isolated areas of the Terai region in Koshi Province, as well as in the hills of Bagmati, Gandaki, and Lumbini.</p>\n<p>By nightfall, the weather is forecast to remain mostly cloudy, with occasional showers and thunderstorms in Gandaki and Sudurpaschim provinces, along with surrounding hilly areas. A few locations in the Terai may also experience brief rain spells. The hilly region of Gandaki could see intense showers in isolated spots.</p>\n<p>Meanwhile, Kathmandu Valley is likely to experience overcast skies throughout the day, with occasional rain or thundershowers. Daytime temperatures are expected to hover between 26 to 28 degrees Celsius, while the nighttime minimum will likely fall between 19 and 21 degrees Celsius. The chance of rainfall in the Valley remains at 60% both during the day and night.</p>\n<p>Meteorologists note that the monsoon low-pressure system currently lies near the average position in the west and slightly to the north in the east. With the monsoon in full swing, residents, particularly in hilly areas, are advised to stay alert for potential localized flooding or landslides.</p>', 'As monsoon conditions continue to influence Nepal’s weather patterns, the country is bracing for another day of widespread cloud cover and rainfall.', '5,6', NULL, 137, '/storage/photos/6/Rain, Rainfall, kathmandu-Ness.jpg', 'Photo: Ness', '/storage/photos/6/Rain, Rainfall, kathmandu-Ness.jpg', 'Photo: Ness', '0', NULL, '0', NULL, 'As monsoon conditions continue to influence Nepal’s weather patterns, the country is bracing for another day of widespread cloud cover and rainfall.', 'Widespread rainfall expected across Nepal, showers likely in Kathmandu', NULL, NULL, '1', '1', 8, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-28T14:00', NULL, NULL, '2025-07-28 08:19:40', '2025-08-03 05:24:46'),
(164, '', 6, NULL, '175369806668873353', 'Nepal earns over USD 5.7 million in mountaineering royalties in 2024', 'nepal-earns-over-usd-57-million-in-mountaineering-royalties-in-2024', 'Spring climbing season contributes bulk of revenue with Everest leading as top earner; 297 permits issued across all four seasons', NULL, '<p><strong>KATHMANDU:</strong> Nepal collected a total of USD 5,780,626.70 (approximately NPR 770 million) in royalty revenue from mountaineering expeditions across all four seasons in 2024, according to official data. A total of 2,366 climbers were involved, with 297 climbing permits issued across the four seasons.</p>\n<p>The Spring season, the heart of the climbing year, saw the greatest influx of climbers and accounted for the majority of the year’s income. During this period alone, 1,002 climbers from 123 teams scaled various peaks bringing USD 5.18 million (NPR 689.9 million) revenue. Of this, Mount Everest brought in the largest share, USD 4.52 million (NPR 602.5 million), from 421 climbers. Other significant peaks included Lhotse with USD 279,000 (NPR 37.1 million) from 156 climbers, and Makalu I with USD 115,200 (NPR 15.3 million) from 64 climbers.</p>\n<p>In the autumn season, 1,296 climbers (1,002 males and 294 females) from 160 teams generated USD 582,322.30 (NPR 78 million). Ama Dablam led in revenue for this season, collecting USD 191,379.10 (NPR 25.6 million) from 481 climbers, followed by Manaslu, which earned USD 277,200 (NPR 37.1 million) from 308 climbers.</p>\n<p>The summer and winter seasons were relatively low in activity and earnings. Summer saw just 18 climbers from 5 teams, yielding only USD 511 (NPR 67,963). Winter involved 50 climbers across 10 teams, contributing USD 13,010 (NPR 1.76 million). Key climbs during winter included Ama Dablam (USD 6,800) and Annapurna I (USD 2,700).</p>\n<p>With its timeless peaks and growing infrastructure, Nepal remains a bucket-list destination for climbers and adventure seekers alike. The consistent royalty revenues reflect not only the popularity of Everest but the increasing interest in lesser-known but equally breathtaking Himalayan summits.</p>', 'Nepal collected a total of USD 5,780,626.70 (approximately NPR 770 million) in royalty revenue from mountaineering expeditions across all four seasons in 2024, according to official data.', '6', NULL, 138, '/storage/photos/6/EVEREST summit. Photo: SST.png', 'Photo Courtesy: SST', '/storage/photos/6/EVEREST summit. Photo: SST.png', 'Photo Courtesy: SST', '0', NULL, '0', NULL, 'Nepal collected a total of USD 5,780,626.70 (approximately NPR 770 million) in royalty revenue from mountaineering expeditions across all four seasons in 2024, according to official data.', 'Nepal earns over USD 5.7 million in mountaineering royalties in 2024', NULL, NULL, '1', '1', 17, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-28T16:03', NULL, NULL, '2025-07-28 10:21:06', '2025-08-03 05:24:46'),
(165, '', 6, NULL, '175376920482437370', 'Asia-Pacific aviation chiefs gather in Japan to shape sustainable air travel future', 'asia-pacific-aviation-chiefs-gather-in-japan-to-shape-sustainable-air-travel-future', NULL, NULL, '<p><strong>KATHMANDU: </strong>Aviation leaders from across the Asia-Pacific region have come together in Sendai, Japan, this week for the 60th Conference of Directors General of Civil Aviation (DGCA/60), setting the stage for future air connectivity, safer skies, and greener travel experiences for millions of passengers.</p>\r\n<p>Hosted by the Civil Aviation Bureau of Japan’s Ministry of Land, Infrastructure, Transport and Tourism, the five-day event (July 28 – August 1, 2025) is being held under the theme “The Sustainable Skies of the Asia-Pacific Region: Towards Increased Economic Prosperity and Social Well-Being by Air Transport of People and Goods in the Region.”</p>\r\n<p>With air traffic in the region expected to double by 2043, the conference brings together over 400 delegates from 35 countries and 12 international organizations to discuss strategies for safer, cleaner, and more efficient air travel. It also include 16 exhibitors and 14 sponsors. The International Civil Aviation Organization (ICAO) delegation is led by Secretary-General Juan Carlos Salazar, with regional directors and technical officers overseeing the proceedings. During the opening ceremony, ICAO Secretary -General Salazar emphasized the need for consistent safety standards, with the region\'s effective implementation score at 67%.</p>\r\n<p>Topics include improving aviation safety standards, addressing environmental challenges through initiatives like CORSIA, and strengthening regional collaboration to make flying more seamless for travelers.</p>\r\n<p>Industry experts say these discussions will play a crucial role in shaping future travel experiences, including better-managed air routes, reduced carbon emissions, and enhanced airport safety measures. For frequent flyers and tourists, the outcomes of DGCA/60 could pave the way for faster connections, greener flights, and improved international aviation services in the years ahead.</p>\r\n<p>The conference features 160 papers and 10 key agenda items, focusing not only on current aviation challenges but also on long-term plans for sustainable growth in air transport—a vital pillar for the tourism industry across Asia and the Pacific.</p>', 'Aviation leaders from across the Asia-Pacific region have come together in Sendai, Japan, this week for the 60th Conference of Directors General of Civil Aviation (DGCA/60), setting the stage for future air connectivity, safer skies, and greener travel experiences for millions of passengers.', '4', NULL, 139, '/storage/photos/6/IMG_4953.JPG', NULL, '/storage/photos/6/IMG_4953.JPG', NULL, '0', NULL, '0', NULL, 'Aviation leaders from across the Asia-Pacific region have come together in Sendai, Japan, this week for the 60th Conference of Directors General of Civil Aviation (DGCA/60), setting the stage for future air connectivity, safer skies, and greener travel experiences for millions of passengers.', 'Asia-Pacific aviation chiefs gather in Japan to shape sustainable air travel future', NULL, NULL, '1', '1', 18, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-29T11:49', '0', '0', '2025-07-29 06:06:44', '2025-08-03 05:24:46'),
(166, '', 6, NULL, '175377885471564935', 'Nepal unveils new Tourism Policy', 'nepal-unveils-new-tourism-policy', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Ministry of Culture, Tourism and Civil Aviation has unveiled its new Tourism Policy 2025, marking the first comprehensive update to the nation’s tourism framework in 17 years.</p>\n<p>Unveiled by Minister for Tourism Badri Prasad Pandey today, the policy aims to position Nepal as an attractive global destination by promoting adventure, wellness, educational, and film tourism while fostering private-sector collaboration.</p>\n<p>The policy introduces a wide range of initiatives to diversify and enhance Nepal’s tourism offerings. The ministry has prioritised the development and promotion of adventure tourism, with plans to promote activities such as mountaineering, trekking, canyoning, white-water rafting, skydiving, bungee jumping, paragliding, high-altitude skiing, mountain biking, high-altitude motorbike riding, zip-lining, rock climbing, and sky ballooning to attract adventure enthusiasts from around the world.</p>\n<p>To cater to the growing demand for wellness tourism, the policy emphasises the promotion of traditional and natural healing practices, meditation, yoga, and wellness programmes through partnerships with relevant organisations. Religious tourism will be enhanced by developing spiritual destinations into interconnected circuits, while educational tourism will be boosted by strengthening university capacities to attract international students, according to the ministry.</p>\n<p>In a bid to position Nepal as a hub for international film production, the policy encourages the construction of world-class studios to facilitate the filming of international movies. Additionally, authentic Nepali cuisine will be promoted nationally and internationally to showcase the country’s rich culinary heritage.</p>\n<p>To ensure year-round tourism, the policy outlines the development of regional tourism and improved quality of tourism services and products through diversification and innovation.</p>\n<p>The policy also aims to simplify processes for tourists by allowing service fees to be paid in foreign currency or Nepali rupees, as per Nepal Rastra Bank guidelines, with options for online payments. Visa procedures will be streamlined, including the introduction of online visa issuance. To facilitate land-based tourist arrivals, integrated tourism service centres will be established at major border entry points in collaboration with provincial governments.</p>\n<p>In a significant move to support international events and film production, athletes participating in global sports events and actors filming in Nepal will be exempt from visa fees. The tourism industry will also receive facilities and incentives equivalent to other priority sectors, ensuring robust growth and development.</p>\n<p>Minister Pandey highlighted that the policy opens new avenues for private-sector partnerships, fostering innovation and investment in Nepal’s tourism industry.</p>\n<p>“We want the private sector to move forward with confidence. The government is ready to coordinate, but results depend on the private sector’s leadership,” he said.</p>\n<p>Joint Secretary Indu Ghimire of the ministry, in her presentation, outlined the policy’s objectives and priorities, emphasising the need for timely reforms to enhance tourism’s contribution to Nepal’s economic growth. She noted that the policy incorporates measures to promote sustainable tourism practices and position Nepal as a premier global destination.</p>\n<p>In addition, a National Tourism Council will be formed under the chairmanship of the ministry to guide the implementation of the policy and coordinate inter-agency and inter-level activities.</p>', 'The Ministry of Culture, Tourism and Civil Aviation has unveiled its new Tourism Policy 2025, marking the first comprehensive update to the nation’s tourism framework in 17 years.', '6', NULL, 140, '/storage/photos/6/Tourism Policy.jpeg', NULL, '/storage/photos/6/Tourism Policy.jpeg', NULL, '0', NULL, '0', NULL, NULL, 'Nepal unveils new Tourism Policy', NULL, NULL, '1', '1', 65, '0', '1', '0', '1', '0', '0', '0', '0', 'en', '2025-07-29T14:30', NULL, NULL, '2025-07-29 08:47:34', '2025-08-03 05:24:46');
INSERT INTO `cl_news` (`id`, `author`, `content_writer`, `template`, `uri`, `news_title`, `slug`, `sub_title`, `supporting_title`, `news_content`, `news_excerpt`, `news_type`, `news_category`, `ordering`, `news_banner`, `banner_caption`, `news_thumbnail`, `thumbnail_caption`, `thumbnail_status`, `news_video`, `video_status`, `meta_keyword`, `meta_description`, `meta_title`, `rough`, `custom_link`, `status`, `published`, `visiter`, `is_specialnews`, `is_headline`, `is_breaking_news`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `lang`, `date`, `hour`, `minute`, `created_at`, `updated_at`) VALUES
(167, 'Tri Ratna Manandhar', 6, NULL, '175377911835474885', 'My memoirs from the past', 'my-memoirs-from-the-past', NULL, NULL, '<p><strong>Fond memories of Pokhara Airport</strong></p>\n<p>Among the various chapters of my career, my time at Pokhara Airport remains especially close to my heart. In the early 1980s, when I was stationed there, the airport was a small but vital outpost nestled beneath the majestic Annapurna range. </p>\n<p>The Pokhara Airport of the past was nothing like the modern airfields we see today. Back then, it had a simplicity and charm that was uniquely its own—rugged, chaotic at times, but somehow efficient in its own way.</p>\n<p>The Control Tower was a modest one-room, single-story structure located across the runway. That little building still stands today as a silent witness to the airfield’s early days. The runway itself was unpaved—a grassy, rocky strip that stretched across the open landscape. Despite its rough surface, it performed surprisingly well in all weather conditions, especially for the handful of flights operated by the only airline at the time—Royal Nepal Airlines.</p>\n<p>The airport owned almost 1,500 ropani (approximately 76 hectares) of land, yet most of it was unfenced and unguarded. Only the immediate runway strip had fencing—and even that was constantly being torn down. Local residents would break through it regularly for easy passage across the field or to let their cattle inside to graze. The Civil Aviation Office tried time and again to repair the fencing, but it often felt like a futile battle. We’d fix it in the morning, only to find it dismantled again the next day.</p>\n<p><strong>Runway shared by cattle and mules</strong></p>\n<p>Security at the airport was minimal. It was overseen by an Assistant Sub-Inspector who commanded a small team of personnel—far too few to monitor the entire airfield round the clock. As a result, the runway often resembled more of a grazing field than an airstrip. Cattle roamed freely during the day, and at night, the area turned into a resting ground for mules (Khachad).</p>\n<p>Mules were the lifeline of the region in those days—the primary means of transporting goods to and from the surrounding hills, including the remote regions of Mustang and the Annapurna Circuit. So in a way, the Pokhara runway was serving both aerial and animal traffic.</p>\n<p><strong>The siren system: A creative air traffic solution</strong></p>\n<p>One of the most fascinating aspects of Pokhara Airport in those early days was the siren system—our unique method of alerting staff and villagers to incoming aircraft.</p>\n<p>Whenever a departure message was received from Kathmandu for a Pokhara-bound flight, the Control Tower would sound a long, single-stretch siren. This was the first signal, announcing that the aircraft had departed and was en route. Upon hearing this, security personnel were dispatched to both ends of the runway to begin the task of chasing away cattle and clearing the field.</p>\n<p>As the aircraft approached the valley, a second siren would sound—this time in two alternate stretches. By this point, the runway was usually clear, and the aircraft would begin descending. But there were occasions when animals still lingered on the strip even as the plane neared the valley. In such cases, the aircraft would circle and hold over Pokhara, waiting for the all-clear.</p>\n<p>Finally, the third siren—in three short, alternating bursts—would signal that the aircraft was on final approach. It was the last cue, urging the security team to ensure not a single cow or goat was left in the plane’s path.</p>\n<p>This rudimentary system—so dependent on sirens, manpower, and quick thinking—may sound almost laughable today. But back then, it worked. It was a uniquely Nepalese solution to a uniquely Nepalese problem.</p>\n<p><strong>A time of resourcefulness and resilience</strong></p>\n<p>Looking back, I often smile at how resourceful we had to be. There was no radar, no automated alarms, no advanced perimeter surveillance. Everything was done by ear, eye, and instinct.</p>\n<p>And yet, flights operated safely. Aircraft landed and took off without incident. And we, the small crew of controllers and security staff, kept it all going with little more than whistles, sirens, and stubborn persistence.</p>\n<p>Pokhara Airport in those days was more than just an airfield—it was a village meeting ground, a grazing field, a mule depot, and an aviation outpost all in one. It wasn’t perfect—but it was alive, real, and unforgettable.</p>\n<p><strong>The day the cattle won</strong></p>\n<p>Some memories from my time in the control tower are etched permanently into my mind—and one of them involves a runway full of cattle, an angry pilot, and a diverted flight that caused quite a stir all the way to Kathmandu.</p>\n<p>It was a typical morning at Pokhara Airport in the late 1980s. I was on duty as the Air Traffic Controller, sipping my tea while keeping an eye on the radio. As usual, the runway resembled more of a grazing pasture than an airfield. Cattle roamed freely across the strip, completely unbothered by the notion of aviation. This wasn’t unusual—we were used to it. What was unusual that day was the silence after I sounded the siren.</p>\n<p>Normally, the siren—a long, stretched signal—would send the airport security personnel scrambling to clear the runway. But that day, nobody moved. No one came. The runway remained busy—not with aircraft, but with cows.</p>\n<p>A new security officer had just taken charge at the airport. Perhaps he hadn’t been properly briefed on the daily routine, or perhaps his subordinates didn’t take him seriously yet. Either way, the system failed—and it failed spectacularly.</p>\n<p>Meanwhile, the first scheduled flight of the day—Avro 748, registration 9N-AAV—had departed Kathmandu and was approaching Pokhara. I informed the captain about the runway situation, trying to keep my voice as professional as possible.</p>\n<p>What I got in return was a furious explosion over the radio.</p>\n<p>“What the hell are you people doing there?” the captain shouted. “Why haven’t you cleared the runway? This is unbelievable!”</p>\n<p>I didn’t respond right away. I glanced sideways. My boss, the Airport Manager, was standing beside me, listening carefully. I turned to him and asked, “Sir, shall we send our chaukidars (guards) to clear the runway?”</p>\n<p>He didn’t hesitate. “No. Never.”</p>\n<p>And that was that.</p>\n<p>The aircraft circled overhead. The Avro made a few loops around the valley, the captain growing angrier with every turn. His voice was sharp, almost theatrical in its outrage.</p>\n<p>“Do you even understand what you’re doing down there? I have forty-four passengers on board!”</p>\n<p>I took a breath and replied calmly:</p>\n<p>“Sorry sir, the runway is still not clear.”</p>\n<p>Eventually, with no resolution in sight, the captain had no choice. He declared a diversion and turned the aircraft back to Kathmandu.</p>\n<p><strong>A reaction from the top</strong></p>\n<p>That flight was carrying mostly tourists, and its diversion caused quite a ripple effect. The incident was taken very seriously by headquarters. That very afternoon, the new security chief was immediately transferred. By the evening, a replacement had already arrived. The message was clear: such lapses would not be tolerated.</p>\n<p>After that day, I never saw a similar incident at Pokhara. Security was beefed up. Fencing was reinforced. Procedures became stricter. Today, the airport is well-guarded, with enough personnel to monitor and manage the airfield. The days of runway cattle herds are long gone—at least in Pokhara.</p>\n<p>That day, the cattle won the battle. But in the long run, the airport won the war.<strong><br></strong></p>\n<ul>\n<li><strong><em>Manandhar is former director general at the Civil Aviation Authority of Nepal</em></strong></li>\n</ul>', 'Among the various chapters of my career, my time at Pokhara Airport remains especially close to my heart.', '4,6', NULL, 141, '/storage/photos/6/Tri Ratna Manandhar.jpg', 'Photo: Tri Ratna Manandhar', '/storage/photos/6/Tri Ratna Manandhar.jpg', NULL, '0', NULL, '0', NULL, 'Among the various chapters of my career, my time at Pokhara Airport remains especially close to my heart.', 'My memoirs from the past', NULL, NULL, '1', '1', 423, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-29T14:33', NULL, NULL, '2025-07-29 08:51:58', '2025-08-03 05:24:46'),
(168, '', 6, NULL, '175386753015809025', 'Thakur Raj Pandey, Furba Gyaljen Sherpa announce candidacy for NMA Presidency', 'thakur-raj-pandey-furba-gyaljen-sherpa-announce-candidacy-for-nma-presidency', NULL, NULL, '<p><strong>KATHMANDU: </strong>The upcoming presidential election of the Nepal Mountaineering Association (NMA), a key institution in Nepal’s mountain tourism sector, is set to see a contest between seasoned tourism professionals.</p>\r\n<p>Among those who have filed their candidacy so far are Thakur Raj Pandey, the current Senior Vice President of NMA and former General Secretary, and Furba Gyaljen Sherpa, a seasoned tourism entrepreneur from Khumbu Pasang Lhamu Rural Municipality-3, Solukhumbu.</p>\r\n<p>Pandey, originally from Dhading, has decades of experience in mountain tourism and is considered a veteran in the sector. Sherpa, meanwhile, brings long-standing expertise in trekking and mountaineering through his trekking company and years of contribution to Nepal’s mountain tourism industry.</p>\r\n<p>According to NMA, the election for positions under Article 16(1)(Ka) of the NMA Election Bylaws will be held on Saturday, 23 August, while elections for posts under Article 16(1)(Cha) are scheduled for Sunday, 24 August at the Nepal Academy, Kamaladi, Kathmandu.</p>\r\n<p>Established in 1973, the Nepal Mountaineering Association is a non-governmental, non-profit alpine club that promotes mountaineering, mountain tourism, and environmental conservation. It is the only authorized body to issue climbing permits for 27 designated trekking peaks across Nepal.</p>\r\n<p>Often described as the institutional backbone of Nepal’s mountain tourism industry, NMA’s leadership plays a crucial role in shaping policies, promoting Himalayan travel globally, and addressing the challenges of sustainable mountaineering. The upcoming presidential election is expected to be closely watched, given its importance to the future direction of Nepal’s mountain tourism sector.</p>', 'The upcoming presidential election of the Nepal Mountaineering Association (NMA), a key institution in Nepal’s mountain tourism sector, is set to see a contest between seasoned tourism professionals.', '2', NULL, 142, '/storage/photos/6/7OKZ3dab_400x400.jpeg', NULL, '/storage/photos/6/7OKZ3dab_400x400.jpeg', NULL, '0', NULL, '0', NULL, 'The upcoming presidential election of the Nepal Mountaineering Association (NMA), a key institution in Nepal’s mountain tourism sector, is set to see a contest between seasoned tourism professionals.', 'Thakur Raj Pandey, Furba Gyaljen Sherpa announce candidacy for NMA Presidency', NULL, NULL, '1', '1', 199, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-30T15:08', '0', '0', '2025-07-30 09:25:30', '2025-08-03 05:24:46'),
(169, '', 6, NULL, '175387066666116227', 'In Pictures: Manaslu Base Camp', 'in-pictures-manaslu-base-camp', NULL, NULL, '', NULL, '7', NULL, 143, '', NULL, '/storage/photos/6/014E9316-7ABC-45EE-A1AC-0B0C9841BA47.JPG', 'Photo Courtesy: SST', '0', NULL, '0', NULL, NULL, NULL, NULL, NULL, '1', '1', 11, '0', '0', '0', '1', '0', '0', '0', '0', 'en', NULL, NULL, NULL, '2025-07-30 10:17:46', '2025-08-03 05:24:46'),
(170, '', 6, NULL, '175393977925394808', 'testt1', 'testt1', 'tadaaaaaaaaaa', NULL, NULL, NULL, '7', NULL, 144, '', NULL, '/storage/photos/1/DSC01399.JPG', NULL, '0', NULL, '0', NULL, NULL, NULL, NULL, NULL, '1', '1', 37, '0', '0', '0', '1', '0', '0', '0', '0', 'en', NULL, '0', '0', '2025-07-31 05:29:39', '2025-08-03 05:24:46'),
(171, '', 6, NULL, '175395061245670523', 'SPCC steps up GLOF preparedness with new early warning project in Khumbu region', 'spcc-steps-up-glof-preparedness-with-new-early-warning-project-in-khumbu-region', NULL, NULL, '<p><strong>KATHMANDU: </strong>The Sagarmatha Pollution Control Committee (SPCC) has rolled out a new project to protect the mountain communities in Khumbu region from the growing threat of glacial lake outburst floods (GLOFs). The project will focus on early warning systems, community training and inclusive disaster preparedness planning.</p>\r\n<p>The project, \'Early Warning and Community-Based Emergency Response Preparedness for GLOF Resilience in Thame and Downstream Villages\', was officially introduced at an inception workshop in Kathmandu on Wednesday. It is supported by the American Himalayan Foundation (AHF) and carried out in partnership with the Khumbu Pasang Lhamu Rural Municipality (KPLRM) and the Cryospheric Society of Nepal (CSN).</p>\r\n<p>Last August, a sudden GLOF from Ngole Lake caused heavy damage to homes, trails, and infrastructure in Thame village, disrupting daily life and trekking activities in the area. While no lives were lost, the incident highlighted how fragile the Everest region is to climate-induced disasters.</p>\r\n<p>SPCC Program Coordinator Pasang Ngima Sherpa emphasized that the project was developed with direct involvement from Indigenous Peoples and Local Communities (IPLCs) and follows internationally recognized guidelines for community-based early warning systems. The new project plans to install early warning devices, including siren systems, hydrological sensors, and SMS alerts, to warn locals and trekkers of potential floods. Village-level response teams will be formed, and communities will receive training on evacuation routes and safety measures to minimize future risks.</p>\r\n<p><img src=\"/storage/photos/6/SPCC.jpeg\" alt=\"\" width=\"800\" height=\"450\"></p>\r\n<p>The project also has strong support from local leaders, experts, and policymakers, who stressed the importance of inclusive disaster planning, integrating indigenous knowledge, and securing key trekking routes often used by tourists visiting the Everest region.</p>\r\n<p>Sonam Gyalzen Sherpa, Member of Parliament from Khumbu, praised local-Sherpa-led SPCC for its decades of pioneering work in Khumbu. He voiced the importance of such local ownership and collaboration between government, NGOs, and grassroots actors for effective disaster preparedness and long-term resilience.</p>\r\n<p>A notable presentation was delivered by Dr. Pasang Yangjee Sherpa, Assistant Professor at the University of British Columbia, who is currently leading the LAPA development process for Khumbu. She expressed concern over the limited representation of Sherpas in scientific studies and urged more inclusive, community-centered research and planning beyond the commonly studied tourist trails. </p>\r\n<p>Similarly, Tashi Lhamu Sherpa, Acting Chairperson of KPLRM, reaffirmed the local government’s commitment to supporting the project and recognized the importance of SPCC’s leadership in the region. </p>\r\n<p>With climate change intensifying risks in the Himalayas, this project is expected to serve as a model for disaster preparedness, not only for locals but also for ensuring safer trekking and mountaineering experiences in the Everest region.</p>', 'The Sagarmatha Pollution Control Committee (SPCC) has rolled out a new project to protect the mountain communities in Khumbu region from the growing threat of glacial lake outburst floods (GLOFs).', '5', NULL, 145, '/storage/photos/6/spcc1.jpeg', NULL, '/storage/photos/6/spcc1.jpeg', NULL, '0', NULL, '0', NULL, 'The Sagarmatha Pollution Control Committee (SPCC) has rolled out a new project to protect the mountain communities in Khumbu region from the growing threat of glacial lake outburst floods (GLOFs).', 'SPCC steps up GLOF preparedness with new early warning project in Khumbu region', NULL, NULL, '1', '1', 520, '0', '1', '0', '1', '0', '0', '0', '0', 'en', '2025-07-31T14:11', '0', '0', '2025-07-31 08:30:12', '2025-08-03 05:24:46'),
(172, '', 6, NULL, '175395200626186958', 'Intrepid Travel marks first ‘Intrepid Day’ in Nepal with culture, connection, and community at heart', 'intrepid-travel-marks-first-intrepid-day-in-nepal-with-culture-connection-and-community-at-heart', 'Tree plantation, heritage clean-up, folk music, and fundraising highlight a day of meaningful travel impact.', NULL, '<p><strong>BHAKTAPUR:</strong> Global tour operator Intrepid Travel celebrated its first-ever ‘Intrepid Day’ on July 24, dedicating the occasion to culture, connection, and community impact. The annual event will now be observed worldwide, reflecting the company’s mission to promote responsible travel and positive change.</p>\n<p>In Nepal, the celebration kicked off at the historic Changunarayan Temple, where Intrepid staff and local partners joined hands to clean the sacred UNESCO World Heritage site. The team then collaborated with the local community forest group to plant over 200 trees, symbolizing a small but meaningful step toward a greener future.</p>\n<p>The day was infused with rich Newari culture — from sharing traditional cuisine to enjoying folk tunes of the sarangi, an instrument long associated with Nepal’s Gandharva community. Participants later explored Bhaktapur’s vibrant alleys, hidden courtyards, and centuries-old architecture, reconnecting with the essence of slow, mindful travel.</p>\n<p>Alongside cultural activities, Intrepid Nepal raised funds for Sagarmatha Next, a partner organization working to reduce mountain waste in the Everest region. This was part of a global fundraising drive that collected AUD $50,000 in just one day, later reaching a total of AUD $150,000 to support more than 50 grassroots partners worldwide.</p>\n<p><em><strong>Also: <a href=\"/travel-leisure/2025/07/28/175368723340405717.html\">Intrepid Travel achieves highest-ever B Corp score amid strengthened social, environmental commitment</a></strong></em></p>\n<p>Intrepid Travel has been a world leader in responsible travel for 35 years. With its own network of destination management companies in 29 countries, Intrepid has unique local expertise and perspectives. Globally recognized for their commitment to transparency and ethical travel, they became B-Corp certified in 2018. Intrepid Travel is also the first tour operator with near-term science-based climate targets through the Science Based Targets Initiative, and its not-for-profit, The Intrepid Foundation, has raised more than $18 million for more than 160 partners.</p>', 'Global tour operator Intrepid Travel celebrated its first-ever ‘Intrepid Day’ on July 24, dedicating the occasion to culture, connection, and community impact.', '3', NULL, 146, '/storage/photos/6/Intrepid Travel.jpg', NULL, '/storage/photos/6/Intrepid Travel.jpg', NULL, '0', NULL, '0', NULL, 'Global tour operator Intrepid Travel celebrated its first-ever ‘Intrepid Day’ on July 24, dedicating the occasion to culture, connection, and community impact.', 'Intrepid Travel marks first ‘Intrepid Day’ in Nepal with culture, connection, and community at heart', NULL, NULL, '1', '1', 42, '1', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-07-31T14:34', NULL, NULL, '2025-07-31 08:53:26', '2025-08-03 05:24:46'),
(173, '', 6, NULL, '175395557056267774', '‘The Tourism Times’ is born!', 'the-tourism-times-is-born', NULL, NULL, '<p><strong>KATHMANDU, AUGUST 1</strong></p>\n<p>The wait is finally over!</p>\n<p>On August 1, 2025, your much-awaited digital media platform, The Tourism Times (T3), has officially launched.</p>\n<p>Published and managed by T. Three Media and Research Pvt. Ltd., The Tourism Times is now live at <span style=\"color:#236fa1;\"><a href=\"/\"><span style=\"color:#236fa1;\">www.thetourismtimes.com</span></a>.</span> </p>\n<p>Recognizing the vast potential of Nepal’s tourism sector, T3 has been launched to deliver fact-based digital stories—from breaking news to in-depth features—for a global audience. Whether you\'re tracking updates on Mt. Everest, exploring remote wildlife reserves in Far-Western Nepal, or staying informed on global mountaineering and adventure trends, T3 brings every story to your fingertips. </p>\n<p>Backed by a team of experienced journalists and commentators, T3 is dedicated to promoting Nepal’s tourism sector on the global stage. Our content caters to climbers, explorers, and adventure seekers, ensuring our coverage adheres to the core principles of journalism: accuracy, balance, credibility, and responsibility. </p>\n<p>From travel and leisure to aviation trends, T3 offers a mix of news, insights, and analysis. We also dive into science, environment, and the climate crisis, keeping you informed on issues that matter. Beyond news, T3 fosters engagement through social media and interactive forums, inviting audiences to discuss and share perspectives. </p>\n<p>This is just the beginning. Stay tuned for more from your go-to digital platform: <span style=\"color:#236fa1;\"><a href=\"/\"><span style=\"color:#236fa1;\">www.thetourismtimes.com</span></a></span></p>\n<p>Here\'s to new adventures in storytelling!</p>\n<ul>\n<li>Editor and Team T3</li>\n</ul>', 'The wait is finally over!\r\n\r\nOn August 1, 2025, your much-awaited digital media platform, The Tourism Times (T3), has officially launched.', '6', NULL, 147, '/storage/photos/6/The Tourism Times.png', NULL, '/storage/photos/6/The Tourism Times.png', NULL, '0', NULL, '0', NULL, 'The wait is finally over!\r\n\r\nOn August 1, 2025, your much-awaited digital media platform, The Tourism Times (T3), has officially launched.', '‘The Tourism Times’ is born!', NULL, NULL, '1', '1', 310, '0', '1', '0', '1', '0', '0', '0', '0', 'en', '2025-07-31T15:31', NULL, NULL, '2025-07-31 09:52:50', '2025-08-03 05:24:46'),
(176, '', 6, NULL, '175420164918572814', 'test', 'test', NULL, NULL, NULL, NULL, '2', NULL, 148, '', NULL, '/storage/photos/1/Gasherbrum I-photo-imagine Nepal.jpg', NULL, '0', NULL, '0', NULL, NULL, NULL, NULL, NULL, '0', '1', 5, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-08-03T11:58', '0', '0', '2025-08-03 06:14:09', '2025-08-03 09:43:58'),
(177, '', 6, NULL, '175421428539468932', 'Testing image', 'testing-image', NULL, NULL, '', NULL, '2', NULL, 149, '', NULL, '/storage/photos/1/12.jpg', NULL, '0', NULL, '0', NULL, NULL, NULL, NULL, NULL, '0', '1', 31, '0', '0', '0', '1', '0', '0', '0', '0', 'en', '2025-08-03T15:29', NULL, NULL, '2025-08-03 09:44:45', '2025-08-03 09:46:23');

-- --------------------------------------------------------

--
-- Table structure for table `cl_newstype_user`
--

CREATE TABLE `cl_newstype_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `newstype_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_newstype_user`
--

INSERT INTO `cl_newstype_user` (`id`, `user_id`, `newstype_id`) VALUES
(29, 2, 2),
(32, 2, 6);

-- --------------------------------------------------------

--
-- Table structure for table `cl_news_categories`
--

CREATE TABLE `cl_news_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `news_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `category` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `category_caption` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_content` text COLLATE utf8mb4_unicode_ci,
  `uri` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ordering` int(11) NOT NULL DEFAULT '0',
  `thumbnail` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int(11) DEFAULT '1',
  `status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cl_news_comments`
--

CREATE TABLE `cl_news_comments` (
  `id` int(10) UNSIGNED NOT NULL,
  `news_id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_news_comments`
--

INSERT INTO `cl_news_comments` (`id`, `news_id`, `first_name`, `last_name`, `comment`, `status`, `created_at`, `updated_at`) VALUES
(325, 167, 'Raju', 'KC', 'Very interesting TR Ji . Thank you', 0, '2025-08-02 04:07:26', '2025-08-02 04:07:26');

-- --------------------------------------------------------

--
-- Table structure for table `cl_news_newstype`
--

CREATE TABLE `cl_news_newstype` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `newstype_id` int(10) UNSIGNED NOT NULL,
  `news_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_news_newstype`
--

INSERT INTO `cl_news_newstype` (`id`, `newstype_id`, `news_id`, `created_at`, `updated_at`) VALUES
(364, 4, 55, NULL, NULL),
(398, 8, 4, NULL, NULL),
(505, 8, 70, NULL, NULL),
(514, 8, 111, NULL, NULL),
(595, 5, 122, NULL, NULL),
(635, 4, 139, NULL, NULL),
(673, 2, 148, NULL, NULL),
(702, 4, 152, NULL, NULL),
(703, 2, 147, NULL, NULL),
(704, 2, 141, NULL, NULL),
(713, 3, 129, NULL, NULL),
(715, 5, 157, NULL, NULL),
(716, 5, 156, NULL, NULL),
(725, 2, 155, NULL, NULL),
(728, 3, 160, NULL, NULL),
(741, 4, 165, NULL, NULL),
(745, 2, 168, NULL, NULL),
(747, 7, 170, NULL, NULL),
(748, 7, 169, NULL, NULL),
(749, 5, 171, NULL, NULL),
(754, 3, 162, NULL, NULL),
(768, 4, 167, NULL, NULL),
(769, 6, 167, NULL, NULL),
(771, 3, 108, NULL, NULL),
(772, 3, 161, NULL, NULL),
(773, 3, 158, NULL, NULL),
(774, 3, 145, NULL, NULL),
(775, 3, 137, NULL, NULL),
(776, 3, 136, NULL, NULL),
(777, 3, 130, NULL, NULL),
(778, 3, 114, NULL, NULL),
(781, 3, 103, NULL, NULL),
(782, 3, 104, NULL, NULL),
(783, 3, 106, NULL, NULL),
(784, 3, 101, NULL, NULL),
(785, 3, 94, NULL, NULL),
(788, 3, 90, NULL, NULL),
(789, 3, 86, NULL, NULL),
(790, 3, 83, NULL, NULL),
(791, 3, 82, NULL, NULL),
(792, 3, 81, NULL, NULL),
(793, 3, 74, NULL, NULL),
(794, 3, 69, NULL, NULL),
(800, 3, 61, NULL, NULL),
(803, 3, 57, NULL, NULL),
(804, 3, 56, NULL, NULL),
(805, 4, 95, NULL, NULL),
(806, 4, 87, NULL, NULL),
(807, 4, 77, NULL, NULL),
(808, 4, 76, NULL, NULL),
(809, 4, 75, NULL, NULL),
(810, 4, 67, NULL, NULL),
(811, 10, 65, NULL, NULL),
(812, 2, 50, NULL, NULL),
(813, 2, 51, NULL, NULL),
(814, 2, 60, NULL, NULL),
(815, 2, 71, NULL, NULL),
(816, 2, 72, NULL, NULL),
(817, 2, 97, NULL, NULL),
(818, 2, 98, NULL, NULL),
(819, 2, 99, NULL, NULL),
(820, 2, 73, NULL, NULL),
(821, 2, 109, NULL, NULL),
(822, 2, 140, NULL, NULL),
(823, 4, 140, NULL, NULL),
(824, 5, 54, NULL, NULL),
(825, 5, 59, NULL, NULL),
(826, 5, 62, NULL, NULL),
(827, 5, 78, NULL, NULL),
(830, 5, 84, NULL, NULL),
(831, 5, 100, NULL, NULL),
(832, 5, 110, NULL, NULL),
(833, 5, 120, NULL, NULL),
(834, 5, 138, NULL, NULL),
(835, 5, 146, NULL, NULL),
(836, 5, 149, NULL, NULL),
(837, 6, 166, NULL, NULL),
(838, 6, 164, NULL, NULL),
(839, 5, 163, NULL, NULL),
(840, 6, 163, NULL, NULL),
(841, 6, 159, NULL, NULL),
(842, 6, 153, NULL, NULL),
(843, 6, 154, NULL, NULL),
(844, 6, 133, NULL, NULL),
(845, 6, 112, NULL, NULL),
(846, 6, 113, NULL, NULL),
(847, 6, 107, NULL, NULL),
(848, 6, 105, NULL, NULL),
(849, 6, 96, NULL, NULL),
(850, 3, 91, NULL, NULL),
(851, 6, 91, NULL, NULL),
(852, 6, 80, NULL, NULL),
(853, 5, 79, NULL, NULL),
(854, 6, 79, NULL, NULL),
(855, 6, 68, NULL, NULL),
(856, 6, 53, NULL, NULL),
(857, 10, 151, NULL, NULL),
(858, 10, 89, NULL, NULL),
(859, 3, 58, NULL, NULL),
(860, 10, 58, NULL, NULL),
(861, 3, 64, NULL, NULL),
(862, 10, 64, NULL, NULL),
(864, 10, 150, NULL, NULL),
(865, 10, 102, NULL, NULL),
(866, 10, 66, NULL, NULL),
(867, 10, 85, NULL, NULL),
(869, 10, 115, NULL, NULL),
(870, 10, 93, NULL, NULL),
(871, 10, 92, NULL, NULL),
(872, 9, 119, NULL, NULL),
(873, 9, 88, NULL, NULL),
(874, 9, 63, NULL, NULL),
(875, 6, 173, NULL, NULL),
(881, 3, 172, NULL, NULL),
(884, 2, 176, NULL, NULL),
(886, 2, 177, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cl_news_type`
--

CREATE TABLE `cl_news_type` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `news_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `template` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'news-list',
  `uri` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_keyword` text COLLATE utf8mb4_unicode_ci,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `in_frontpage` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_menu` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `mobile_menu` enum('0','1') COLLATE utf8mb4_unicode_ci DEFAULT '0',
  `is_childnews` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `parent_id` int(11) DEFAULT '0',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_news_type`
--

INSERT INTO `cl_news_type` (`id`, `news_type`, `template`, `uri`, `meta_keyword`, `meta_description`, `in_frontpage`, `is_menu`, `mobile_menu`, `is_childnews`, `parent_id`, `ordering`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Climbing', 'news-list', 'climbing', NULL, NULL, '1', '1', '1', '0', 0, 1, '1', '2024-09-13 05:40:50', '2024-09-16 10:22:25'),
(3, 'Travel & Leisure', 'news-list', 'travel-leisure', NULL, NULL, '1', '1', '1', '0', 0, 2, '1', '2024-09-13 05:41:56', '2024-09-16 10:22:54'),
(4, 'Aviation', 'news-list', 'aviation', NULL, NULL, '1', '1', '1', '0', 0, 3, '1', '2024-09-13 05:42:25', '2024-09-16 10:23:04'),
(5, 'Environment', 'news-list', 'environment', NULL, NULL, '1', '1', '1', '0', 0, 4, '1', '2024-09-13 05:42:49', '2024-09-16 10:23:15'),
(6, 'T3 Special', 'news-list', 't3-special', NULL, NULL, '1', '1', '1', '0', 0, 5, '1', '2024-09-13 05:43:17', '2024-09-16 10:23:44'),
(7, 'Photo Gallery', 'news-gallery', 'photo-gallery', NULL, NULL, NULL, '1', '1', '0', 0, 9, '1', '2024-09-13 05:45:00', '2025-07-16 09:53:52'),
(8, 'Visual Stories', 'news-video', 'visual-stories', NULL, NULL, '1', '1', '1', '0', 0, 7, '1', '2024-09-13 05:45:52', '2024-09-16 10:23:57'),
(9, 'Science & Innovation', 'news-list', 'science-innovation', NULL, NULL, '1', '1', '1', '0', 0, 8, '1', '2024-09-13 05:46:10', '2024-09-16 10:24:25'),
(10, 'Global', 'news-list', 'global', NULL, NULL, NULL, '1', '1', '0', 0, 6, '1', '2024-09-13 05:46:41', '2025-07-16 09:53:32'),
(11, 'Sponsered Content', 'news-list', 'sponsered-content', NULL, NULL, '0', '1', '1', '0', 0, 10, '1', '2024-09-13 05:47:22', '2024-09-16 10:24:43');

-- --------------------------------------------------------

--
-- Table structure for table `cl_posts`
--

CREATE TABLE `cl_posts` (
  `id` int(10) UNSIGNED NOT NULL,
  `visiter` int(11) DEFAULT '0',
  `post_date` datetime NOT NULL,
  `post_author` int(11) NOT NULL DEFAULT '1',
  `template` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `template_child` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `associated_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_content` longtext COLLATE utf8mb4_unicode_ci,
  `post_excerpt` text COLLATE utf8mb4_unicode_ci,
  `uri` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `post_type` int(11) DEFAULT NULL,
  `post_category` int(11) DEFAULT '0',
  `post_parent` int(11) DEFAULT '0',
  `post_order` int(11) NOT NULL DEFAULT '0',
  `page_banner` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `page_thumbnail` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `page_video` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_tags` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `external_link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `show_in_home` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `published` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `is_active` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `is_draft` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `is_trashed` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `is_password_protected` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `comment` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `page_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lang` enum('en','np') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_posts`
--

INSERT INTO `cl_posts` (`id`, `visiter`, `post_date`, `post_author`, `template`, `template_child`, `post_title`, `sub_title`, `associated_title`, `post_content`, `post_excerpt`, `uri`, `post_type`, `post_category`, `post_parent`, `post_order`, `page_banner`, `page_thumbnail`, `cover`, `page_video`, `meta_title`, `meta_description`, `post_tags`, `external_link`, `status`, `show_in_home`, `published`, `is_active`, `is_draft`, `is_trashed`, `is_password_protected`, `comment`, `page_key`, `lang`, `created_at`, `updated_at`) VALUES
(6, 0, '2025-07-31 09:40:33', 1, NULL, NULL, 'Ms. Deepa Bhandari', 'Chief Administrative Officer', NULL, NULL, NULL, 'test', 13, 0, 0, 2, NULL, '688b921356302.jpeg', NULL, NULL, NULL, NULL, NULL, NULL, '1', '0', '1', '1', '0', '0', '0', '0', '1726139848858561352', 'en', '2024-09-12 11:17:28', '2025-07-31 15:56:03'),
(7, 0, '2025-07-30 04:12:05', 1, NULL, NULL, 'Mr. Dilli Pokhrel', 'Chief Marketing Officer', NULL, NULL, NULL, 'mr-dilli-pokhrel', 13, 0, 0, 3, NULL, '6889f395941f0.jpeg', NULL, NULL, NULL, NULL, NULL, NULL, '1', '0', '1', '1', '0', '0', '0', '0', '1753871253910541751', 'en', '2025-07-30 10:27:33', '2025-07-30 10:27:33');

-- --------------------------------------------------------

--
-- Table structure for table `cl_post_categories`
--

CREATE TABLE `cl_post_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `post_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_caption` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_content` text COLLATE utf8mb4_unicode_ci,
  `uri` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ordering` int(11) NOT NULL DEFAULT '0',
  `thumbnail` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cl_post_type`
--

CREATE TABLE `cl_post_type` (
  `id` int(10) UNSIGNED NOT NULL,
  `post_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_excerpt` varchar(5000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_content` varchar(5000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thumbnail` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thumbnail2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_menu` enum('0','1') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `uri` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `template` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'about-us',
  `ordering` int(11) DEFAULT '0',
  `status` enum('1','0') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `meta_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_post_type`
--

INSERT INTO `cl_post_type` (`id`, `post_type`, `sub_title`, `post_excerpt`, `post_content`, `thumbnail`, `thumbnail2`, `is_menu`, `uri`, `template`, `ordering`, `status`, `meta_title`, `meta_description`, `created_at`, `updated_at`) VALUES
(2, 'About Us', NULL, '<p data-start=\"115\" data-end=\"325\"><em data-start=\"115\" data-end=\"134\">The Tourism Times</em> is a Nepal-based news platform focused on credible and timely coverage of travel and tourism—especially Nepal’s iconic Himalayas, trekking trails, climbing expeditions, and tourism policies.</p>\r\n<p data-start=\"327\" data-end=\"511\">We serve Nepali travelers, global adventurers, tourism professionals, and researchers with trusted news, insightful features, and on-the-ground updates from the heart of the Himalayas. At Tourism Times, our mission is to deliver high-quality journalism that informs, engages, and highlights both the beauty and the challenges of Nepal’s tourism sector.</p>\r\n<p><strong>What We Cover</strong></p>\r\n<ul>\r\n<li>Breaking tourism-related news from Nepal and beyond</li>\r\n<li>In-depth features on trekking, mountaineering, and climbing</li>\r\n<li>Analysis of tourism laws, policies, and developments</li>\r\n<li>Destination guides and local insights</li>\r\n<li>Interviews with experts, guides, and tourism professionals</li>\r\n<li>Weather alerts, safety notices, and travel advisories</li>\r\n</ul>', '<p><strong>The Tourism Times</strong></p>\r\n<p><strong>Communication Registrar Office Regd No: 00318/082-083</strong></p>\r\n<p><strong>Published by T. Three Media and Research Pvt. Ltd.</strong></p>', '686f666470a53.png', '6878a6d835a8c.png', '1', 'about-us', 'posttype-about-us', 2, '1', NULL, NULL, '2024-09-09 10:33:52', '2025-07-28 11:39:16'),
(11, 'Contact Us', NULL, NULL, NULL, '', '', '1', 'contact-us', 'posttype-contact-us', 3, '1', 'contact keyword', 'contact', '2024-09-12 06:38:08', '2025-07-28 11:41:29'),
(12, 'Privacy', NULL, NULL, '<p>Welcome to Tourism Times. We are committed to protecting your privacy and ensuring that your personal information is handled in a safe and responsible manner. This Privacy Policy outlines how we collect, use, and safeguard your information when you visit our website. </p>\r\n<h2 class=\"uk-h5 uk-margin-remove\">Information We Collect</h2>\r\n<p>We may collect the following types of information:</p>\r\n<ul>\r\n<li><strong>Personal Information:</strong> Name, email address, and other contact details when you subscribe to our newsletter or contact us.</li>\r\n<li><strong>Non-Personal Information:</strong> Browser type, IP address, and information about your visit, such as pages viewed and time spent on our site.</li>\r\n</ul>\r\n<h2 class=\"uk-h5 uk-margin-remove\">How We Use Your Information</h2>\r\n<p>We use your information to:</p>\r\n<ul>\r\n<li>Provide and improve our services, including personalized content and recommendations.</li>\r\n<li>Communicate with you, such as sending newsletters, updates, and promotional materials.</li>\r\n<li>Analyze website usage to enhance user experience and site performance.</li>\r\n<li>Comply with legal obligations and protect our rights and interests.</li>\r\n</ul>\r\n<h2 class=\"uk-h5 uk-margin-remove\">Cookies</h2>\r\n<p>We use cookies to improve your experience on our website. Cookies are small text files that are stored on your device when you visit our site. They help us understand how you use our site and allow us to enhance your experience by remembering your preferences and settings.</p>\r\n<h2 class=\"uk-h5 uk-margin-remove\">Third-Party Services</h2>\r\n<p>We may use third-party services to assist with website analytics, advertising, and email marketing. These third parties may collect information about your use of our site in accordance with their own privacy policies.</p>\r\n<h2 class=\"uk-h5 uk-margin-remove\">Data Security</h2>\r\n<p>We implement appropriate technical and organizational measures to protect your personal information against unauthorized access, disclosure, alteration, or destruction.</p>\r\n<h2 class=\"uk-h5 uk-margin-remove\">Your Rights</h2>\r\n<p>You have the right to:</p>\r\n<ul>\r\n<li>Access the personal information we hold about you.</li>\r\n<li>Request correction of any inaccurate or incomplete information.</li>\r\n<li>Request deletion of your personal information, subject to certain exceptions.</li>\r\n<li>Opt out of receiving marketing communications from us at any time.</li>\r\n</ul>', '', '', '1', 'privacy', 'posttype-privacy', 4, '1', NULL, NULL, '2024-09-12 07:02:49', '2025-07-20 10:41:56'),
(13, 'Team T3', NULL, NULL, NULL, '', '', '1', 'team-t3', 'posttype-team', 5, '1', NULL, NULL, '2024-09-12 07:08:54', '2024-09-12 10:45:41'),
(14, 'Advertise with T3', 'Advertisement (Rate Cards)', '<p>Following is the rate card for advertising in The Tourism Times :</p>', '<p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Voluptate atque debitis quia repellat, repellendus reiciendis quasi ipsam itaque modi error quis minus possimus tenetur soluta laborum mollitia architecto qui eius?</p>', '66e2dd84dc927.jpg', '', '0', 'advertise-with-t3', 'posttype-advertise', 6, '1', NULL, NULL, '2024-09-12 07:11:38', '2025-07-09 09:52:47');

-- --------------------------------------------------------

--
-- Table structure for table `cl_roles`
--

CREATE TABLE `cl_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_roles`
--

INSERT INTO `cl_roles` (`id`, `role`, `created_at`, `updated_at`) VALUES
(1, 'SuperAdmin', '2018-07-01 05:56:16', '2020-08-18 05:30:25'),
(2, 'Admin', '2018-07-01 05:56:34', '2020-08-18 05:33:01'),
(4, 'Editor', '2020-08-22 22:37:40', '2024-09-27 05:24:46');

-- --------------------------------------------------------

--
-- Table structure for table `cl_settings`
--

CREATE TABLE `cl_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `num_of_inquiries` int(11) DEFAULT '0',
  `site_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reg_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone2` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name1` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone3` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name2` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone4` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email3` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email4` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_primary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_secondary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` longtext COLLATE utf8mb4_unicode_ci,
  `team` text COLLATE utf8mb4_unicode_ci,
  `facebook_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin_link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `youtube_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter_link` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` text COLLATE utf8mb4_unicode_ci,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `google_map` text COLLATE utf8mb4_unicode_ci,
  `google_map2` text COLLATE utf8mb4_unicode_ci,
  `welcome_text` text COLLATE utf8mb4_unicode_ci,
  `copyright_text` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_settings`
--

INSERT INTO `cl_settings` (`id`, `num_of_inquiries`, `site_name`, `path`, `reg_number`, `phone`, `phone2`, `name1`, `phone3`, `name2`, `phone4`, `email3`, `email4`, `email_primary`, `email_secondary`, `address`, `team`, `facebook_link`, `linkedin_link`, `google_link`, `youtube_link`, `twitter_link`, `meta_title`, `meta_description`, `google_map`, `google_map2`, `welcome_text`, `copyright_text`, `created_at`, `updated_at`) VALUES
(1, 0, 'The Tourism Times  | Breaking tourism-related news from Nepal and beyond', NULL, NULL, '+977 9824085620', '+977 9813295738', NULL, NULL, NULL, NULL, NULL, NULL, 'info@thetourismtimes.com  tourismtimesnepal@gmail.com', 'tourismtimesnepal@gmail.com', 'Kapan, Budhanilkantha-11, Kathmandu', NULL, 'https://www.facebook.com', NULL, 'test', 'https://www.youtube.com', 'https://twitter.com/', 'The Tourism Times | Breaking tourism-related news from Nepal and beyond', 'Breaking tourism-related news from Nepal and beyond', NULL, NULL, NULL, 'Copyright © 2025 The Tourism Times All Rights Reserved.', NULL, '2025-07-28 12:02:55');

-- --------------------------------------------------------

--
-- Table structure for table `cl_teamcategory`
--

CREATE TABLE `cl_teamcategory` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brief` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cl_teamcategory`
--

INSERT INTO `cl_teamcategory` (`id`, `title`, `brief`, `created_at`, `updated_at`) VALUES
(1, 'Default', NULL, '2021-06-23 08:52:13', '2021-06-23 08:53:49');

-- --------------------------------------------------------

--
-- Table structure for table `cl_userroles`
--

CREATE TABLE `cl_userroles` (
  `id` int(10) UNSIGNED NOT NULL,
  `roles` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `capabilities` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 2),
(6, '2024_09_18_172535_create_tags_table', 3),
(7, '2024_09_18_173529_create_news_tag_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `news_tag`
--

CREATE TABLE `news_tag` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `news_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news_tag`
--

INSERT INTO `news_tag` (`id`, `news_id`, `tag_id`, `created_at`, `updated_at`) VALUES
(279, 122, 1, NULL, NULL),
(310, 139, 1, NULL, NULL),
(311, 139, 9, NULL, NULL),
(356, 148, 8, NULL, NULL),
(357, 148, 9, NULL, NULL),
(358, 148, 11, NULL, NULL),
(359, 148, 12, NULL, NULL),
(443, 152, 8, NULL, NULL),
(444, 152, 9, NULL, NULL),
(445, 152, 11, NULL, NULL),
(446, 147, 8, NULL, NULL),
(447, 147, 9, NULL, NULL),
(448, 147, 12, NULL, NULL),
(449, 141, 8, NULL, NULL),
(450, 141, 9, NULL, NULL),
(472, 129, 8, NULL, NULL),
(473, 129, 9, NULL, NULL),
(479, 157, 10, NULL, NULL),
(480, 156, 1, NULL, NULL),
(481, 156, 8, NULL, NULL),
(482, 156, 9, NULL, NULL),
(483, 156, 10, NULL, NULL),
(484, 156, 12, NULL, NULL),
(525, 155, 8, NULL, NULL),
(526, 155, 9, NULL, NULL),
(527, 155, 11, NULL, NULL),
(528, 155, 12, NULL, NULL),
(536, 160, 8, NULL, NULL),
(537, 160, 9, NULL, NULL),
(538, 160, 11, NULL, NULL),
(580, 165, 1, NULL, NULL),
(581, 165, 9, NULL, NULL),
(582, 165, 10, NULL, NULL),
(589, 168, 8, NULL, NULL),
(590, 168, 9, NULL, NULL),
(591, 168, 10, NULL, NULL),
(592, 168, 12, NULL, NULL),
(593, 171, 8, NULL, NULL),
(594, 171, 10, NULL, NULL),
(613, 162, 8, NULL, NULL),
(614, 162, 9, NULL, NULL),
(615, 162, 10, NULL, NULL),
(616, 162, 11, NULL, NULL),
(617, 162, 12, NULL, NULL),
(678, 167, 8, NULL, NULL),
(679, 167, 9, NULL, NULL),
(680, 108, 1, NULL, NULL),
(681, 108, 8, NULL, NULL),
(682, 108, 9, NULL, NULL),
(683, 108, 10, NULL, NULL),
(684, 108, 11, NULL, NULL),
(685, 108, 12, NULL, NULL),
(686, 161, 8, NULL, NULL),
(687, 161, 9, NULL, NULL),
(688, 161, 11, NULL, NULL),
(689, 161, 12, NULL, NULL),
(690, 158, 8, NULL, NULL),
(691, 158, 9, NULL, NULL),
(692, 158, 10, NULL, NULL),
(693, 158, 11, NULL, NULL),
(694, 158, 12, NULL, NULL),
(695, 145, 8, NULL, NULL),
(696, 145, 9, NULL, NULL),
(697, 145, 11, NULL, NULL),
(698, 145, 12, NULL, NULL),
(699, 137, 8, NULL, NULL),
(700, 137, 9, NULL, NULL),
(701, 136, 8, NULL, NULL),
(702, 136, 9, NULL, NULL),
(703, 130, 8, NULL, NULL),
(704, 130, 9, NULL, NULL),
(705, 114, 8, NULL, NULL),
(706, 114, 9, NULL, NULL),
(710, 103, 8, NULL, NULL),
(711, 104, 8, NULL, NULL),
(712, 106, 8, NULL, NULL),
(713, 106, 9, NULL, NULL),
(714, 101, 8, NULL, NULL),
(715, 94, 8, NULL, NULL),
(717, 90, 8, NULL, NULL),
(718, 86, 8, NULL, NULL),
(719, 83, 8, NULL, NULL),
(720, 81, 8, NULL, NULL),
(721, 74, 8, NULL, NULL),
(722, 69, 8, NULL, NULL),
(725, 61, 8, NULL, NULL),
(727, 57, 8, NULL, NULL),
(728, 56, 8, NULL, NULL),
(729, 75, 8, NULL, NULL),
(730, 65, 8, NULL, NULL),
(731, 65, 9, NULL, NULL),
(732, 65, 10, NULL, NULL),
(733, 65, 11, NULL, NULL),
(734, 65, 12, NULL, NULL),
(735, 50, 1, NULL, NULL),
(736, 50, 8, NULL, NULL),
(737, 51, 8, NULL, NULL),
(738, 51, 9, NULL, NULL),
(739, 51, 12, NULL, NULL),
(740, 60, 8, NULL, NULL),
(741, 60, 9, NULL, NULL),
(742, 60, 10, NULL, NULL),
(743, 60, 11, NULL, NULL),
(744, 60, 12, NULL, NULL),
(745, 71, 8, NULL, NULL),
(746, 71, 9, NULL, NULL),
(747, 71, 10, NULL, NULL),
(748, 71, 11, NULL, NULL),
(749, 71, 12, NULL, NULL),
(750, 72, 8, NULL, NULL),
(751, 72, 9, NULL, NULL),
(752, 72, 12, NULL, NULL),
(753, 97, 8, NULL, NULL),
(754, 98, 8, NULL, NULL),
(755, 99, 8, NULL, NULL),
(756, 73, 8, NULL, NULL),
(757, 109, 8, NULL, NULL),
(758, 109, 9, NULL, NULL),
(759, 140, 8, NULL, NULL),
(760, 140, 9, NULL, NULL),
(761, 54, 10, NULL, NULL),
(762, 59, 10, NULL, NULL),
(763, 62, 8, NULL, NULL),
(764, 62, 10, NULL, NULL),
(765, 78, 10, NULL, NULL),
(767, 84, 1, NULL, NULL),
(768, 84, 10, NULL, NULL),
(769, 100, 8, NULL, NULL),
(770, 110, 10, NULL, NULL),
(771, 120, 8, NULL, NULL),
(772, 120, 9, NULL, NULL),
(773, 146, 10, NULL, NULL),
(774, 149, 10, NULL, NULL),
(775, 166, 8, NULL, NULL),
(776, 166, 9, NULL, NULL),
(777, 166, 11, NULL, NULL),
(778, 166, 12, NULL, NULL),
(779, 164, 8, NULL, NULL),
(780, 164, 9, NULL, NULL),
(781, 164, 12, NULL, NULL),
(782, 163, 10, NULL, NULL),
(783, 159, 8, NULL, NULL),
(784, 159, 9, NULL, NULL),
(785, 159, 10, NULL, NULL),
(786, 159, 11, NULL, NULL),
(787, 159, 12, NULL, NULL),
(788, 153, 8, NULL, NULL),
(789, 153, 9, NULL, NULL),
(790, 153, 11, NULL, NULL),
(791, 153, 12, NULL, NULL),
(792, 154, 8, NULL, NULL),
(793, 154, 9, NULL, NULL),
(794, 133, 8, NULL, NULL),
(795, 133, 9, NULL, NULL),
(796, 112, 8, NULL, NULL),
(797, 112, 9, NULL, NULL),
(798, 113, 8, NULL, NULL),
(799, 113, 9, NULL, NULL),
(800, 107, 8, NULL, NULL),
(801, 107, 9, NULL, NULL),
(802, 105, 8, NULL, NULL),
(803, 105, 9, NULL, NULL),
(804, 96, 8, NULL, NULL),
(805, 91, 8, NULL, NULL),
(806, 80, 8, NULL, NULL),
(807, 79, 8, NULL, NULL),
(808, 68, 8, NULL, NULL),
(809, 53, 8, NULL, NULL),
(810, 53, 9, NULL, NULL),
(811, 53, 11, NULL, NULL),
(812, 53, 12, NULL, NULL),
(813, 151, 1, NULL, NULL),
(814, 151, 8, NULL, NULL),
(815, 151, 9, NULL, NULL),
(816, 151, 10, NULL, NULL),
(817, 151, 11, NULL, NULL),
(818, 89, 8, NULL, NULL),
(819, 58, 8, NULL, NULL),
(820, 64, 8, NULL, NULL),
(823, 150, 1, NULL, NULL),
(824, 150, 8, NULL, NULL),
(825, 150, 9, NULL, NULL),
(826, 150, 10, NULL, NULL),
(827, 102, 8, NULL, NULL),
(828, 85, 8, NULL, NULL),
(830, 115, 8, NULL, NULL),
(831, 115, 9, NULL, NULL),
(832, 93, 8, NULL, NULL),
(833, 92, 8, NULL, NULL),
(834, 119, 1, NULL, NULL),
(835, 88, 1, NULL, NULL),
(836, 63, 1, NULL, NULL),
(837, 63, 8, NULL, NULL),
(838, 173, 1, NULL, NULL),
(839, 173, 8, NULL, NULL),
(840, 173, 9, NULL, NULL),
(841, 173, 10, NULL, NULL),
(842, 173, 11, NULL, NULL),
(843, 173, 12, NULL, NULL),
(864, 172, 8, NULL, NULL),
(865, 172, 9, NULL, NULL),
(866, 172, 11, NULL, NULL),
(867, 172, 12, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_user`
--

CREATE TABLE `role_user` (
  `id` int(10) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_user`
--

INSERT INTO `role_user` (`id`, `role_id`, `user_id`, `created_at`, `updated_at`) VALUES
(19, 4, 2, NULL, NULL),
(20, 4, 3, NULL, NULL),
(21, 4, 4, NULL, NULL),
(22, 4, 5, NULL, NULL),
(29, 4, 7, NULL, NULL),
(30, 1, 6, NULL, NULL),
(31, 4, 8, NULL, NULL),
(32, 4, 9, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `title`, `status`, `created_at`, `updated_at`) VALUES
(1, 'technology', '1', '2024-09-19 05:58:33', '2024-09-19 07:31:17'),
(7, 'travels', '0', '2024-09-19 07:26:34', '2025-07-16 10:34:11'),
(8, 'tourism', '1', '2024-09-19 07:26:44', '2024-09-19 07:26:44'),
(9, 'travel', '1', '2025-07-06 09:22:32', '2025-07-06 09:22:32'),
(10, 'environment', '1', '2025-07-20 10:42:35', '2025-07-20 10:42:35'),
(11, 'hospitality', '1', '2025-07-20 10:43:14', '2025-07-20 10:43:14'),
(12, 'trekking', '1', '2025-07-20 10:43:21', '2025-07-20 10:43:21');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `s_password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pin` int(11) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `s_password`, `pin`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Cyberlink', 'root@admin.com', NULL, '$2y$10$bkfjB.2syJg78umiyDc4ruvL1eZQpAlWni1Tml8AdeGmK33xwPdoa', NULL, 8910, 'OZ5T8O8MLj6vsvEdVNimw1XilgqS3wuqU63M8TNYlVqbJnoVShOcIOoj5x2Q', '2020-12-21 09:16:49', '2020-12-21 09:16:49'),
(6, 'Tourism Times', 'tourismtimes@gmail.com', NULL, '$2y$10$iEGjhhVeY9bIJqq7Pptx7ueRYXRnTx.ahwK2pChZkWz3HkS/kPWc.', 'admin@admin', 1100, NULL, '2024-09-22 06:24:44', '2025-03-18 04:04:40'),
(8, 'Sangam', 'editor@tourismtimes.com', NULL, '$2y$10$qPsznpDYtmlsWvqVzbO68OY3rQoaNXJls6Kmxz0vmPKBhcRnZoG5C', 'editor@123#', 1100, NULL, '2024-09-24 05:53:38', '2024-11-15 05:20:00'),
(9, 'Writer', 'writer@gmail.com', NULL, '$2y$10$mxnKwbjglW1dFQhMsz8jYu1okTRRv8HVnPtVIcC385CYUr335erxi', 'writer@123#', 1100, NULL, '2024-09-24 07:01:13', '2024-11-15 05:19:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cl_adminmenu_user`
--
ALTER TABLE `cl_adminmenu_user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_admin_menu`
--
ALTER TABLE `cl_admin_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_advertisement`
--
ALTER TABLE `cl_advertisement`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_authors`
--
ALTER TABLE `cl_authors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_banner`
--
ALTER TABLE `cl_banner`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_content_writer`
--
ALTER TABLE `cl_content_writer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_media`
--
ALTER TABLE `cl_media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_members`
--
ALTER TABLE `cl_members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_multiple_document`
--
ALTER TABLE `cl_multiple_document`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_multiple_image`
--
ALTER TABLE `cl_multiple_image`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_news`
--
ALTER TABLE `cl_news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_newstype_user`
--
ALTER TABLE `cl_newstype_user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_news_categories`
--
ALTER TABLE `cl_news_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_news_comments`
--
ALTER TABLE `cl_news_comments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_news_newstype`
--
ALTER TABLE `cl_news_newstype`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_news_type`
--
ALTER TABLE `cl_news_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_posts`
--
ALTER TABLE `cl_posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_post_categories`
--
ALTER TABLE `cl_post_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_post_type`
--
ALTER TABLE `cl_post_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_roles`
--
ALTER TABLE `cl_roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_settings`
--
ALTER TABLE `cl_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_teamcategory`
--
ALTER TABLE `cl_teamcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cl_userroles`
--
ALTER TABLE `cl_userroles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news_tag`
--
ALTER TABLE `news_tag`
  ADD PRIMARY KEY (`id`),
  ADD KEY `news_tag_news_id_foreign` (`news_id`),
  ADD KEY `news_tag_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `role_user`
--
ALTER TABLE `role_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_user_user_id_foreign` (`user_id`),
  ADD KEY `role_user_role_id_foreign` (`role_id`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cl_adminmenu_user`
--
ALTER TABLE `cl_adminmenu_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `cl_admin_menu`
--
ALTER TABLE `cl_admin_menu`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `cl_advertisement`
--
ALTER TABLE `cl_advertisement`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `cl_banner`
--
ALTER TABLE `cl_banner`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cl_content_writer`
--
ALTER TABLE `cl_content_writer`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cl_media`
--
ALTER TABLE `cl_media`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cl_members`
--
ALTER TABLE `cl_members`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cl_multiple_document`
--
ALTER TABLE `cl_multiple_document`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cl_multiple_image`
--
ALTER TABLE `cl_multiple_image`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `cl_news`
--
ALTER TABLE `cl_news`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- AUTO_INCREMENT for table `cl_newstype_user`
--
ALTER TABLE `cl_newstype_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `cl_news_categories`
--
ALTER TABLE `cl_news_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cl_news_comments`
--
ALTER TABLE `cl_news_comments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=326;

--
-- AUTO_INCREMENT for table `cl_news_newstype`
--
ALTER TABLE `cl_news_newstype`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=887;

--
-- AUTO_INCREMENT for table `cl_news_type`
--
ALTER TABLE `cl_news_type`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `cl_posts`
--
ALTER TABLE `cl_posts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `cl_post_categories`
--
ALTER TABLE `cl_post_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cl_post_type`
--
ALTER TABLE `cl_post_type`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `cl_roles`
--
ALTER TABLE `cl_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cl_settings`
--
ALTER TABLE `cl_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cl_teamcategory`
--
ALTER TABLE `cl_teamcategory`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cl_userroles`
--
ALTER TABLE `cl_userroles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `news_tag`
--
ALTER TABLE `news_tag`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=868;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `role_user`
--
ALTER TABLE `role_user`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `news_tag`
--
ALTER TABLE `news_tag`
  ADD CONSTRAINT `news_tag_news_id_foreign` FOREIGN KEY (`news_id`) REFERENCES `cl_news` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `news_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
