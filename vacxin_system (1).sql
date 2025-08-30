-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th8 27, 2025 lúc 04:59 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `vacxin_system`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `doctor`
--

CREATE TABLE `doctor` (
  `id` bigint(20) NOT NULL,
  `licenseNumber` varchar(255) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `yearsOfExperience` int(11) NOT NULL,
  `employee_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `doctor`
--

INSERT INTO `doctor` (`id`, `licenseNumber`, `specialization`, `yearsOfExperience`, `employee_id`) VALUES
(1, '1345678934', 'Điều trị bệnh truyền nhiễm', 4, 11),
(2, '3405701112', 'Điều trị bệnh truyền nhiễm', 7, 12),
(3, '303487753', 'Điều trị bệnh truyền nhiễm', 2, 13),
(4, '3213479273', 'Phòng chống dịch bệnh', 6, 14),
(5, '1998724585', 'Phòng chống dịch bệnh', 3, 15),
(6, '7659884602', 'Chuyên khoa tiêm chủng', 10, 16),
(7, '1333620769', 'Chuyên khoa tiêm chủng', 8, 17),
(8, '3490968653', 'Chuyên khoa tiêm chủng', 7, 18),
(9, '3103250685', 'Chuyên khoa tiêm chủng', 5, 19),
(10, '7992991295', 'Chuyên khoa tiêm chủng', 5, 20);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employee`
--

CREATE TABLE `employee` (
  `id` bigint(20) NOT NULL,
  `department` varchar(255) DEFAULT NULL,
  `salary` double NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `location_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `employee`
--

INSERT INTO `employee` (`id`, `department`, `salary`, `user_id`, `location_id`) VALUES
(1, 'Tài chính và Hành chính', 7165982, 11, 3),
(2, 'Tài chính và Hành chính', 4877076, 12, 2),
(3, 'Tài chính và Hành chính', 7568707, 13, 2),
(4, 'Tài chính và Hành chính', 8609811, 14, 3),
(5, 'Tài chính và Hành chính', 9862216, 15, 4),
(6, 'Dịch vụ và Hỗ trợ Khách hàng', 1998462, 16, 5),
(7, 'Dịch vụ và Hỗ trợ Khách hàng', 4917529, 17, 6),
(8, 'Dịch vụ và Hỗ trợ Khách hàng', 8805873, 18, 7),
(9, 'Dịch vụ và Hỗ trợ Khách hàng', 9314783, 19, 8),
(10, 'Dịch vụ và Hỗ trợ Khách hàng', 3617098, 20, 2),
(11, 'Chẩn đoán và Điều trị', 7883438, 21, 2),
(12, 'Chẩn đoán và Điều trị', 6043240, 22, 2),
(13, 'Chẩn đoán và Điều trị', 7091511, 23, 3),
(14, 'Chẩn đoán và Điều trị', 9246724, 24, 3),
(15, 'Chẩn đoán và Điều trị', 7188493, 25, 4),
(16, 'Tiêm chủng', 8097201, 26, 5),
(17, 'Tiêm chủng', 6277671, 27, 6),
(18, 'Tiêm chủng', 7597589, 28, 7),
(19, 'Tiêm chủng', 7273827, 29, 8),
(20, 'Tiêm chủng', 3708705, 30, 4),
(21, 'test', 20000, 504, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `notification`
--

CREATE TABLE `notification` (
  `id` bigint(20) NOT NULL,
  `message` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  `createdAt` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `notification`
--

INSERT INTO `notification` (`id`, `message`, `user_id`, `createdAt`) VALUES
(28, '🔔 Nhắc nhở: Lê Thị Ngọc Ánh có lịch tiêm vào ngày mai (2025-08-22) tại Phòng tiêm chủng SAFPO', 323, NULL),
(29, '🔔 Nhắc nhở: Cao My Na có lịch tiêm vào ngày mai (2025-08-22) tại Trung Tâm Y Tế Dự Phòng Đà Nẵng', 503, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `patient`
--

CREATE TABLE `patient` (
  `id` bigint(20) NOT NULL,
  `idCard` varchar(255) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `patient`
--

INSERT INTO `patient` (`id`, `idCard`, `note`, `user_id`) VALUES
(1, 'SV4480124464846', '', 31),
(2, 'SV4481020095728', '', 32),
(3, 'SV4481921451200', '', 33),
(4, 'SV4482020018115', '', 34),
(5, 'SV4482221498131', '', 35),
(6, 'SV4482421670232', '', 36),
(7, 'SV4482520297401', '', 37),
(8, 'SV4482720168222', '', 38),
(9, 'SV4482903006606', '', 39),
(10, 'SV4483020460541', '', 40),
(11, 'SV4483421505202', '', 41),
(12, 'SV4483421735225', '', 42),
(13, 'SV4483620486516', '', 43),
(14, 'SV4483620728556', '', 44),
(15, 'SV4483622357178', '', 45),
(16, 'SV4483721201599', '', 46),
(17, 'SV4483721241467', '', 47),
(18, 'SV4483820054231', '', 48),
(19, 'SV4483820165736', '', 49),
(20, 'SV4483821370092', '', 50),
(21, 'SV4483821412030', '', 51),
(22, 'SV4483821964181', '', 52),
(23, 'SV4483822656971', '', 53),
(24, 'SV4483822785400', '', 54),
(25, 'SV4483822874878', '', 55),
(26, 'SV4483822915493', '', 56),
(27, 'SV4483823106715', '', 57),
(28, 'SV4483823183783', '', 58),
(29, 'SV4483823250734', '', 59),
(30, 'SV4483823280797', '', 60),
(31, 'SV4483823476820', '', 61),
(32, 'SV4483823959240', '', 62),
(33, 'SV4483824398141', '', 63),
(34, 'SV4484016088444', '', 64),
(35, 'SV4484016099318', '', 65),
(36, 'SV4484016119322', '', 66),
(37, 'SV4484016127205', '', 67),
(38, 'SV4484016135358', '', 68),
(39, 'SV4484016141274', '', 69),
(40, 'SV4484016141486', '', 70),
(41, 'SV4484016165208', '', 71),
(42, 'SV4484016165407', '', 72),
(43, 'SV4484016206073', '', 73),
(44, 'SV4484016230810', '', 74),
(45, 'SV4484016244489', '', 75),
(46, 'SV4484016255493', '', 76),
(47, 'SV4484016261051', '', 77),
(48, 'SV4484016274941', '', 78),
(49, 'SV4484016317241', '', 79),
(50, 'SV4484016341103', '', 80),
(51, 'SV4484016362103', '', 81),
(52, 'SV4484016373734', '', 82),
(53, 'SV4484016448130', '', 83),
(54, 'SV4484016465589', '', 84),
(55, 'SV4484016465601', '', 85),
(56, 'SV4484016471212', '', 86),
(57, 'SV4484016533042', '', 87),
(58, 'SV4484016561630', '', 88),
(59, 'SV4484016567702', '', 89),
(60, 'SV4484016584314', '', 90),
(61, 'SV4484016609790', '', 91),
(62, 'SV4484016621932', '', 92),
(63, 'SV4484016632587', '', 93),
(64, 'SV4484016739972', '', 94),
(65, 'SV4484016746453', '', 95),
(66, 'SV4484016751035', '', 96),
(67, 'SV4484016761594', '', 97),
(68, 'SV4484016769365', '', 98),
(69, 'SV4484016788999', '', 99),
(70, 'SV4484016789027', '', 100),
(71, 'SV4484016813562', '', 101),
(72, 'SV4484016836335', '', 102),
(73, 'SV4484016836338', '', 103),
(74, 'SV4484016843388', '', 104),
(75, 'SV4484016846737', '', 105),
(76, 'SV4484016846945', '', 106),
(77, 'SV4484016856481', '', 107),
(78, 'SV4484016887597', '', 108),
(79, 'SV4484016964052', '', 109),
(80, 'SV4484016997228', '', 110),
(81, 'SV4484016997230', '', 111),
(82, 'SV4484016997239', '', 112),
(83, 'SV4484017025342', '', 113),
(84, 'SV4484017031149', '', 114),
(85, 'SV4484017036234', '', 115),
(86, 'SV4484017067020', '', 116),
(87, 'SV4484017075380', '', 117),
(88, 'SV4484017075697', '', 118),
(89, 'SV4484017088601', '', 119),
(90, 'SV4484017137855', '', 120),
(91, 'SV4484017146062', '', 121),
(92, 'SV4484017188674', '', 122),
(93, 'SV4484017192286', '', 123),
(94, 'SV4484017204335', '', 124),
(95, 'SV4484017229074', '', 125),
(96, 'SV4484017241050', '', 126),
(97, 'SV4484017281513', '', 127),
(98, 'SV4484017288976', '', 128),
(99, 'SV4484017290397', '', 129),
(100, 'SV4484017295726', '', 130),
(101, 'SV4484017332978', '', 131),
(102, 'SV4484017337805', '', 132),
(103, 'SV4484017369183', '', 133),
(104, 'SV4484017382822', '', 134),
(105, 'SV4484017387006', '', 135),
(106, 'SV4484017393733', '', 136),
(107, 'SV4484017419267', '', 137),
(108, 'SV4484017429483', '', 138),
(109, 'SV4484017430800', '', 139),
(110, 'SV4484017458828', '', 140),
(111, 'SV4484017467260', '', 141),
(112, 'SV4484017472504', '', 142),
(113, 'SV4484017506074', '', 143),
(114, 'SV4484017632268', '', 144),
(115, 'SV4484017635801', '', 145),
(116, 'SV4484017638834', '', 146),
(117, 'SV4484017669417', '', 147),
(118, 'SV4484017727984', '', 148),
(119, 'SV4484017728008', '', 149),
(120, 'SV4484017730527', '', 150),
(121, 'SV4484017747655', '', 151),
(122, 'SV4484017771119', '', 152),
(123, 'SV4484017775875', '', 153),
(124, 'SV4484017779025', '', 154),
(125, 'SV4484017803237', '', 155),
(126, 'SV4484017806535', '', 156),
(127, 'SV4484017842971', '', 157),
(128, 'SV4484017848069', '', 158),
(129, 'SV4484017849210', '', 159),
(130, 'SV4484017865863', '', 160),
(131, 'SV4484017870584', '', 161),
(132, 'SV4484017870590', '', 162),
(133, 'SV4484017871013', '', 163),
(134, 'SV4484017872291', '', 164),
(135, 'SV4484017877313', '', 165),
(136, 'SV4484017878063', '', 166),
(137, 'SV4484017879682', '', 167),
(138, 'SV4484017882403', '', 168),
(139, 'SV4484017882521', '', 169),
(140, 'SV4484017889093', '', 170),
(141, 'SV4484017889096', '', 171),
(142, 'SV4484017891134', '', 172),
(143, 'SV4484017892192', '', 173),
(144, 'SV4484017896364', '', 174),
(145, 'SV4484017897370', '', 175),
(146, 'SV4484017904253', '', 176),
(147, 'SV4484018006374', '', 177),
(148, 'SV4484018039824', '', 178),
(149, 'SV4484018298792', '', 179),
(150, 'SV4484018323653', '', 180),
(151, 'SV4484018329440', '', 181),
(152, 'SV4484018332402', '', 182),
(153, 'SV4484018344909', '', 183),
(154, 'SV4484018346302', '', 184),
(155, 'SV4484018357283', '', 185),
(156, 'SV4484018360583', '', 186),
(157, 'SV4484018362133', '', 187),
(158, 'SV4484018690473', '', 188),
(159, 'SV4484018816949', '', 189),
(160, 'SV4484018848731', '', 190),
(161, 'SV4484018851213', '', 191),
(162, 'SV4484018860106', '', 192),
(163, 'SV4484018903369', '', 193),
(164, 'SV4484018906690', '', 194),
(165, 'SV4484019020697', '', 195),
(166, 'SV4484019100589', '', 196),
(167, 'SV4484019239758', '', 197),
(168, 'SV4484019259032', '', 198),
(169, 'SV4484019282998', '', 199),
(170, 'SV4484019295214', '', 200),
(171, 'SV4484024338506', '', 201),
(172, 'SV4484026203244', '', 202),
(173, 'SV4484026206677', '', 203),
(174, 'SV4484216221698', '', 204),
(175, 'SV4484216587948', '', 205),
(176, 'SV4484216665242', '', 206),
(177, 'SV4484216854576', '', 207),
(178, 'SV4484216953414', '', 208),
(179, 'SV4484216974643', '', 209),
(180, 'SV4484216987090', '', 210),
(181, 'SV4484216987763', '', 211),
(182, 'SV4484216989069', '', 212),
(183, 'SV4484216991403', '', 213),
(184, 'SV4484216993276', '', 214),
(185, 'SV4484216996146', '', 215),
(186, 'SV4484217006961', '', 216),
(187, 'SV4484217011342', '', 217),
(188, 'SV4484217011753', '', 218),
(189, 'SV4484217019905', '', 219),
(190, 'SV4484217022601', '', 220),
(191, 'SV4484217025703', '', 221),
(192, 'SV4484217025706', '', 222),
(193, 'SV4484217026291', '', 223),
(194, 'SV4484217030524', '', 224),
(195, 'SV4484217030789', '', 225),
(196, 'SV4484217033321', '', 226),
(197, 'SV4484217033686', '', 227),
(198, 'SV4484217037866', '', 228),
(199, 'SV4484217042720', '', 229),
(200, 'SV4484217049414', '', 230),
(201, 'SV4484217053022', '', 231),
(202, 'SV4484217057825', '', 232),
(203, 'SV4484217060541', '', 233),
(204, 'SV4484217060720', '', 234),
(205, 'SV4484217062712', '', 235),
(206, 'SV4484217063168', '', 236),
(207, 'SV4484217063833', '', 237),
(208, 'SV4484217067074', '', 238),
(209, 'SV4484217067908', '', 239),
(210, 'SV4484217071916', '', 240),
(211, 'SV4484217071942', '', 241),
(212, 'SV4484217075294', '', 242),
(213, 'SV4484217075856', '', 243),
(214, 'SV4484217076279', '', 244),
(215, 'SV4484217082808', '', 245),
(216, 'SV4484217090061', '', 246),
(217, 'SV4484217094966', '', 247),
(218, 'SV4484217095046', '', 248),
(219, 'SV4484217095065', '', 249),
(220, 'SV4484217095207', '', 250),
(221, 'SV4484217095803', '', 251),
(222, 'SV4484217096283', '', 252),
(223, 'SV4484217096315', '', 253),
(224, 'SV4484217099046', '', 254),
(225, 'SV4484217099341', '', 255),
(226, 'SV4484217099430', '', 256),
(227, 'SV4484217099650', '', 257),
(228, 'SV4484217100131', '', 258),
(229, 'SV4484217100946', '', 259),
(230, 'SV4484217101622', '', 260),
(231, 'SV4484217101692', '', 261),
(232, 'SV4484217101701', '', 262),
(233, 'SV4484217101855', '', 263),
(234, 'SV4484217102026', '', 264),
(235, 'SV4484217102077', '', 265),
(236, 'SV4484217103063', '', 266),
(237, 'SV4484217106267', '', 267),
(238, 'SV4484217108134', '', 268),
(239, 'SV4484217109145', '', 269),
(240, 'SV4484217111728', '', 270),
(241, 'SV4484217112730', '', 271),
(242, 'SV4484217113757', '', 272),
(243, 'SV4484217115437', '', 273),
(244, 'SV4484217115748', '', 274),
(245, 'SV4484217115768', '', 275),
(246, 'SV4484217118208', '', 276),
(247, 'SV4484217119158', '', 277),
(248, 'SV4484217125415', '', 278),
(249, 'SV4484217129966', '', 279),
(250, 'SV4484217133978', '', 280),
(251, 'SV4484217142666', '', 281),
(252, 'SV4484217145071', '', 282),
(253, 'SV4484217145233', '', 283),
(254, 'SV4484217157806', '', 284),
(255, 'SV4484217159380', '', 285),
(256, 'SV4484217168953', '', 286),
(257, 'SV4484217169554', '', 287),
(258, 'SV4484217176372', '', 288),
(259, 'SV4484217187802', '', 289),
(260, 'SV4484217188920', '', 290),
(261, 'SV4484217189846', '', 291),
(262, 'SV4484217190315', '', 292),
(263, 'SV4484217201740', '', 293),
(264, 'SV4484217248026', '', 294),
(265, 'SV4484217316982', '', 295),
(266, 'SV4484217345754', '', 296),
(267, 'SV4484217409301', '', 297),
(268, 'SV4484217425411', '', 298),
(269, 'SV4484217458619', '', 299),
(270, 'SV4484217459763', '', 300),
(271, 'SV4484217460558', '', 301),
(272, 'SV4484217466582', '', 302),
(273, 'SV4484217474399', '', 303),
(274, 'SV4484217497620', '', 304),
(275, 'SV4484217624725', '', 305),
(276, 'SV4484220635394', '', 306),
(277, 'SV4484221090564', '', 307),
(278, 'SV4484221165326', '', 308),
(279, 'SV4484420005524', '', 309),
(280, 'SV4484420005854', '', 310),
(281, 'SV4484420008705', '', 311),
(282, 'SV4484420009251', '', 312),
(283, 'SV4484420010725', '', 313),
(284, 'SV4484420017003', '', 314),
(285, 'SV4484420018719', '', 315),
(286, 'SV4484420019048', '', 316),
(287, 'SV4484420019155', '', 317),
(288, 'SV4484420019911', '', 318),
(289, 'SV4484420020005', '', 319),
(290, 'SV4484420022332', '', 320),
(291, 'SV4484420025422', '', 321),
(292, 'SV4484420027386', '', 322),
(293, 'SV4484420031401', '', 323),
(294, 'SV4484420038922', '', 324),
(295, 'SV4484420040437', '', 325),
(296, 'SV4484420043640', '', 326),
(297, 'SV4484420044260', '', 327),
(298, 'SV4484420045072', '', 328),
(299, 'SV4484420046808', '', 329),
(300, 'SV4484420049761', '', 330),
(301, 'SV4484420049898', '', 331),
(302, 'SV4484420051009', '', 332),
(303, 'SV4484420051014', '', 333),
(304, 'SV4484420055245', '', 334),
(305, 'SV4484420055677', '', 335),
(306, 'SV4484420059657', '', 336),
(307, 'SV4484420059850', '', 337),
(308, 'SV4484420062037', '', 338),
(309, 'SV4484420064462', '', 339),
(310, 'SV4484420064989', '', 340),
(311, 'SV4484420072668', '', 341),
(312, 'SV4484420076909', '', 342),
(313, 'SV4484420079564', '', 343),
(314, 'SV4484420081653', '', 344),
(315, 'SV4484420081941', '', 345),
(316, 'SV4484420085307', '', 346),
(317, 'SV4484420088012', '', 347),
(318, 'SV4484420088764', '', 348),
(319, 'SV4484420089566', '', 349),
(320, 'SV4484420090707', '', 350),
(321, 'SV4484420092284', '', 351),
(322, 'SV4484420094218', '', 352),
(323, 'SV4484420099979', '', 353),
(324, 'SV4484420102131', '', 354),
(325, 'SV4484420104060', '', 355),
(326, 'SV4484420107618', '', 356),
(327, 'SV4484420109156', '', 357),
(328, 'SV4484420109249', '', 358),
(329, 'SV4484420109602', '', 359),
(330, 'SV4484420110061', '', 360),
(331, 'SV4484420114940', '', 361),
(332, 'SV4484420119228', '', 362),
(333, 'SV4484420119278', '', 363),
(334, 'SV4484420133189', '', 364),
(335, 'SV4484420139186', '', 365),
(336, 'SV4484420145158', '', 366),
(337, 'SV4484420154549', '', 367),
(338, 'SV4484420165971', '', 368),
(339, 'SV4484420186328', '', 369),
(340, 'SV4484420194975', '', 370),
(341, 'SV4484420201065', '', 371),
(342, 'SV4484420209303', '', 372),
(343, 'SV4484420233055', '', 373),
(344, 'SV4484420233148', '', 374),
(345, 'SV4484420235817', '', 375),
(346, 'SV4484420235884', '', 376),
(347, 'SV4484420240157', '', 377),
(348, 'SV4484420240280', '', 378),
(349, 'SV4484420246856', '', 379),
(350, 'SV4484420253429', '', 380),
(351, 'SV4484420262441', '', 381),
(352, 'SV4484420269559', '', 382),
(353, 'SV4484420275289', '', 383),
(354, 'SV4484420279301', '', 384),
(355, 'SV4484420284443', '', 385),
(356, 'SV4484420296704', '', 386),
(357, 'SV4484420314844', '', 387),
(358, 'SV4484420317442', '', 388),
(359, 'SV4484420322502', '', 389),
(360, 'SV4484420328133', '', 390),
(361, 'SV4484420331412', '', 391),
(362, 'SV4484420332772', '', 392),
(363, 'SV4484420333543', '', 393),
(364, 'SV4484420338925', '', 394),
(365, 'SV4484420348326', '', 395),
(366, 'SV4484420352154', '', 396),
(367, 'SV4484420352852', '', 397),
(368, 'SV4484420366567', '', 398),
(369, 'SV4484420367067', '', 399),
(370, 'SV4484420374044', '', 400),
(371, 'SV4484420376598', '', 401),
(372, 'SV4484420378146', '', 402),
(373, 'SV4484420383384', '', 403),
(374, 'SV4484420392468', '', 404),
(375, 'SV4484420394115', '', 405),
(376, 'SV4484420395332', '', 406),
(377, 'SV4484420407366', '', 407),
(378, 'SV4484420409737', '', 408),
(379, 'SV4484420420901', '', 409),
(380, 'SV4484420424180', '', 410),
(381, 'SV4484420425574', '', 411),
(382, 'SV4484420426981', '', 412),
(383, 'SV4484420429900', '', 413),
(384, 'SV4484420430831', '', 414),
(385, 'SV4484420433997', '', 415),
(386, 'SV4484420441166', '', 416),
(387, 'SV4484420443685', '', 417),
(388, 'SV4484420444061', '', 418),
(389, 'SV4484420450677', '', 419),
(390, 'SV4484420459448', '', 420),
(391, 'SV4484420461648', '', 421),
(392, 'SV4484420464004', '', 422),
(393, 'SV4484420472298', '', 423),
(394, 'SV4484420476308', '', 424),
(395, 'SV4484420494648', '', 425),
(396, 'SV4484420496352', '', 426),
(397, 'SV4484420504447', '', 427),
(398, 'SV4484420519571', '', 428),
(399, 'SV4484420520358', '', 429),
(400, 'SV4484420523516', '', 430),
(401, 'SV4484420537778', '', 431),
(402, 'SV4484420538291', '', 432),
(403, 'SV4484420541333', '', 433),
(404, 'SV4484420546012', '', 434),
(405, 'SV4484420546215', '', 435),
(406, 'SV4484420554694', '', 436),
(407, 'SV4484420559294', '', 437),
(408, 'SV4484420574954', '', 438),
(409, 'SV4484420578496', '', 439),
(410, 'SV4484420593184', '', 440),
(411, 'SV4484420593684', '', 441),
(412, 'SV4484420594057', '', 442),
(413, 'SV4484420604595', '', 443),
(414, 'SV4484420604744', '', 444),
(415, 'SV4484420607842', '', 445),
(416, 'SV4484420607877', '', 446),
(417, 'SV4484420609532', '', 447),
(418, 'SV4484420611526', '', 448),
(419, 'SV4484420611626', '', 449),
(420, 'SV4484420613739', '', 450),
(421, 'SV4484420616490', '', 451),
(422, 'SV4484420626984', '', 452),
(423, 'SV4484420636530', '', 453),
(424, 'SV4484420644143', '', 454),
(425, 'SV4484420650781', '', 455),
(426, 'SV4484420651190', '', 456),
(427, 'SV4484420651403', '', 457),
(428, 'SV4484420651457', '', 458),
(429, 'SV4484420653350', '', 459),
(430, 'SV4484420655047', '', 460),
(431, 'SV4484420656121', '', 461),
(432, 'SV4484420657319', '', 462),
(433, 'SV4484420657462', '', 463),
(434, 'SV4484420657589', '', 464),
(435, 'SV4484420658572', '', 465),
(436, 'SV4484420658758', '', 466),
(437, 'SV4484420660188', '', 467),
(438, 'SV4484420660428', '', 468),
(439, 'SV4484420660604', '', 469),
(440, 'SV4484420661206', '', 470),
(441, 'SV4484420661661', '', 471),
(442, 'SV4484420661758', '', 472),
(443, 'SV4484420664783', '', 473),
(444, 'SV4484420665530', '', 474),
(445, 'SV4484420666228', '', 475),
(446, 'SV4484420666777', '', 476),
(447, 'SV4484420673508', '', 477),
(448, 'SV4484420673953', '', 478),
(449, 'SV4484420674161', '', 479),
(450, 'SV4484420678998', '', 480),
(451, 'SV4484420680912', '', 481),
(452, 'SV4484420681456', '', 482),
(453, 'SV4484420682712', '', 483),
(455, 'SV4484420683214', '', 485),
(456, 'SV4484420684244', '', 486),
(457, 'SV4484420684451', '', 487),
(458, 'SV4484420684595', '', 488),
(459, 'SV4484420685265', '', 489),
(460, 'SV4484420685790', '', 490),
(461, 'SV4484420686531', '', 491),
(462, 'SV4484420686832', '', 492),
(463, 'SV4484420688188', '', 493),
(464, 'SV4484420689011', '', 494),
(465, 'SV4484420689568', '', 495),
(466, 'SV4484420693129', '', 496),
(467, 'SV4484420694306', '', 497),
(468, 'SV4484420694491', '', 498),
(469, 'SV4484420694695', '', 499),
(470, 'SV4484420709466', '', 500),
(471, NULL, NULL, 502),
(474, 'SV042303011768', NULL, 503);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `payment`
--

CREATE TABLE `payment` (
  `id` bigint(20) NOT NULL,
  `numberBank` varchar(255) DEFAULT NULL,
  `paymentDate` datetime DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `totalAmount` double NOT NULL,
  `receptionist_id` bigint(20) DEFAULT NULL,
  `schedule_id` bigint(20) DEFAULT NULL,
  `bankName` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `payment`
--

INSERT INTO `payment` (`id`, `numberBank`, `paymentDate`, `payment_method`, `status`, `totalAmount`, `receptionist_id`, `schedule_id`, `bankName`) VALUES
(2, NULL, '2024-08-25 15:27:11', NULL, 'NON_PAYMENT', 325, 1, 21, NULL),
(3, '31231331', '2024-08-25 15:27:57', 'ATM', 'PAYMENT', 325, 1, 22, 'MB_BANK'),
(4, NULL, '2024-08-28 21:00:57', 'CASH', 'PAYMENT', 255, NULL, 23, NULL),
(5, NULL, '2024-08-28 21:23:09', 'CASH', 'PAYMENT', 255, NULL, 24, NULL),
(6, NULL, '2024-08-28 21:48:43', 'CASH', 'PAYMENT', 660, NULL, 25, NULL),
(8, NULL, '2024-08-29 08:53:30', 'CASH', 'PAYMENT', 255, NULL, 27, NULL),
(9, NULL, '2024-08-29 09:00:49', 'CASH', 'PAYMENT', 255, NULL, 28, NULL),
(10, NULL, '2024-10-03 10:06:50', 'CASH', 'PAYMENT', 2550000, NULL, 29, NULL),
(11, NULL, '2024-10-03 10:07:52', 'CASH', 'PAYMENT', 2550000, NULL, 30, NULL),
(12, NULL, '2024-10-27 15:03:01', 'CASH', 'NON_PAYMENT', 2950000, 1, 31, NULL),
(13, NULL, '2025-08-16 00:50:07', 'CASH', 'NON_PAYMENT', 3560000, 1, 32, NULL),
(15, NULL, '2025-08-16 01:05:44', 'CASH', 'PAYMENT', 2050000, NULL, 34, NULL),
(17, NULL, '2025-08-19 20:44:44', 'CASH', 'NON_PAYMENT', 3700000, 1, 36, NULL),
(22, NULL, '2025-08-20 11:37:19', 'CASH', 'NON_PAYMENT', 2000, NULL, 41, NULL),
(23, NULL, '2025-08-21 02:25:18', 'CASH', 'NON_PAYMENT', 1990000, NULL, 42, NULL),
(26, NULL, '2025-08-26 16:19:28', 'CASH', 'NON_PAYMENT', 3560000, NULL, 45, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `receptionist`
--

CREATE TABLE `receptionist` (
  `id` bigint(20) NOT NULL,
  `languagesSpoken` varchar(255) DEFAULT NULL,
  `shift` varchar(255) DEFAULT NULL,
  `employee_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `receptionist`
--

INSERT INTO `receptionist` (`id`, `languagesSpoken`, `shift`, `employee_id`) VALUES
(1, 'Tiếng Việt, Tiếng Anh', 'Sáng', 1),
(2, 'Tiếng Việt', 'Chiều', 2),
(3, 'Tiếng Anh, Tiếng Nhật', 'Tối', 3),
(4, 'Tiếng Việt', 'Sáng', 4),
(5, 'Tiếng Anh', 'Chiều', 5),
(6, 'Tiếng Việt, Tiếng Anh', 'Sáng', 6),
(7, 'Tiếng Việt, Tiếng Hàn', 'Chiều', 7),
(8, 'Tiếng Anh', 'Tối', 8),
(9, 'Tiếng Việt, Tiếng Nhật', 'Sáng', 9),
(10, 'Tiếng Anh, Tiếng Trung', 'Chiều', 10);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `role`
--

CREATE TABLE `role` (
  `id` tinyint(4) NOT NULL,
  `value` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `role`
--

INSERT INTO `role` (`id`, `value`) VALUES
(1, 'ADMIN'),
(3, 'DOCTOR'),
(4, 'PATIENT'),
(2, 'RECEPTIONIST');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user`
--

CREATE TABLE `user` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `birthday` date NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `fullName` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `role_id` tinyint(4) DEFAULT NULL,
  `status` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `user`
--

INSERT INTO `user` (`id`, `address`, `birthday`, `email`, `fullName`, `gender`, `password`, `phone`, `username`, `role_id`, `status`) VALUES
(1, 'Hà Nội', '2005-12-14', 'vuphuongnam@gmail.com', 'Vũ Phương Nam', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4987573748', 'vuphongnam', 1, 0),
(2, 'Hà Nội', '2005-04-04', 'trinhthihuonggiang@gmail.com', 'Trịnh Thị Hương Giang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8938471623', 'trinhthihuonggiang', 1, 0),
(3, 'Hà Nội', '2005-12-29', 'phamvanthien@gmail.com', 'Phạm Văn Thiện', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8394726347', 'phamvanthien', 1, 0),
(4, 'Hà Nội', '2004-02-08', 'nongduyhoang@gmail.com', 'Nông Duy Hoàng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1827495825', 'nongduyhoang', 1, 0),
(5, 'Hà Nội', '2001-03-27', 'daogiabao@gmail.com', 'Đào Gia Bảo', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9284756230', 'daogiabao', 1, 0),
(6, 'Hà Nội', '2004-05-06', 'nguyentrungkien@gmail.com', 'Nguyễn Trung Kiên', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2939348202', 'nguyentrungkien', 1, 0),
(7, 'Hà Nội', '2004-12-16', 'nguyenhuyenthang@gmail.com', 'Nguyễn Huyền Trang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9384758394', 'nguyenhuyentrang', 1, 0),
(8, 'Hà Nội', '2003-09-24', 'nguyenthuylinh@gmail.com', 'Nguyễn Thùy Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3956748392', 'nguyenthuylinh', 1, 0),
(9, 'Hà Nội', '2002-04-09', 'phanthithuphuong@gmail.com', 'Phan Thị Thu Phương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8394726382', 'phanthithuphuong', 1, 0),
(10, 'Hà Nội', '2002-02-10', 'nguyenthihuonglan@gmail.com', 'Nguyễn Thị Hương Lan', 'Nữ', '$2a$10$Ur4gV7ppPt5V1MpW5kmT8eHnquyFqWu45hYAv2kS.y/CgG3hD0Bxa', '3847596023', 'admin', 1, 0),
(11, 'Hà Nội', '1999-01-12', 'tranthithuhien@gmail.com', 'Trần Thị Thu Hiền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5556381535', 'tranthithuhien', 2, 0),
(12, 'Hà Nội', '2003-10-21', 'phamquochuy@gmail.com', 'Phạm Quốc Huy', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6939185538', 'phamquochuy', 2, 0),
(13, 'Hà Nội', '2005-10-18', 'nguyenthanhphuc@gmail.com', 'Nguyễn Thành Phúc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8880943030', 'nguyenthanhphuc', 2, 0),
(14, 'Hà Nội', '2003-11-11', 'hakhanhgiang@gmail.com', 'Hà Khánh Giang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1602861114', 'hakhanhgiang', 2, 0),
(15, 'Hà Nội', '2002-12-19', 'nguyenanhduc@gmail.com', 'Nguyễn Anh Đức', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5745664374', 'nguyenanhduc', 2, 0),
(16, 'Hà Nội', '2003-02-28', 'nguyentronglong@gmail.com', 'Nguyễn Trọng Long', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3548676294', 'nguyentronglong', 2, 0),
(17, 'Hà Nội', '2005-04-06', 'phamquangtuanh@gmail.com', 'Phạm Quang Tuấn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5762638175', 'phamquangtuan', 2, 0),
(18, 'Hà Nội', '2005-07-08', 'nguyenthitragiang@gmail.com', 'Nguyễn Thị Trà Giang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6990852734', 'nguyenthitragiang', 2, 0),
(19, 'Hà Nội', '2002-11-19', 'damthanhphuong@gmail.com', 'Đàm Thanh Phượng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1493557769', 'damthanhphuong', 2, 0),
(20, 'Hà Nội', '2004-03-20', 'ngo.minhtien@gmail.com', 'Ngô Minh Tiến', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2733545520', 'reception', 2, 1),
(21, 'Hà Nội', '2004-08-31', 'nguyenvanphong@gmail.com', 'Nguyễn Văn Phong', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8399134538', 'nguyenvanphong', 3, 0),
(22, 'Hà Nội', '2004-09-21', 'nguyenthitramy@gmail.com', 'Nguyễn Thị Trà My', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1946694575', 'nguyenthitramy', 3, 0),
(23, 'Hà Nội', '2005-01-26', 'nguyenthivanan@gmail.com', 'Nguyễn Thị Vân Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4256321485', 'nguyenthivananh', 3, 0),
(24, 'Hà Nội', '2005-03-22', 'hoducanh@gmail.com', 'Hồ Đức Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9003261552', 'hodecanh', 3, 0),
(25, 'Hà Nội', '2003-06-30', 'nguyenthithuong@gmail.com', 'Nguyễn Thị Thương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9127673690', 'nguyenthithuong', 3, 0),
(26, 'Hà Nội', '2003-03-02', 'levanhuy@gmail.com', 'Lê Văn Huy', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6187602849', 'levanhuy', 3, 0),
(27, 'Hà Nội', '2004-01-25', 'tranthiphuong@gmail.com', 'Trần Thị Phương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4280226118', 'tranthiphuong', 3, 0),
(28, 'Hà Nội', '2005-10-14', 'levanquang@gmail.com', 'Lê Văn Quang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5361553548', 'levanquang', 3, 0),
(29, 'Hà Nội', '2004-11-21', 'lehuyson@gmail.com', 'Lê Huy Sơn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5223593430', 'lehuyson', 3, 0),
(30, 'Hà Nội', '2001-05-06', 'uongngocthanh@gmail.com', 'Uông Ngọc Thành', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4360695811', 'doctor', 3, 0),
(31, 'Hà Nội', '2003-09-08', 'lekhanhduong@gmail.com', 'Lê Khánh Dương', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2748178755', 'lekhanhduong', 4, 0),
(32, 'Hà Nội', '2002-08-12', 'leductoan@gmail.com', 'Lê Đức Toàn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7975316925', 'leductoan', 4, 0),
(33, 'Hà Nội', '2002-01-06', 'buikimson@gmail.com', 'Bùi Kim Sơn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4175045616', 'buikimson', 4, 0),
(34, 'Hà Nội', '2002-05-09', 'nguyentienchung@gmail.com', 'Nguyễn Tiến Chung', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7396631201', 'nguyentienchung', 4, 0),
(35, 'Hà Nội', '2005-02-20', 'nguyenhodat@gmail.com', 'Nguyễn Hồ Đạt', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2973524316', 'nguyenhodat', 4, 0),
(36, 'Hà Nội', '2002-11-13', 'huynhquocluu@gmail.com', 'Huỳnh Quốc Lưu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6141539693', 'huynhquocluu', 4, 0),
(37, 'Hà Nội', '2005-11-07', 'lethimyhuyen@gmail.com', 'Lê Thị Mỹ Huyền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2392927473', 'lethimyhuyen', 4, 0),
(38, 'Hà Nội', '2004-10-03', 'hoangvanquyen@gmail.com', 'Hoàng Văn Quyến', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6017351010', 'hoangvanquyen', 4, 0),
(39, 'Hà Nội', '2004-02-02', 'hakhachhuy@gmail.com', 'Hà Khắc Huy', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3584825409', 'hakhachhuy', 4, 0),
(40, 'Hà Nội', '2004-11-26', 'lethanhthien@gmail.com', 'Lê Thanh Thiện', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4449487342', 'lethanhthien', 4, 0),
(41, 'Hà Nội', '2005-12-06', 'nguyenanhtuan@gmail.com', 'Nguyễn Anh Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1423666338', 'nguyenanhtuan', 4, 0),
(42, 'Hà Nội', '2001-03-01', 'nguyenthikimoanh@gmail.com', 'Nguyễn Thị Kim Oanh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4578553639', 'nguyenthikimoanh', 4, 0),
(43, 'Hà Nội', '2005-06-15', 'dangquanghieu@gmail.com', 'Đặng Quang Hiếu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2345814605', 'dangquanghieu', 4, 0),
(44, 'Hà Nội', '2005-01-09', 'nguyenvantai@gmail.com', 'Nguyễn Văn Tài', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6952156922', 'nguyenvantai', 4, 0),
(45, 'Hà Nội', '2002-10-05', 'nguyenngoclinhchi@gmail.com', 'Nguyễn Ngọc Linh Chi', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5960134698', 'nguyenngoclinhchi', 4, 0),
(46, 'Hà Nội', '2005-05-26', 'nguyenvanthang@gmail.com', 'Nguyễn Văn Thắng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2105344782', 'nguyenvanthang', 4, 0),
(47, 'Hà Nội', '2002-07-09', 'ledinhphuong@gmail.com', 'Lê Đình Phương', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2069160854', 'leduongphuong', 4, 0),
(48, 'Hà Nội', '2004-07-21', 'phanxuanmanh@gmail.com', 'Phan Xuân Mạnh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7765025073', 'phanxuanmanh', 4, 0),
(49, 'Hà Nội', '2004-06-16', 'phanthichi@gmail.com', 'Phan Thị Chi', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9147989867', 'phanthichi', 4, 0),
(50, 'Hà Nội', '2005-09-28', 'nguyenthikimanh@gmail.com', 'Nguyễn Thị Kim Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1543490926', 'nguyenthikimanh', 4, 0),
(51, 'Hà Nội', '2005-06-26', 'phamhoangoanh@gmail.com', 'Phạm Hoàng Oanh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2185087696', 'phamhoangoanh', 4, 0),
(52, 'Hà Nội', '2003-06-25', 'phanvandal@gmail.com', 'Phan Văn Đạt', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3884376442', 'phanvandan', 4, 0),
(53, 'Hà Nội', '2003-01-23', 'nguyenhongson@gmail.com', 'Nguyễn Hồng Sơn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4046422030', 'nguyenhongson', 4, 0),
(54, 'Hà Nội', '2003-02-27', 'nguyenvanmanh@gmail.com', 'Nguyễn Văn Mạnh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7938888025', 'nguyenvanmanh', 4, 0),
(55, 'Hà Nội', '2003-08-31', 'nguyenquockhanh@gmail.com', 'Nguyễn Quốc Khánh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9055652155', 'nguyenquockhanh', 4, 0),
(56, 'Hà Nội', '2003-06-22', 'truongtienshoang@gmail.com', 'Trương Tiến Hoàng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1983401109', 'truongtienhoang', 4, 0),
(57, 'Hà Nội', '2002-06-12', 'phamthithuy@gmail.com', 'Phạm Thị Thúy', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3132760611', 'phamthithuy', 4, 0),
(58, 'Hà Nội', '2002-03-31', 'lefantinh@gmail.com', 'Lê Văn Tính', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8728977989', 'levanthin', 4, 0),
(59, 'Hà Nội', '2001-02-15', 'trantrungta@gmail.com', 'Trần Trung Tá', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4209623650', 'tranchungta', 4, 0),
(60, 'Hà Nội', '2001-12-10', 'nguyenthanhdon@gmail.com', 'Nguyễn Thành Đôn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1287432849', 'nguyenthanhdon', 4, 0),
(61, 'Hà Nội', '2004-02-12', 'phamthiduyen@gmail.com', 'Phạm Thị Duyên', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7518008726', 'phamthiduyen', 4, 0),
(62, 'Hà Nội', '2002-08-28', 'nguyenvanbach@gmail.com', 'Nguyễn Văn Bách', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7286456284', 'nguyenvanbach', 4, 0),
(63, 'Hà Nội', '2003-12-19', 'phamquangnhat@gmail.com', 'Phạm Quang Nhật', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6165682391', 'phamquangnhat', 4, 0),
(64, 'Hà Nội', '2004-07-11', 'tranthanhhuyen@gmail.com', 'Trần Thanh Huyền', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6600106699', 'tranthanhhuyen', 4, 0),
(65, 'Hà Nội', '2005-06-08', 'dinhthiquy@gmail.com', 'Đinh Thị Quý', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7120580854', 'dinhthiquy', 4, 0),
(66, 'Hà Nội', '2005-08-27', 'hodinhtheanh@gmail.com', 'Hồ Đình Thế Anh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9699791329', 'hodingtheanh', 4, 0),
(67, 'Hà Nội', '2002-06-20', 'nguyentrantrieuphong@gmail.com', 'Nguyễn Trần Triệu Phong', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7079235274', 'nguyentrantieuphong', 4, 0),
(68, 'Hà Nội', '2001-03-01', 'thaivanho@gmail.com', 'Thái Văn Hoà', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8549008096', 'thaivanhoa', 4, 0),
(69, 'Hà Nội', '2004-10-15', 'nguyenthilananh@gmail.com', 'Nguyễn Thị Lan Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2454337672', 'nguyenthilananh', 4, 0),
(70, 'Hà Nội', '2005-10-02', 'tranthilananh@gmail.com', 'Trần Thị Lan Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5751779674', 'tranthilananh', 4, 0),
(71, 'Hà Nội', '2003-02-05', 'lehuyenthuong@gmail.com', 'Lê Huyền Thương', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8238561930', 'lehuyenthuong', 4, 0),
(72, 'Hà Nội', '2003-10-15', 'hangocchien@gmail.com', 'Hà Ngọc Chiến', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9984777852', 'hakngocchien', 4, 0),
(73, 'Hà Nội', '2001-07-16', 'ngohungsu@gmail.com', 'Ngô Hùng Sở', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6089455104', 'gohungso', 4, 0),
(74, 'Hà Nội', '2002-06-23', 'tranxuanminh@gmail.com', 'Trần Xuân Minh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5765087678', 'tranxuanminh', 4, 0),
(75, 'Hà Nội', '2002-01-26', 'lethithuylinh@gmail.com', 'Lê Thị Thùy Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7947167419', 'lethithuylinh', 4, 0),
(76, 'Hà Nội', '2004-08-08', 'vudinhthien@gmail.com', 'Vũ Đình Tiến', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9453326213', 'vudinhthien', 4, 0),
(77, 'Hà Nội', '2002-06-04', 'phamthanhdat@gmail.com', 'Phạm Thành Đạt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6341918774', 'phamthanhdat', 4, 0),
(78, 'Hà Nội', '2004-10-08', 'nguyenthanhvinh@gmail.com', 'Nguyễn Thành Vinh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4655457720', 'nguyenthanhvinh', 4, 0),
(79, 'Hà Nội', '2003-08-16', 'phamvanduy@gmail.com', 'Phạm Văn Duy', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3489711757', 'phamvanduy', 4, 0),
(80, 'Hà Nội', '2003-01-11', 'nguyenthilantrinh@gmail.com', 'Nguyễn Thị Lan Trinh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8021694873', 'nguyenthilantrinh', 4, 0),
(81, 'Hà Nội', '2003-05-03', 'phamhuthang@gmail.com', 'Phạm Hữu Thắng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3342487093', 'phamhuuthang', 4, 0),
(82, 'Hà Nội', '2003-07-10', 'votheanh@gmail.com', 'Võ Thế Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3891901696', 'votheanh', 4, 0),
(83, 'Hà Nội', '2002-02-01', 'lethithutrang@gmail.com', 'Lê Thị Thư Trang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6775374796', 'lethithutrang', 4, 0),
(84, 'Hà Nội', '2003-10-06', 'nguyenminhduc@gmail.com', 'Nguyễn Minh Đức', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2062170012', 'nguyenminhduc', 4, 0),
(85, 'Hà Nội', '2005-12-06', 'letuananh@gmail.com', 'Lê Tuấn Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4234536116', 'letuananh', 4, 0),
(86, 'Hà Nội', '2004-04-02', 'phamthithuylinh@gmail.com', 'Phạm Thị Thùy Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2210424577', 'phamthithuylinh', 4, 0),
(87, 'Hà Nội', '2005-01-27', 'tranthiminh@gmail.com', 'Trần Thị Minh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4386518124', 'tranthiminh', 4, 0),
(88, 'Hà Nội', '2003-02-04', 'trandeucthao@gmail.com', 'Trần Đức Thảo', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2889937822', 'tranducthao', 4, 0),
(89, 'Hà Nội', '2002-10-11', 'vochidung@gmail.com', 'Võ Chí Dũng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6302875628', 'vochidung', 4, 0),
(90, 'Hà Nội', '2005-04-18', 'nguyenconglam@gmail.com', 'Nguyễn Công Lâm', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3239448466', 'nguyenconglam', 4, 0),
(91, 'Hà Nội', '2002-09-30', 'phanquocanh@gmail.com', 'Phan Quốc Anh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1890113683', 'phanquocanh', 4, 0),
(92, 'Hà Nội', '2004-03-09', 'lechinghia@gmail.com', 'Lê Chí Nghĩa', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4881406253', 'lechinhgia', 4, 0),
(93, 'Hà Nội', '2002-10-20', 'nguyenthinga@gmail.com', 'Nguyễn Thị Nga', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6090941761', 'nguyenhinnga', 4, 0),
(94, 'Hà Nội', '2004-10-18', 'nguyenkhacvu@gmail.com', 'Nguyễn Khắc Vũ', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4105576900', 'nguyenkhacvu', 4, 0),
(95, 'Hà Nội', '2002-12-23', 'nguyenvantiend@gmail.com', 'Nguyễn Văn Tiến', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6838396261', 'nguyenvantien', 4, 0),
(96, 'Hà Nội', '2005-08-02', 'nguyenbathiet@gmail.com', 'Nguyễn Bá Thiết', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3679343182', 'nguyenbathieth', 4, 0),
(97, 'Hà Nội', '2005-05-25', 'tranthivananh@gmail.com', 'Trần Thị Vân Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2661033297', 'tranthivananh', 4, 0),
(98, 'Hà Nội', '2004-03-20', 'phanxuancuong@gmail.com', 'Phan Xuân Cường', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9643848303', 'phanxuancuong', 4, 0),
(99, 'Hà Nội', '2003-04-06', 'novanhnan@gmail.com', 'Ngô Văn Nhân', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5138022583', 'ngovanhan', 4, 0),
(100, 'Hà Nội', '2003-08-22', 'nguyenvantruong@gmail.com', 'Nguyễn Văn Trường', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5706534237', 'nguyenvantruong', 4, 0),
(101, 'Hà Nội', '2002-02-28', 'nguyenletouyen@gmail.com', 'Nguyễn Lê Tố Uyên', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2581684348', 'nguyenletouyen', 4, 0),
(102, 'Hà Nội', '2004-01-26', 'leductu@gmail.com', 'Lê Đức Anh Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2633459909', 'leducanhtuan', 4, 0),
(103, 'Hà Nội', '2003-01-25', 'trannhatlinh@gmail.com', 'Trần Thị Nhật Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5959776253', 'tranthinhatlinh', 4, 0),
(104, 'Hà Nội', '2005-02-16', 'nguyenvanthanh@gmail.com', 'Nguyễn Văn Thành', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2096311520', 'nguyenvanthanh', 4, 0),
(105, 'Hà Nội', '2004-06-11', 'danglongnhat@gmail.com', 'Đặng Long Nhật', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5521431232', 'danglongnhat', 4, 0),
(106, 'Hà Nội', '2002-01-01', 'leducantuan@gmail.com', 'Lê Đức Anh Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6815439335', 'leducanhtuan', 4, 0),
(107, 'Hà Nội', '2002-05-19', 'daungocnguyen@gmail.com', 'Đậu Ngọc Nguyên', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4235220643', 'daungocnguyen', 4, 0),
(108, 'Hà Nội', '2004-02-24', 'tranminhvu@gmail.com', 'Trần Minh Vũ', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1449991098', 'tranminhvu', 4, 0),
(109, 'Hà Nội', '2001-11-16', 'trangocthanh@gmail.com', 'Trần Ngọc Thành', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4598084859', 'tranngocthanh', 4, 0),
(110, 'Hà Nội', '2004-02-10', 'tranquanglinh@gmail.com', 'Trần Quang Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2826201818', 'tranquanglinh', 4, 0),
(111, 'Hà Nội', '2005-05-11', 'caodaiohoang@gmail.com', 'Cao Đại Hoàng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2909048622', 'caodaihoang', 4, 0),
(112, 'Hà Nội', '2005-01-16', 'dangvanviet@gmail.com', 'Đặng Văn Việt', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7100506348', 'dangvanviet', 4, 0),
(113, 'Hà Nội', '2001-10-26', 'dangquochuy@gmail.com', 'Đặng Quốc Huy', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3613509708', 'dangquochuy', 4, 0),
(114, 'Hà Nội', '2002-10-05', 'nguyendoanvinh@gmail.com', 'Nguyễn Đoàn Vinh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3632377634', 'nguyendoanvinh', 4, 0),
(115, 'Hà Nội', '2004-11-17', 'nguyenvancong@gmail.com', 'Nguyễn Văn Công', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5592217466', 'nguyenvancuong', 4, 0),
(116, 'Hà Nội', '2003-09-17', 'phamdinghank@gmail.com', 'Phạm Đình Khánh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8237754598', 'phamdinhkhanh', 4, 0),
(117, 'Hà Nội', '2004-05-06', 'buicongsang@gmail.com', 'Bùi Công Sáng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4714111677', 'buicongsang', 4, 0),
(118, 'Hà Nội', '2004-12-14', 'maithesinh@gmail.com', 'Mai Thế Linh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8591266887', 'maitheslinh', 4, 0),
(119, 'Hà Nội', '2004-01-01', 'nguyenthinhquynh@gmail.com', 'Nguyễn Thị Như Quỳnh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9757498171', 'nguyenthinhyquynh', 4, 0),
(120, 'Hà Nội', '2005-07-21', 'tranhanhuyen@gmail.com', 'Trần Hạnh Uyên', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9585053562', 'tranhanhuyen', 4, 0),
(121, 'Hà Nội', '2005-08-29', 'phungminhdai@gmail.com', 'Phùng Minh Đại', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3239593000', 'phungminhdai', 4, 0),
(122, 'Hà Nội', '2001-08-26', 'hoangvanduc@gmail.com', 'Hoàng Văn Đức', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3587656382', 'hoangvanduc', 4, 0),
(123, 'Hà Nội', '2004-03-21', 'nguyennganh@gmail.com', 'Nguyễn Đăng Anh Tú', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6218522332', 'nguyennganhtu', 4, 0),
(124, 'Hà Nội', '2001-01-07', 'nguyenthithuhuyen@gmail.com', 'Nguyễn Thị Thu Huyền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4437980298', 'nguyenthithuhuyen', 4, 0),
(125, 'Hà Nội', '2005-10-27', 'hoquocviet@gmail.com', 'Hồ Quốc Việt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5650359061', 'hokquocviet', 4, 0),
(126, 'Hà Nội', '2004-08-06', 'phandinhcuong@gmail.com', 'Phan Đình Cường', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8238631238', 'phandinhcuong', 4, 0),
(127, 'Hà Nội', '2002-10-04', 'hoangbaongoc@gmail.com', 'Hoàng Bảo Ngọc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2164830319', 'hoangbaongoc', 4, 0),
(128, 'Hà Nội', '2002-10-07', 'maitheson@gmail.com', 'Mai Thế Sơn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8586086476', 'maitheson', 4, 0),
(129, 'Hà Nội', '2002-08-12', 'nguyensykien@gmail.com', 'Nguyễn Sỹ Kiên', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6696589251', 'nguyensykiens', 4, 0),
(130, 'Hà Nội', '2002-05-12', 'tranduyanh@gmail.com', 'Trần Duy Anh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8390760293', 'tranduyanh', 4, 0),
(131, 'Hà Nội', '2002-07-27', 'dangthiyenhi@gmail.com', 'Đặng Thị Yến Nhi', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6995817692', 'dangthiyennhi', 4, 0),
(132, 'Hà Nội', '2002-01-13', 'vuthikhanhlinh@gmail.com', 'Vũ Thị Khánh Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1593127535', 'vuthikhanhlinh', 4, 0),
(133, 'Hà Nội', '2002-05-01', 'nguyenthanhnam@gmail.com', 'Nguyễn Thành Nam', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3211033616', 'nguyenthanhnam', 4, 0),
(134, 'Hà Nội', '2004-05-04', 'vomanhquan@gmail.com', 'Võ Mạnh Quân', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4407702190', 'vomanhquan', 4, 0),
(135, 'Hà Nội', '2003-10-24', 'nguyenthihaphuong@gmail.com', 'Nguyễn Thị Hà Phương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4652343155', 'nguyenthihaphuong', 4, 0),
(136, 'Hà Nội', '2002-08-03', 'gothanh@gmail.com', 'Ngô Thế Anh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4557110427', 'ngotheanh', 4, 0),
(137, 'Hà Nội', '2003-05-05', 'haquocviet@gmail.com', 'Hà Quốc Việt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2635057019', 'haquocviet', 4, 0),
(138, 'Hà Nội', '2003-12-30', 'vongocminhquan@gmail.com', 'Võ Ngọc Minh Quân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4882688055', 'vongocminhquan', 4, 0),
(139, 'Hà Nội', '2003-09-07', 'tranxuandung@gmail.com', 'Trần Xuân Dũng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7159208140', 'tranxuandung', 4, 0),
(140, 'Hà Nội', '2003-12-04', 'hoanganhtu@gmail.com', 'Hoàng Anh Tú', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9264017985', 'hoanganhtu', 4, 0),
(141, 'Hà Nội', '2003-03-24', 'nguyenvantai@gmail.com', 'Nguyễn Văn Tài', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7606727605', 'nguyenvantai', 4, 0),
(142, 'Hà Nội', '2003-05-26', 'nguyentrunghieu@gmail.com', 'Nguyễn Trung Hiếu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8374019896', 'nguyentrunghieu', 4, 0),
(143, 'Hà Nội', '2003-08-27', 'tranvanducanh@gmail.com', 'Trần Văn Đức Anh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9728492794', 'tranvanducanh', 4, 0),
(144, 'Hà Nội', '2003-02-15', 'trinhdangang@gmail.com', 'Trịnh Đăng Sáng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6960239924', 'trinhdang sang', 4, 0),
(145, 'Hà Nội', '2003-06-07', 'nguyentrungtuan@gmail.com', 'Nguyễn Trung Tuấn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3622387544', 'nguyentrungtuan', 4, 0),
(146, 'Hà Nội', '2003-07-15', 'lenguyenhongson@gmail.com', 'Lê Nguyễn Hồng Sơn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9461544682', 'lenguyenhongson', 4, 0),
(147, 'Hà Nội', '2003-02-14', 'nguyentrungquyet@gmail.com', 'Nguyễn Trung Quyết', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1912771770', 'nguyentrungquyet', 4, 0),
(148, 'Hà Nội', '2005-01-25', 'hotahongphuong@gmail.com', 'Hồ Tạ Hồng Phương', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4882745117', 'hotahongphuong', 4, 0),
(149, 'Hà Nội', '2005-02-09', 'tranhonganh@gmail.com', 'Trần Hồng Anh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3869922377', 'tranhonganh', 4, 0),
(150, 'Hà Nội', '2005-03-27', 'nguyenthitaolinh@gmail.com', 'Nguyễn Thị Tài Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4530842509', 'nguyenthitailinh', 4, 0),
(151, 'Hà Nội', '2004-12-16', 'tadanhantuan@gmail.com', 'Tạ Danh Anh Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3720264464', 'tadanhantuant', 4, 0),
(152, 'Hà Nội', '2004-09-09', 'nguyenthivananh@gmail.com', 'Nguyễn Thị Vân Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6578708128', 'nguyenthivanhanh', 4, 0),
(153, 'Hà Nội', '2002-07-15', 'nguyenvandiem@gmail.com', 'Nguyễn Văn Điềm', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3144637711', 'nguyenvandiem', 4, 0),
(154, 'Hà Nội', '2004-07-30', 'caobatuong@gmail.com', 'Cao Bá Tương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3071244795', 'caobatuong', 4, 0),
(155, 'Hà Nội', '2005-04-10', 'phantienhung@gmail.com', 'Phan Tiến Hưng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6056101506', 'phantienhung', 4, 0),
(156, 'Hà Nội', '2002-09-21', 'phamminhnhat@gmail.com', 'Phạm Minh Nhật', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7401626920', 'phamminhnhat', 4, 0),
(157, 'Hà Nội', '2003-03-03', 'nguyenvankhanh@gmail.com', 'Nguyễn Văn Khánh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6322882015', 'nguyenvankhanh', 4, 0),
(158, 'Hà Nội', '2004-09-20', 'nguyenhuuthang@gmail.com', 'Nguyễn Hữu Thắng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7008064416', 'nguyenhuuthang', 4, 0),
(159, 'Hà Nội', '2003-08-19', 'lebabac@gmail.com', 'Lê Bá Bắc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8125090304', 'lebabac', 4, 0),
(160, 'Hà Nội', '2005-01-18', 'nguyen.dinhanh@gmail.com', 'Nguyễn Đình Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6260380910', 'nguyen dinh anh', 4, 0),
(161, 'Hà Nội', '2003-05-15', 'lecongduc@gmail.com', 'Lê Công Đức', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8345617405', 'lecongdung', 4, 0),
(162, 'Hà Nội', '2003-04-04', 'dangnguyennhunguyet@gmail.com', 'Đặng Nguyễn Như Nguyệt', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3467956191', 'dangnguyennhunguyet', 4, 0),
(163, 'Hà Nội', '2003-09-04', 'leviethoang@gmail.com', 'Lê Việt Hoàng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9350836795', 'leviethoang', 4, 0),
(164, 'Hà Nội', '2004-07-30', 'buingocquy@gmail.com', 'Bùi Ngọc Quý', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2987043252', 'buingocquy', 4, 0),
(165, 'Hà Nội', '2002-03-09', 'truongvantu@gmail.com', 'Trương Văn Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3301090576', 'truongvantuan', 4, 0),
(166, 'Hà Nội', '2002-03-25', 'luuduckhanh@gmail.com', 'Lưu Đức Khánh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1350876608', 'luuduckhanh', 4, 0),
(167, 'Hà Nội', '2004-06-05', 'vuongquockhanh@gmail.com', 'Vương Quốc Khánh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9378079602', 'vuongquockhanh', 4, 0),
(168, 'Hà Nội', '2005-08-01', 'nguyen.dieuthuy@gmail.com', 'Nguyễn Diệu Thùy', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6606703625', 'nguyen dieu thuy', 4, 0),
(169, 'Hà Nội', '2002-12-01', 'nguyen.thihavi@gmail.com', 'Nguyễn Thị Hà Vi', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5421649269', 'nguyenthihavi', 4, 0),
(170, 'Hà Nội', '2003-01-30', 'dinhhongduc@gmail.com', 'Đinh Hồng Đức', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9620144540', 'dinhhongduc', 4, 0),
(171, 'Hà Nội', '2005-07-18', 'trandoanhoang@gmail.com', 'Trần Doãn Hoàng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3753850111', 'trandoanhoang', 4, 0),
(172, 'Hà Nội', '2005-11-22', 'phamminhphuc@gmail.com', 'Phạm Minh Phúc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3650591950', 'phamminhphuc', 4, 0),
(173, 'Hà Nội', '2005-03-22', 'trinhhoangtrong@gmail.com', 'Trịnh Hoàng Trọng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3531399325', 'trinhhoangtrong', 4, 0),
(174, 'Hà Nội', '2002-02-06', 'lethanhphong@gmail.com', 'Lê Thanh Phong', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1352477616', 'lethanhphong', 4, 0),
(175, 'Hà Nội', '2002-03-04', 'nguyenkieuphong@gmail.com', 'Nguyễn Kiều Phong', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3247552752', 'nguyenkieuphong', 4, 0),
(176, 'Hà Nội', '2005-06-28', 'nguyenvanduc@gmail.com', 'Nguyễn Văn Đức', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2335824686', 'nguyenvanduc', 4, 0),
(177, 'Hà Nội', '2005-01-19', 'nguyenvancor@gmail.com', 'Nguyễn Văn Cơ', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6563715855', 'nguyenvancu', 4, 0),
(178, 'Hà Nội', '2003-08-02', 'nguyen.dinhphuongnam@gmail.com', 'Nguyễn Đình Phương Nam', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7062203281', 'nguyen dinh phuong nam', 4, 0),
(179, 'Hà Nội', '2002-10-08', 'dangquocviet@gmail.com', 'Đặng Quốc Việt', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4317606881', 'dangquocviet', 4, 0),
(180, 'Hà Nội', '2005-09-16', 'nguyenducnguyen@gmail.com', 'Nguyễn Đức Nguyên', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7114063776', 'nguyenducnguyen', 4, 0),
(181, 'Hà Nội', '2003-02-02', 'nguyen.trunghieu@gmail.com', 'Nguyễn Trung Hiếu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1295790149', 'nguyentrunghieu', 4, 0),
(182, 'Hà Nội', '2000-02-05', 'nguyen.dinhcanh@gmail.com', 'Nguyễn Đình Cảnh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8550038386', 'nguyen dinh canh', 4, 0),
(183, 'Hà Nội', '2005-10-11', 'levanluong@gmail.com', 'Lê Văn Lương', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8216370672', 'levanluong', 4, 0),
(184, 'Hà Nội', '2005-07-25', 'dinhvanthanh@gmail.com', 'Đinh Văn Thành', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1825339795', 'dinhvanthanh', 4, 0),
(185, 'Hà Nội', '2005-10-12', 'dangdonanhquan@gmail.com', 'Đặng Đôn Anh Quân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8250773049', 'dangdonanhquan', 4, 0),
(186, 'Hà Nội', '2005-08-11', 'le.vanduong@gmail.com', 'Lê Văn Dương', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8200153183', 'levan duong', 4, 0),
(187, 'Hà Nội', '2004-02-09', 'nguyenphilong@gmail.com', 'Nguyễn Phi Long', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8168678485', 'nguyenphilong', 4, 0),
(188, 'Hà Nội', '2004-01-01', 'nguyenvantiendung@gmail.com', 'Nguyễn Văn Tiến Dũng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6231330707', 'nguyenvantiendung', 4, 0),
(189, 'Hà Nội', '2002-08-08', 'nguiquoc.trung@gmail.com', 'Ngụy Quốc Trung', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8969741670', 'nguyenquoc trung', 4, 0),
(190, 'Hà Nội', '2005-07-21', 'hoangxuantruong@gmail.com', 'Hoàng Xuân Trường', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1752898211', 'hoangxuantruong', 4, 0),
(191, 'Hà Nội', '2003-12-18', 'nguyenquangchuan@gmail.com', 'Nguyễn Quang Chuẩn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6059712455', 'nguyenquangchuan', 4, 0),
(192, 'Hà Nội', '2002-03-01', 'nguyenquangbao@gmail.com', 'Nguyễn Quang Bảo', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7275804853', 'nguyenquangbao', 4, 0),
(193, 'Hà Nội', '2001-07-22', 'nguyentienduyet@gmail.com', 'Nguyễn Tiến Duyệt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6258520658', 'nguyentienduyet', 4, 0),
(194, 'Hà Nội', '2003-11-18', 'hoangthihongngoc@gmail.com', 'Hoàng Thị Hồng Ngọc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1346966407', 'hoangthihongngoc', 4, 0),
(195, 'Hà Nội', '2005-10-05', 'leanhvu@gmail.com', 'Lê Anh Vũ', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2252366801', 'leanhvu', 4, 0),
(196, 'Hà Nội', '2005-07-11', 'nguyenlongnhat@gmail.com', 'Nguyễn Long Nhật', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3185189365', 'nguyenlongnhat', 4, 0),
(197, 'Hà Nội', '2004-09-24', 'nguyenle.quocdung@gmail.com', 'Nguyễn Lê Quốc Dũng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2307227656', 'nguyenlequocdung', 4, 0),
(198, 'Hà Nội', '2001-10-08', 'lethihuyen.trang@gmail.com', 'Lê Thị Huyền Trang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6936771971', 'lethihuyentrang', 4, 0),
(199, 'Hà Nội', '2002-02-09', 'nguyenquoc.tuan@gmail.com', 'Nguyễn Quốc Tuấn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2143793151', 'nguyenquoctuan', 4, 0),
(200, 'Hà Nội', '2005-07-15', 'luong@gmail.com', 'Lê Hiền Lương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9695562872', 'lehiendung', 4, 0),
(201, 'Hà Nội', '2005-01-06', 'vinh@gmail.com', 'Đặng Quang Vinh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3060733749', 'dangquangvinh', 4, 0),
(202, 'Hà Nội', '2005-02-20', 'linh@gmail.com', 'Phạm Thị Diệu Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1571776208', 'phamthidieulinh', 4, 0),
(203, 'Hà Nội', '2005-09-23', 'nang@gmail.com', 'Hoàng Trọng Năng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8359756259', 'hoangtrongnang', 4, 0),
(204, 'Hà Nội', '2003-04-02', 'hung@gmail.com', 'Nguyễn Huy Hùng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8053384152', 'nguyenhuyhung', 4, 0),
(205, 'Hà Nội', '2004-10-06', 'truong@gmail.com', 'Nguyễn Văn Trường', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2583622403', 'nguyenvantruong', 4, 0),
(206, 'Hà Nội', '2002-05-11', 'huyen@gmail.com', 'Nguyễn Khánh Huyền', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6006915424', 'nguyenkhanhhuyen', 4, 0),
(207, 'Hà Nội', '2003-11-26', 'vu@gmail.com', 'Hoàng Văn Vũ', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6889697524', 'hoangvanduc', 4, 0),
(208, 'Hà Nội', '2003-06-18', 'pho@gmail.com', 'Trác Hoàng Phố', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3966900287', 'trachhoangpho', 4, 0),
(209, 'Hà Nội', '2003-11-17', 'bao@gmail.com', 'Phạm Đặng Thái Bảo', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7260024236', 'phamdangthaibao', 4, 0),
(210, 'Hà Nội', '2003-11-19', 'ha@gmail.com', 'Hoàng Văn Hà', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9935857701', 'hoangvanha', 4, 0),
(211, 'Hà Nội', '2002-03-26', 'thang@gmail.com', 'Cao Đình Thăng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4465076203', 'caodinhthang', 4, 0),
(212, 'Hà Nội', '2003-03-15', 'son@gmail.com', 'Nguyễn Quốc Sơn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4552091562', 'nguyenquocson', 4, 0),
(213, 'Hà Nội', '2004-01-01', 'cuong@gmail.com', 'Trần Huy Cường', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2621519253', 'tranhuycuong', 4, 0),
(214, 'Hà Nội', '2005-01-07', 'phong@gmail.com', 'Nguyễn Phi Phong', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3788722206', 'nguyenphuphong', 4, 0),
(215, 'Hà Nội', '2000-01-17', 'thai@gmail.com', 'Hoàng Nhật Thái', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4086563694', 'hoangnhatthai', 4, 0),
(216, 'Hà Nội', '2001-09-20', 'khuyen@gmail.com', 'Hà Thị Khuyên', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6021660483', 'hathikhuen', 4, 0),
(217, 'Hà Nội', '2002-07-27', 'hong@gmail.com', 'Nguyễn Thị Hoa Hồng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8439293217', 'nguyenthihahong', 4, 0),
(218, 'Hà Nội', '2002-05-01', 'tuan@gmail.com', 'Trần Quốc Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3347396104', 'tranquoctuan', 4, 0),
(219, 'Hà Nội', '2002-08-21', 'mai@gmail.com', 'Phạm Thị Sương Mai', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3519689028', 'phamthisuongmai', 4, 0),
(220, 'Hà Nội', '2004-02-02', 'trung@gmail.com', 'Phạm Mạnh Trung', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3731685071', 'phammanhtrung', 4, 0),
(221, 'Hà Nội', '2004-07-09', 'giap@gmail.com', 'Trần Đức Giáp', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3951368473', 'tranducgiap', 4, 0),
(222, 'Hà Nội', '2005-09-07', 'khanh@gmail.com', 'Hồ Phúc Khánh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8074949523', 'hopuchanh', 4, 0),
(223, 'Hà Nội', '2003-04-06', 'phuc@gmail.com', 'Bùi Trần Bảo Phúc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8457928594', 'buitranbaophuc', 4, 0),
(224, 'Hà Nội', '2003-08-25', 'sang@gmail.com', 'Phan Lê Sang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7021978858', 'phanlesang', 4, 0),
(225, 'Hà Nội', '2003-07-15', 'mo@gmail.com', 'Lê Thị Mơ', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8635345221', 'lethimo', 4, 0),
(226, 'Hà Nội', '2005-07-28', 'anh@gmail.com', 'Lương Thị Vân Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9460485689', 'luongthivanan', 4, 0),
(227, 'Hà Nội', '2004-03-21', 'bang@gmail.com', 'Biện Văn Bằng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3603971688', 'bienvanbang', 4, 0),
(228, 'Hà Nội', '2004-10-20', 'hieu@gmail.com', 'Nguyễn Hoàng Hiếu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3563276972', 'nguyenhoanghieu', 4, 0),
(229, 'Hà Nội', '2003-05-21', 'huy@gmail.com', 'Trần Nguyễn Đan Huy', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9566040709', 'trannguyendan huy', 4, 0),
(230, 'Hà Nội', '2004-01-10', 'hien@gmail.com', 'Nguyễn Thị Thanh Hiền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5873907185', 'nguyenthithanhhien', 4, 0),
(231, 'Hà Nội', '2003-04-10', 'nga@gmail.com', 'Nguyễn Lương Quỳnh Nga', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1731013846', 'nguyenluongquynhnga', 4, 0),
(232, 'Hà Nội', '2003-02-28', 'tham@gmail.com', 'Nguyễn Thị Thắm', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2395912507', 'nguyenthitham', 4, 0),
(233, 'Hà Nội', '2001-02-22', 'nam@gmail.com', 'Nguyễn Phương Nam', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3474077286', 'nguyenphuongnam', 4, 0),
(234, 'Hà Nội', '2002-08-24', 'chan@gmail.com', 'Võ Bảo Chân', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4752382829', 'vobaochan', 4, 0),
(235, 'Hà Nội', '2001-11-02', 'minh@gmail.com', 'Kiều Đình Minh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7926724820', 'kieudinhminh', 4, 0),
(236, 'Hà Nội', '2005-11-22', 'khai@gmail.com', 'Phạm Gia Khải', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7607285377', 'phamgiakhai', 4, 0),
(237, 'Hà Nội', '2005-02-02', 'thuan@gmail.com', 'Nguyễn Đức Thuận', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3451042884', 'nguyenducthuan', 4, 0),
(238, 'Hà Nội', '2003-12-14', 'nhat@gmail.com', 'Nguyễn Trọng Nhật', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2619781360', 'nguyentrongnhat', 4, 0),
(239, 'Hà Nội', '2005-09-27', 'anh@gmail.com', 'Nguyễn Thị Lan Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1778413037', 'nguyenthilananh', 4, 0),
(240, 'Hà Nội', '2005-01-08', 'thang@gmail.com', 'Nguyễn Văn Hoàng Thắng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5262000451', 'nguyenvanhoangthang', 4, 0),
(241, 'Hà Nội', '2005-08-22', 'kien@gmail.com', 'Võ Nguyễn Hoàng Kiên', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3862407537', 'vonhuyenhoangkien', 4, 0),
(242, 'Hà Nội', '2003-04-17', 'long@gmail.com', 'Phạm Nhật Long', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4516783378', 'phamnhatlong', 4, 0),
(243, 'Hà Nội', '2003-10-26', 'linh@gmail.com', 'Nguyễn Tiến Linh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2350378445', 'nguyentiendinh', 4, 0),
(244, 'Hà Nội', '2003-03-03', 'thanh@gmail.com', 'Lê Đăng Thành', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9810853737', 'ledangthanh', 4, 0),
(245, 'Hà Nội', '2003-10-24', 'dat@gmail.com', 'Lê Hữu Đạt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7752559562', 'lehuhadat', 4, 0),
(246, 'Hà Nội', '2003-01-23', 'linh@gmail.com', 'Lê Nhật Linh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8923385594', 'lenhatlinh', 4, 0),
(247, 'Hà Nội', '2003-05-04', 'my@gmail.com', 'Nguyễn Thế Mỹ', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7684729004', 'nguyenthem', 4, 0),
(248, 'Hà Nội', '2005-07-16', 'quoc@gmail.com', 'Lê Đình Quốc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8678008083', 'le dinh quoc', 4, 0),
(249, 'Hà Nội', '2004-02-20', 'hoa@gmail.com', 'Nguyễn Khánh Hòa', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1947459230', 'nguyen khanhhoa', 4, 0),
(250, 'Hà Nội', '2005-06-10', 'dung@gmail.com', 'Lê Thế Dũng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3782254642', 'lethidung', 4, 0),
(251, 'Hà Nội', '2004-08-03', 'danh@gmail.com', 'Lê Nguyễn Công Danh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2425698526', 'lenguyencuong', 4, 0),
(252, 'Hà Nội', '2003-04-01', 'loc@gmail.com', 'Dương Phúc Lộc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2038678319', 'duongphucloc', 4, 0),
(253, 'Hà Nội', '2004-05-10', 'tu@gmail.com', 'Trần Anh Tú', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1850006220', 'trananhtu', 4, 0),
(254, 'Hà Nội', '2001-06-07', 'nguyen@gmail.com', 'Phan Đình Nguyên', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6381315164', 'phandinhnguyen', 4, 0),
(255, 'Hà Nội', '2005-10-05', 'hau@gmail.com', 'Nguyễn Văn Hậu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7652776394', 'nguyenvanhau', 4, 0),
(256, 'Hà Nội', '2002-01-10', 'giang@gmail.com', 'Lê Thị Trà Giang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6976277970', 'lethitragiang', 4, 0),
(257, 'Hà Nội', '2001-12-22', 'dung@gmail.com', 'Võ Quốc Dũng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5102912602', 'voquocdung', 4, 0),
(258, 'Hà Nội', '2005-02-16', 'vu@gmail.com', 'Nguyễn Phạm Tuấn Vũ', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8118294076', 'nguyenphamtuantv', 4, 0),
(259, 'Hà Nội', '2001-02-20', 'huy@gmail.com', 'Nguyễn Chấn Huy', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5556805542', 'nguyenchanhuy', 4, 0),
(260, 'Hà Nội', '2002-01-15', 'hieu@gmail.com', 'Nguyễn Văn Hiếu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3645126868', 'nguyenvanhieu', 4, 0),
(261, 'Hà Nội', '2001-11-03', 'chien@gmail.com', 'Nguyễn Văn Chiến', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6260097959', 'nguyenvanchi', 4, 0),
(262, 'Hà Nội', '2005-11-17', 'tien@gmail.com', 'Hồ Trần Tiến', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4164621335', 'hotrantien', 4, 0),
(263, 'Hà Nội', '2004-06-20', 'khanh@gmail.com', 'Nguyễn Ngọc Khánh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9052372186', 'nguyenngockhanh', 4, 0),
(264, 'Hà Nội', '2001-11-15', 'giang@gmail.com', 'Nguyễn Trà Giang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9711841749', 'nguyentragiang', 4, 0),
(265, 'Hà Nội', '2003-07-30', 'vy@gmail.com', 'Hoàng Thị Yến Vy', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1445850767', 'hoangthiyenvy', 4, 0),
(266, 'Hà Nội', '2002-11-06', 'thang@gmail.com', 'Nguyễn Ngọc Thắng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3347653891', 'nguyennocthang', 4, 0),
(267, 'Hà Nội', '2003-08-14', 'tien@gmail.com', 'Hoàng Đức Tiến', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9765196034', 'hoangductien', 4, 0),
(268, 'Hà Nội', '2001-02-20', 'trang@gmail.com', 'Nguyễn Thị Trang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8647302431', 'nguyenthitrang', 4, 0),
(269, 'Hà Nội', '2001-07-04', 'thang@gmail.com', 'Trần Mạnh Thắng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2275774004', 'tranmanhthang', 4, 0),
(270, 'Hà Nội', '2001-06-30', 'huyen@gmail.com', 'Lê Thị Thanh Huyền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6339833908', 'lethithanhhuyen', 4, 0),
(271, 'Hà Nội', '2003-11-16', 'hoa@gmail.com', 'Trịnh Xuân Hòa', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2959493619', 'trinhxuanhoa', 4, 0),
(272, 'Hà Nội', '2005-07-04', 'an@gmail.com', 'Lưu Thị Tố An', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5960368897', 'luuthitodan', 4, 0),
(273, 'Hà Nội', '2004-01-16', 'hieu@gmail.com', 'Lê Trung Hiếu', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8562765927', 'letrunghieu', 4, 0),
(274, 'Hà Nội', '2005-03-12', 'hoang@gmail.com', 'Trương Huy Hoàng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4974313606', 'truonghuyhoang', 4, 0),
(275, 'Hà Nội', '2005-03-11', 'nghia@gmail.com', 'Phạm Hữu Nghĩa', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3214976982', 'phamhuunghia', 4, 0),
(276, 'Hà Nội', '2004-10-07', 'thang@gmail.com', 'Võ Quyết Thắng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2221783766', 'voquyetthang', 4, 0),
(277, 'Hà Nội', '2004-11-17', 'dang@gmail.com', 'Nguyễn Hà Hải Đăng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4596703726', 'nguyenthaihuidang', 4, 0),
(278, 'Hà Nội', '2003-01-09', 'nghia@gmail.com', 'Phan Văn Nghĩa', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8383795402', 'phanvannghia', 4, 0);
INSERT INTO `user` (`id`, `address`, `birthday`, `email`, `fullName`, `gender`, `password`, `phone`, `username`, `role_id`, `status`) VALUES
(279, 'Hà Nội', '2003-05-20', 'my@gmail.com', 'Lương Thái Diệu My', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9714382534', 'luongthaidieumy', 4, 0),
(280, 'Hà Nội', '2004-10-27', 'phuc@gmail.com', 'Hoàng Lâm Phúc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3089381694', 'hoanglamphuc', 4, 0),
(281, 'Hà Nội', '2003-01-01', 'linh@gmail.com', 'Nguyễn Hoàng Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9456532720', 'nguyenthoanglinh', 4, 0),
(282, 'Hà Nội', '2005-04-14', 'nam@gmail.com', 'Nguyễn Trung Nam', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4370218025', 'nguyentruongnam', 4, 0),
(283, 'Hà Nội', '2003-02-12', 'giang@gmail.com', 'Hoàng Trà Giang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8426402975', 'hoangtragian', 4, 0),
(284, 'Hà Nội', '2004-12-03', 'quynh@gmail.com', 'Phạm Như Quỳnh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8398973351', 'phamnhuquynh', 4, 0),
(285, 'Hà Nội', '2003-08-01', 'hoa@gmail.com', 'Bùi Thị Phương Hoa', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7123395202', 'buithiphuonghoa', 4, 0),
(286, 'Hà Nội', '2004-06-05', 'thao@gmail.com', 'Nguyễn Thị Phương Thảo', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4146267498', 'nguyenthiphuongthao', 4, 0),
(287, 'Hà Nội', '2004-11-23', 'anh@gmail.com', 'Trần Tuấn Anh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3421447166', 'tranluantan', 4, 0),
(288, 'Hà Nội', '2004-02-09', 'phuong@gmail.com', 'Nguyễn Châu Quy Phượng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9192965267', 'nguyenchauquyphuong', 4, 0),
(289, 'Hà Nội', '2005-01-27', 'quang@gmail.com', 'Nguyễn Phú Quang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8656184450', 'nguyenphuquang', 4, 0),
(290, 'Hà Nội', '2004-01-25', 'ha@gmail.com', 'Hoàng Phan Hà', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5782924593', 'hoangphanha', 4, 0),
(291, 'Hà Nội', '2004-07-27', 'quang@gmail.com', 'Trần Quang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9329933275', 'tranquang', 4, 0),
(292, 'Hà Nội', '2005-02-10', 'huy@gmail.com', 'Đinh Quang Huy', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3515207851', 'dinhquanghuy', 4, 0),
(293, 'Hà Nội', '2003-04-12', 'hieu@gmail.com', 'Trương Duy Hiếu', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7353353999', 'truongduyhieu', 4, 0),
(294, 'Hà Nội', '2004-07-06', 'tu@gmail.com', 'Trần Quốc Tú', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2389003273', 'tranquoctu', 4, 0),
(295, 'Hà Nội', '2005-05-13', 'xuan@gmail.com', 'Phan Quế Cầm Xuân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9014852296', 'phanquecamxuan', 4, 0),
(296, 'Hà Nội', '2005-01-20', 'kieu@gmail.com', 'Đặng Thị Như Kiều', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8946943056', 'dangthinhukieu', 4, 0),
(297, 'Hà Nội', '2004-03-16', 'quy@gmail.com', 'Lê Thị Hồng Quý', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1997521594', 'lethihongquy', 4, 0),
(298, 'Hà Nội', '2005-10-06', 'tan@gmail.com', 'Đoàn Trọng Tấn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9633163232', 'doantrongtan', 4, 0),
(299, 'Hà Nội', '2004-01-02', 'van@gmail.com', 'Đào Thị Thúy Vân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1908021788', 'daothithuyvan', 4, 0),
(300, 'Hà Nội', '2005-05-06', 'phong@gmail.com', 'Nguyễn Thanh Phong', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5382245012', 'nguyenthanhphong', 4, 0),
(301, 'Hà Nội', '2002-08-13', 'cuong@gmail.com', 'Nguyễn Đại Cường', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9241354189', 'nguyendaicuong', 4, 0),
(302, 'Hà Nội', '2002-09-27', 'hien@gmail.com', 'Đoàn Ngọc Hiền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2328589057', 'doanngochien', 4, 0),
(303, 'Hà Nội', '2003-12-21', 'anh@gmail.com', 'Trần Hùng Anh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7582088769', 'tranhunganh', 4, 0),
(304, 'Hà Nội', '2003-10-02', 'giang@gmail.com', 'Lê Thị Linh Giang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6557414600', 'lethilinhgiang', 4, 0),
(305, 'Hà Nội', '2002-06-26', 'long@gmail.com', 'Nguyễn Duy Long', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7494322567', 'nguyenduylong', 4, 0),
(306, 'Hà Nội', '2004-09-29', 'tai@gmail.com', 'Đặng Đức Tài', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4795230261', 'dangductai', 4, 0),
(307, 'Hà Nội', '2004-07-30', 'thanh@gmail.com', 'Trần Thị Thành', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9939839540', 'tranthithanh', 4, 0),
(308, 'Hà Nội', '2005-06-01', 'ly@gmail.com', 'Nguyễn Thị Cẩm Ly', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5001226466', 'nguyenthicamly', 4, 0),
(309, 'Hà Nội', '2005-06-30', 'linh@gmail.com', 'Đoàn Thanh Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8085555280', 'doanthanhlinh', 4, 0),
(310, 'Hà Nội', '2005-11-04', 'duc@gmail.com', 'Nguyễn Trung Đức', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9052436413', 'nguyentruongduc', 4, 0),
(311, 'Hà Nội', '2004-12-21', 'ngoc@gmail.com', 'Trần Nguyễn Yến Ngọc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4181768576', 'trannguyenyengoc', 4, 0),
(312, 'Hà Nội', '2002-08-24', 'dung@gmail.com', 'Hoàng Công Dũng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7283252382', 'hoangcongdung', 4, 0),
(313, 'Hà Nội', '2003-05-19', 'dung@gmail.com', 'Mai Tiến Dũng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4522112264', 'maitiendung', 4, 0),
(314, 'Hà Nội', '2003-08-13', 'dien@gmail.com', 'Trần Khánh Diễn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2606542700', 'trankhanhdien', 4, 0),
(315, 'Hà Nội', '2004-11-12', 'huong@gmail.com', 'Bùi Thị Sông Hương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1909854175', 'buithisonghuong', 4, 0),
(316, 'Hà Nội', '2005-06-20', 'anh@gmail.com', 'Nguyễn Quang Anh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1367803467', 'nguyencuonganh', 4, 0),
(317, 'Hà Nội', '2005-03-10', 'quoc@gmail.com', 'Nguyễn Anh Quốc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6657923769', 'nguyenanhquoc', 4, 0),
(318, 'Hà Nội', '2002-02-01', 'van@gmail.com', 'Hoàng Thị Hải Vân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7981080233', 'hoangthihai', 4, 0),
(319, 'Hà Nội', '2003-11-07', 'khanh@gmail.com', 'Lê Vinh Khánh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1575964113', 'levinhkhanh', 4, 0),
(320, 'Hà Nội', '2004-06-09', 'dat@gmail.com', 'Trần Tuấn Đạt', 'Nam', '$2a$10$VNDn5fM4sgIXi5q8iKq9Hue5.L5EwtOYlkJwIE/WCTkySgx3DELZa', '6236059468', 'trantuandat', 4, 0),
(321, 'Hà Nội', '2004-02-06', 'dung@gmail.com', 'Trương Đình Dũng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3875843070', 'truongdinhdung', 4, 0),
(322, 'Hà Nội', '2005-04-21', 'thanh@gmail.com', 'Trần Phương Thanh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5888606373', 'tranphuongthanh', 4, 0),
(323, 'Hà Nội', '2004-08-08', 'anh@gmail.com', 'Lê Thị Ngọc Ánh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7510384534', 'lethingocanh', 4, 0),
(324, 'Hà Nội', '2002-01-25', 'phung@gmail.com', 'Phan Văn Phùng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4284080018', 'phanvanphung', 4, 0),
(325, 'Hà Nội', '2005-01-12', 'hien@gmail.com', 'Lê Thị Bích Hiển', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1475228616', 'lethibichhien', 4, 0),
(326, 'Hà Nội', '2005-01-20', 'nhan@gmail.com', 'Lê Anh Nhân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7943294920', 'leanhnhan', 4, 0),
(327, 'Hà Nội', '2004-12-16', 'an@gmail.com', 'Hoàng Lê An', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1365491374', 'hoanglean', 4, 0),
(328, 'Hà Nội', '2004-05-27', 'khanh@gmail.com', 'Trần Nguyễn Quốc Khánh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7534938474', 'tranguyenquockhanh', 4, 0),
(329, 'Hà Nội', '2002-06-20', 'quan@gmail.com', 'Hoàng Minh Quân', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8973585273', 'hoangminhquan', 4, 0),
(330, 'Hà Nội', '2002-11-13', 'phi@gmail.com', 'Nguyễn Đình Phi', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2937193604', 'nguyendinhphi', 4, 0),
(331, 'Hà Nội', '2004-10-25', 'tuan@gmail.com', 'Trần Nguyễn Tuấn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5567955282', 'trannguyentuan', 4, 0),
(332, 'Hà Nội', '2004-12-13', 'quan@gmail.com', 'Lương Hoàng Quân', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1477360492', 'luonghoangquan', 4, 0),
(333, 'Hà Nội', '2005-06-19', 'phuong@gmail.com', 'Trần Đình Phương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1825179226', 'trandinhphuong', 4, 0),
(334, 'Hà Nội', '2004-12-07', 'ngoc@gmail.com', 'Cao Trần Bảo Ngọc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6465627481', 'caotrambao_ngoc', 4, 0),
(335, 'Hà Nội', '2002-09-30', 'trang@gmail.com', 'Đinh Ngọc Lê Trang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4289429864', 'dinhngocletrang', 4, 0),
(336, 'Hà Nội', '2003-07-06', 'ly@gmail.com', 'Đinh Thị Cẩm Ly', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3142381171', 'dinhthicamly', 4, 0),
(337, 'Hà Nội', '2005-03-17', 'quynh@gmail.com', 'Đinh Thanh Đan Quỳnh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8462306023', 'dinhthanhdanquynh', 4, 0),
(338, 'Hà Nội', '2004-06-02', 'long@gmail.com', 'Đinh Trần Hoàng Long', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2236261057', 'dinhtranhoanglong', 4, 0),
(339, 'Hà Nội', '2005-09-15', 'nguyen@gmail.com', 'Dương Cao Nguyên', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7407396872', 'duongcaonguyen', 4, 0),
(340, 'Hà Nội', '2005-01-24', 'bac@gmail.com', 'Đoàn Xuân Bắc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2527272859', 'doanxuanbac', 4, 0),
(341, 'Hà Nội', '2003-02-12', 'dat@gmail.com', 'Đoàn Tiến Đạt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8356114777', 'doantiendat', 4, 0),
(342, 'Hà Nội', '2005-04-16', 'hoan@gmail.com', 'Phan Văn Hoàn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9539567932', 'phanvanhoan', 4, 0),
(343, 'Hà Nội', '2004-01-13', 'hai@gmail.com', 'Lê Minh Hải', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3006189148', 'leminhhai', 4, 0),
(344, 'Hà Nội', '2003-05-05', 'hoang@gmail.com', 'Lê Nguyễn Huy Hoàng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5182791067', 'lenguyenhuyhoang', 4, 0),
(345, 'Hà Nội', '2004-06-15', 'lai@gmail.com', 'Nguyễn Thị Lài', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1436271323', 'nguyenthilai', 4, 0),
(346, 'Hà Nội', '2005-03-18', 'tuan@gmail.com', 'Trần Anh Tuấn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5383239737', 'trananhquan', 4, 0),
(347, 'Hà Nội', '2004-01-14', 'thao@gmail.com', 'Nguyễn Phương Thảo', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8636751778', 'nguyenthuongthao', 4, 0),
(348, 'Hà Nội', '2003-01-13', 'khanh@gmail.com', 'Trần Lê Khanh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6603772434', 'trankhanh', 4, 0),
(349, 'Hà Nội', '2004-01-07', 'nam@gmail.com', 'Trần Ngọc Quốc Nam', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8446217795', 'tranngocquocnam', 4, 0),
(350, 'Hà Nội', '2005-04-21', 'dung@gmail.com', 'Trần Thị Thuỳ Dung', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5572002783', 'tranthithuydung', 4, 0),
(351, 'Hà Nội', '2005-06-20', 'ngoc@gmail.com', 'Tạ Quang Ngọc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8272972453', 'taquangngoc', 4, 0),
(352, 'Hà Nội', '2004-11-18', 'trang@gmail.com', 'Lê Phạm Thùy Trang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9703117353', 'lephamthuytrang', 4, 0),
(353, 'Hà Nội', '2005-08-10', 'hang@gmail.com', 'Lê Thị Mai Hằng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6420254541', 'lethimaibang', 4, 0),
(354, 'Hà Nội', '2005-09-15', 'khang@gmail.com', 'Phạm Trần Duy Khang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7910960777', 'phamtranduykhang', 4, 0),
(355, 'Hà Nội', '2003-04-09', 'an@gmail.com', 'Bùi Khánh An', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7778537649', 'buikhanh_an', 4, 0),
(356, 'Hà Nội', '2004-01-17', 'dung@gmail.com', 'Nguyễn Tấn Dủng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9229571302', 'nguyentandung', 4, 0),
(357, 'Hà Nội', '2002-07-16', 'hoang@gmail.com', 'Chu Ngọc Hoàng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6118772092', 'chungochoang', 4, 0),
(358, 'Hà Nội', '2004-01-10', 'sang@gmail.com', 'Vũ Minh Sang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2641976882', 'vuminhsang', 4, 0),
(359, 'Hà Nội', '2005-10-10', 'huong@gmail.com', 'Từ Thị Thanh Hương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1660314078', 'tuthithanhhuong', 4, 0),
(360, 'Hà Nội', '2003-08-07', 'nam@gmail.com', 'Mai Phương Nam', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9041685516', 'maiphuongnam', 4, 0),
(361, 'Hà Nội', '2004-04-30', 'ngan@gmail.com', 'Bùi Thị Kim Ngân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8980289824', 'buithikimngan', 4, 0),
(362, 'Hà Nội', '2004-01-23', 'nhu@gmail.com', 'Biền Mai Như', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4118367897', 'bienmainhu', 4, 0),
(363, 'Hà Nội', '2002-04-13', 'lan@gmail.com', 'Đàm Thị Lan', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4301720449', 'damthilan', 4, 0),
(364, 'Hà Nội', '2005-11-13', 'sy@gmail.com', 'Võ Tiến Sỹ', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4500781991', 'votiensy', 4, 0),
(365, 'Hà Nội', '2004-10-15', 'luc@gmail.com', 'Võ Thế Lực', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1652635190', 'votheluc', 4, 0),
(366, 'Hà Nội', '2003-11-02', 'tho@gmail.com', 'Trần Thị Anh Thơ', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4932960190', 'tranthianhtho', 4, 0),
(367, 'Hà Nội', '2003-11-18', 'tuong@gmail.com', 'Từ Thị Diệu Tương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1694158852', 'tuthidieutuong', 4, 0),
(368, 'Hà Nội', '2002-11-27', 'tuan@gmail.com', 'Đàm Phúc Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6646470488', 'damphuctuan', 4, 0),
(369, 'Hà Nội', '2003-01-07', 'nam@gmail.com', 'Nguyễn Văn Nam', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9619507746', 'nguyenvannam', 4, 0),
(370, 'Hà Nội', '2005-06-22', 'quyen@gmail.com', 'Phạm Quốc Quyền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4805707713', 'phamquocquyen', 4, 0),
(371, 'Hà Nội', '2004-09-10', 'tuan@gmail.com', 'Võ Văn Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1844055526', 'vovan_tuan', 4, 0),
(372, 'Hà Nội', '2004-06-28', 'thu@gmail.com', 'Nguyễn Ngọc Anh Thư', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2095735156', 'nguyennhathuy', 4, 0),
(373, 'Hà Nội', '2003-06-11', 'hieu@gmail.com', 'Hoàng Trung Hiếu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6641470757', 'hoangtrunghieu', 4, 0),
(374, 'Hà Nội', '2002-11-12', 'hieu@gmail.com', 'Phan Thanh Hiếu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1778386652', 'phanthanhhieu', 4, 0),
(375, 'Hà Nội', '2003-11-17', 'hai@gmail.com', 'Trần Thị Thuý Hải', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3279527629', 'tranthithuyhai', 4, 0),
(376, 'Hà Nội', '2004-10-12', 'duc@gmail.com', 'Nguyễn Hoàng Nhật Đức', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7957316400', 'nguyenthoangnhatduc', 4, 0),
(377, 'Hà Nội', '2002-08-21', 'hanh@gmail.com', 'Lê Văn Hạnh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7719229235', 'levanhanh', 4, 0),
(378, 'Hà Nội', '2003-12-21', 'phuc@gmail.com', 'Nguyễn Hồng Phúc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7194387255', 'nguyenhongphuc', 4, 0),
(379, 'Hà Nội', '2004-08-10', 'thuy@gmail.com', 'Hoàng Lệ Thủy', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9993568867', 'hoangle_thuy', 4, 0),
(380, 'Hà Nội', '2002-02-20', 'tram@gmail.com', 'Nguyễn Ngọc Anh Trâm', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3970618027', 'nguyennhothtram', 4, 0),
(381, 'Hà Nội', '2002-01-02', 'linh@gmail.com', 'Nguyễn Thị Thùy Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8109305024', 'nguyenthithuylinh', 4, 0),
(382, 'Hà Nội', '2004-06-03', 'kiet@gmail.com', 'Đoàn Tuấn Kiệt', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8964560778', 'doantuankiet', 4, 0),
(383, 'Hà Nội', '2003-11-22', 'cuong@gmail.com', 'Lê Văn Cường', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4439424699', 'le_van_cuong', 4, 0),
(384, 'Hà Nội', '2004-09-20', 'quan@gmail.com', 'Nguyễn Anh Quân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2293224640', 'nguyenantuan', 4, 0),
(385, 'Hà Nội', '2005-02-04', 'my@gmail.com', 'Nguyễn Ngô Trà My', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6393761905', 'nguyengotrama', 4, 0),
(386, 'Hà Nội', '2003-11-25', 'hung@gmail.com', 'Hà Viết Hưng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2819708121', 'havh_hung', 4, 0),
(387, 'Hà Nội', '2003-04-11', 'luc@gmail.com', 'Hoàng Tiến Lực', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5889636641', 'hoangtienluc', 4, 0),
(388, 'Hà Nội', '2003-07-12', 'truong@gmail.com', 'Dương Thanh Trường', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6546484322', 'duongthanhtruong', 4, 0),
(389, 'Hà Nội', '2003-05-30', 'nhan@gmail.com', 'Nguyễn Quang Nhân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4142029305', 'nguyennquangnhan', 4, 0),
(390, 'Hà Nội', '2005-06-05', 'lam@gmail.com', 'Nguyễn Thị Thanh Lam', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3631152149', 'nguyenthi_thanhlam', 4, 0),
(391, 'Hà Nội', '2005-02-07', 'tuan@gmail.com', 'Phan Minh Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1327745612', 'phanminhtuan', 4, 0),
(392, 'Hà Nội', '2002-09-30', 'tuan@gmail.com', 'Lê Hữu Tuấn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1954116060', 'lehuutuan', 4, 0),
(393, 'Hà Nội', '2003-08-27', 'duc@gmail.com', 'Hồ Lưu Đức', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6488494099', 'holuduc', 4, 0),
(394, 'Hà Nội', '2003-10-05', 'binh@gmail.com', 'Lê Thị Thanh Bình', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7473151924', 'lethithanhbinh', 4, 0),
(395, 'Hà Nội', '2004-07-14', 'quan@gmail.com', 'Phan Tiến Quân', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1245880556', 'phantienquan', 4, 0),
(396, 'Hà Nội', '2005-02-17', 'huong@gmail.com', 'Đặng Thị Mai Hương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7648563335', 'dangthimaihuong', 4, 0),
(397, 'Hà Nội', '2005-10-09', 'vu@gmail.com', 'Nguyễn Tuấn Vũ', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9748774717', 'nguyentuanvu', 4, 0),
(398, 'Hà Nội', '2002-09-12', 'mai@gmail.com', 'Phan Thị Thảo Mai', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3968835847', 'phanthithaomai', 4, 0),
(399, 'Hà Nội', '2002-03-12', 'kiet@gmail.com', 'Nguyễn Quang Kiệt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7896143250', 'nguyenquangkiet', 4, 0),
(400, 'Hà Nội', '2004-10-05', 'truong@gmail.com', 'Nguyễn Quang Trường', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4481387458', 'nguyentrantruong', 4, 0),
(401, 'Hà Nội', '2004-03-19', 'thi@gmail.com', 'Nguyễn Trần Mai Thi', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9045682339', 'nguyentranmaithi', 4, 0),
(402, 'Hà Nội', '2002-01-04', 'hang@gmail.com', 'Phạm Thị Minh Hằng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3618637764', 'phamthiminhhang', 4, 0),
(403, 'Hà Nội', '2004-10-30', 'tuan@gmail.com', 'Lê Anh Tuấn', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2181255718', 'leanhtuan', 4, 0),
(404, 'Hà Nội', '2005-02-24', 'linh@gmail.com', 'Cao Bảo Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2402856345', 'caobaolinh', 4, 0),
(405, 'Hà Nội', '2003-02-19', 'duc@gmail.com', 'Nguyễn Anh Đức', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4984063615', 'nguyenanhduc', 4, 0),
(406, 'Hà Nội', '2005-01-01', 'linh@gmail.com', 'Nguyễn Thị Thùy Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8845588646', 'nguyenthithuylinh', 4, 0),
(407, 'Hà Nội', '2004-11-12', 'loan@gmail.com', 'Nguyễn Thị Bích Loan', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7221981472', 'nguyenthibichloan', 4, 0),
(408, 'Hà Nội', '2004-10-25', 'cuong@gmail.com', 'Võ Nhật Cường', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7107684490', 'vonhatcuong', 4, 0),
(409, 'Hà Nội', '2004-06-15', 'phuc@gmail.com', 'Võ Văn Phúc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3657765201', 'vovanphuc', 4, 0),
(410, 'Hà Nội', '2003-12-02', 'yen@gmail.com', 'Lê Thị Hải Yến', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5020915383', 'lethihaiyen', 4, 0),
(411, 'Hà Nội', '2005-04-25', 'minh@gmail.com', 'Lê Ngọc Minh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3996459590', 'lengocminh', 4, 0),
(412, 'Hà Nội', '2004-11-16', 'toan@gmail.com', 'Nguyễn Minh Toàn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4989014390', 'nguyentminhtoan', 4, 0),
(413, 'Hà Nội', '2004-07-01', 'hoa@gmail.com', 'Dương Khánh Hòa', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1335548203', 'duongkhanhhoa', 4, 0),
(414, 'Hà Nội', '2005-02-09', 'nga@gmail.com', 'Hà Thị Thúy Nga', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1985432903', 'hathithuynga', 4, 0),
(415, 'Hà Nội', '2003-11-03', 'huyen@gmail.com', 'Đặng Thị Thanh Huyền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3145486623', 'dangthithanhhuyen', 4, 0),
(416, 'Hà Nội', '2005-01-27', 'hoang@gmail.com', 'Lê Hoàng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8168339988', 'lehoang', 4, 0),
(417, 'Hà Nội', '2002-02-25', 'ngoc@gmail.com', 'Nguyễn Lại Tú Ngọc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4766870343', 'nguyenlaingoc', 4, 0),
(418, 'Hà Nội', '2002-03-05', 'nghia@gmail.com', 'Trần Trung Nghĩa', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1470064661', 'trantrungnghia', 4, 0),
(419, 'Hà Nội', '2003-11-17', 'thang@gmail.com', 'Ngô Văn Thắng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4901417036', 'ngovanthang', 4, 0),
(420, 'Hà Nội', '2003-12-11', 'nguyet@gmail.com', 'Trần Thị Minh Nguyệt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7605490428', 'tranthiminhnguyet', 4, 0),
(421, 'Hà Nội', '2002-03-12', 'phuong@gmail.com', 'Lê Thị Phương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1345476525', 'lethiphuong', 4, 0),
(422, 'Hà Nội', '2002-12-02', 'mui@gmail.com', 'Võ Thị Mùi', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9490540756', 'vothimui', 4, 0),
(423, 'Hà Nội', '2005-10-10', 'nhi@gmail.com', 'Nguyễn Thị Phương Nhi', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1737291225', 'nguyenthiphuongnhi', 4, 0),
(424, 'Hà Nội', '2005-06-21', 'dat@gmail.com', 'Nguyễn Tấn Đạt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8161504628', 'nguyentandat', 4, 0),
(425, 'Hà Nội', '2003-09-21', 'nhu@gmail.com', 'Lê Thị Quỳnh Như', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3524024260', 'lethiquynhnhu', 4, 0),
(426, 'Hà Nội', '2005-02-14', 'thu@gmail.com', 'Cao Trần Minh Thư', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6886355488', 'caotranminhthu', 4, 0),
(427, 'Hà Nội', '2004-01-29', 'thuan@gmail.com', 'Nguyễn Công Thuận', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9492576098', 'nguyencongthuan', 4, 0),
(428, 'Hà Nội', '2004-08-17', 'tung@gmail.com', 'Hoàng Văn Tùng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2952199285', 'hoangvantung', 4, 0),
(429, 'Hà Nội', '2005-05-15', 'trang@gmail.com', 'Hoàng Thị Thùy Trang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4689779563', 'hoangthithuTrang', 4, 0),
(430, 'Hà Nội', '2005-05-22', 'nho@gmail.com', 'Trần Văn Nhớ', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9440894399', 'tranvannho', 4, 0),
(431, 'Hà Nội', '2002-06-07', 'hoa@gmail.com', 'Phan Thị Mỹ Hoa', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3231450037', 'phanthimyhoa', 4, 0),
(432, 'Hà Nội', '2005-05-03', 'huyen@gmail.com', 'Nguyễn Thị Huyền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5490033710', 'nguyenthihuyen', 4, 0),
(433, 'Hà Nội', '2003-07-13', 'tai@gmail.com', 'Võ Văn Tài', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5838615612', 'vovantai', 4, 0),
(434, 'Hà Nội', '2003-10-29', 'toan@gmail.com', 'Phạm Văn Toản', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9633459963', 'phamvantoan', 4, 0),
(435, 'Hà Nội', '2002-08-14', 'ngoc@gmail.com', 'Lê Bích Ngọc', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8930119767', 'lebichngoc', 4, 0),
(436, 'Hà Nội', '2005-02-14', 'trang@gmail.com', 'Lê Thị Trang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3918738735', 'lethitrang', 4, 0),
(437, 'Hà Nội', '2005-07-13', 'huong@gmail.com', 'Hoàng Thị Diệu Hương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8237615266', 'hoangthidieuhuong', 4, 0),
(438, 'Hà Nội', '2005-01-18', 'nguyen@gmail.com', 'Trần Lê Khôi Nguyên', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6947713665', 'tranlekhoinguyen', 4, 0),
(439, 'Hà Nội', '2002-11-14', 'dat@gmail.com', 'Nguyễn Đức Đạt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7839784009', 'nguyenducdat', 4, 0),
(440, 'Hà Nội', '2002-10-05', 'cam@gmail.com', 'Lê Văn Cảm', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6044623095', 'le_van_cam', 4, 0),
(441, 'Hà Nội', '2004-04-16', 'loan@gmail.com', 'Đỗ Thị Ngọc Loan', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7726317418', 'dothingocloan', 4, 0),
(442, 'Hà Nội', '2005-06-04', 'hoanh@gmail.com', 'Nguyễn Thị Hoành', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9260896419', 'nguyenthioanh', 4, 0),
(443, 'Hà Nội', '2002-08-11', 'giang@gmail.com', 'Lê Thị Hương Giang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7750446421', 'lethihuonggiang', 4, 0),
(444, 'Hà Nội', '2003-11-20', 'hoc@gmail.com', 'Lê Văn Học', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4084206565', 'levanhoc', 4, 0),
(445, 'Hà Nội', '2005-04-20', 'tham@gmail.com', 'Võ Thị Thắm', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8004787346', 'vothitham', 4, 0),
(446, 'Hà Nội', '2005-09-06', 'trang@gmail.com', 'Trần Thị Mỹ Trang', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7160020473', 'tranthimythang', 4, 0),
(447, 'Hà Nội', '2005-06-05', 'lien@gmail.com', 'Dương Thị Liên', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2787848127', 'duongthilien', 4, 0),
(448, 'Hà Nội', '2003-05-07', 'thanh@gmail.com', 'Bùi Ngọc Thành', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5012183047', 'buingocthanh', 4, 0),
(449, 'Hà Nội', '2005-03-25', 'nga@gmail.com', 'Võ Thị Nga', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1265246354', 'vothinga', 4, 0),
(450, 'Hà Nội', '2005-01-25', 'ngan@gmail.com', 'Dương Thị Yến Ngân', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4672097051', 'duongthiyenngan', 4, 0),
(451, 'Hà Nội', '2005-11-06', 'huy@gmail.com', 'Nguyễn Quang Huy', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1336955012', 'nguyentquanghuy', 4, 0),
(452, 'Hà Nội', '2002-02-24', 'cuong@gmail.com', 'Dương Công Cường', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4437593411', 'duongcongcuong', 4, 0),
(453, 'Hà Nội', '2005-05-29', 'hung@gmail.com', 'Trần Công Hùng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4262873368', 'tranconghung', 4, 0),
(454, 'Hà Nội', '2005-05-10', 'lieu@gmail.com', 'Võ Thị Liễu', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2822514956', 'vothithlieu', 4, 0),
(455, 'Hà Nội', '2004-10-07', 'hien@gmail.com', 'Võ Thị Thu Hiền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7577124104', 'vothithuhien', 4, 0),
(456, 'Hà Nội', '2003-02-17', 'hao@gmail.com', 'Bùi Thị Minh Hảo', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1378024653', 'buithiminhhao', 4, 0),
(457, 'Hà Nội', '2003-08-10', 'nga@gmail.com', 'Đỗ Thị Thanh Nga', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3029070714', 'dothithanhnga', 4, 0),
(458, 'Hà Nội', '2003-12-20', 'nhung@gmail.com', 'Lê Thị Thùy Nhung', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2218303661', 'lethithuynhung', 4, 0),
(459, 'Hà Nội', '2002-06-30', 'trung@gmail.com', 'Phạm Quang Trung', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6443859113', 'phamquangtrung', 4, 0),
(460, 'Hà Nội', '2004-11-11', 'tung@gmail.com', 'Hoàng Đại Duẫn Tùng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5541110682', 'hoangdaiduantung', 4, 0),
(461, 'Hà Nội', '2003-06-04', 'phu@gmail.com', 'Lê Văn Phú', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7935700078', 'levanphu', 4, 0),
(462, 'Hà Nội', '2004-12-06', 'nhung@gmail.com', 'Hoàng Thị Hồng Nhung', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1567260811', 'hoangthihongnhung', 4, 0),
(463, 'Hà Nội', '2003-12-18', 'minh@gmail.com', 'Đỗ Văn Minh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7116305496', 'dovanminh', 4, 0),
(464, 'Hà Nội', '2002-02-26', 'phong@gmail.com', 'Nguyễn Thanh Phong', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4412386529', 'nguyenthanhphong', 4, 0),
(465, 'Hà Nội', '2004-02-28', 'huyen@gmail.com', 'Lê Thị Thanh Huyền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2846338348', 'lethithanhhuyen', 4, 0),
(466, 'Hà Nội', '2002-07-20', 'nam@gmail.com', 'Lê Xuân Hoài Nam', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3627018153', 'lexuanhoainam', 4, 0),
(467, 'Hà Nội', '2003-09-28', 'anh@gmail.com', 'Phạm Thị Ngọc Ánh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4883119114', 'phamthingocanh', 4, 0),
(468, 'Hà Nội', '2005-05-26', 'minh@gmail.com', 'Lê Hoàng Minh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2096785729', 'lehoangminh', 4, 0),
(469, 'Hà Nội', '2002-08-19', 'nhung@gmail.com', 'Lê Thị Hồng Nhung', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6615012200', 'lethihongnhung', 4, 0),
(470, 'Hà Nội', '2005-03-03', 'trang@gmail.com', 'Trần Huyền Trang', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2037238294', 'tranhuyenthang', 4, 0),
(471, 'Hà Nội', '2004-11-25', 'nhan@gmail.com', 'Nguyễn Thị Nhàn', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1803647399', 'nguyenthinhan', 4, 0),
(472, 'Hà Nội', '2005-03-01', 'viet@gmail.com', 'Bùi Văn Việt', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9460036263', 'buivanviet', 4, 0),
(473, 'Hà Nội', '2003-11-01', 'nhat@gmail.com', 'Đặng Công Nhật', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4631625146', 'dangcongnhat', 4, 0),
(474, 'Hà Nội', '2004-07-05', 'hien@gmail.com', 'Nguyễn Thị Hiền', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9977607251', 'nguyenthihien', 4, 0),
(475, 'Hà Nội', '2005-06-11', 'nhat@gmail.com', 'Ngô Thế Nhật', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6572839840', 'ngothenhat', 4, 0),
(476, 'Hà Nội', '2003-11-27', 'thao@gmail.com', 'Dương Thị Phương Thảo', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8351346568', 'duongthiphuongthao', 4, 0),
(477, 'Hà Nội', '2002-03-09', 'minh@gmail.com', 'Nguyễn Thiên Minh', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3233626730', 'nguyenthienminh', 4, 0),
(478, 'Hà Nội', '2003-12-10', 'tinh@gmail.com', 'Dương Thị Tỉnh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5806404594', 'duongthitinh', 4, 0),
(479, 'Hà Nội', '2002-02-19', 'duc@gmail.com', 'Bùi Văn Đức', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6955782224', 'buivanduc', 4, 0),
(480, 'Hà Nội', '2003-11-15', 'tien@gmail.com', 'Trương Văn Tiến', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4557046916', 'truongvantiend', 4, 0),
(481, 'Hà Nội', '2004-11-12', 'nghia@gmail.com', 'Hoàng Minh Nghĩa', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '5473121779', 'hoangminhnghia', 4, 0),
(482, 'Hà Nội', '2004-03-27', 'nhat@gmail.com', 'Bùi Văn Nhật', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4368740728', 'buivannhat', 4, 0),
(483, 'Hà Nội', '2002-02-25', 'na@gmail.com', 'Trần Thị Lê Na', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2220483891', 'tranthilenna', 4, 0),
(485, 'Hà Nội', '2002-01-02', 'thang@gmail.com', 'Phan Hữu Thắng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1748376889', 'phamhuthang', 4, 0),
(486, 'Hà Nội', '2002-06-07', 'duong@gmail.com', 'Nguyễn Hữu Dương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8887203109', 'nguyenthuduong', 4, 0),
(487, 'Hà Nội', '2005-06-13', 'thuy@gmail.com', 'Đỗ Thị Thu Thủy', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '3722085636', 'dothithuthuy', 4, 0),
(488, 'Hà Nội', '2004-11-08', 'nha@gmail.com', 'Nguyễn Đăng Nhã', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1932940256', 'nguyen_dang_nha', 4, 0),
(489, 'Hà Nội', '2004-01-11', 'linh@gmail.com', 'Trần Thị Khánh Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6036317687', 'tranthikhanhlinh', 4, 0),
(490, 'Hà Nội', '2003-12-21', 'khuong@gmail.com', 'Phạm Văn Khương', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6978295944', 'phamvankhuong', 4, 0),
(491, 'Hà Nội', '2004-03-28', 'quy@gmail.com', 'Nguyễn Xuân Quý', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4436555752', 'nguyentxuanquy', 4, 0),
(492, 'Hà Nội', '2003-10-01', 'vy@gmail.com', 'Lê Hoàng Thúy Vy', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8622863966', 'lehoangthuyvy', 4, 0),
(493, 'Hà Nội', '2005-01-07', 'thuong@gmail.com', 'Lê Thị Hoài Thương', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '1306970050', 'lethihuoithuong', 4, 0),
(494, 'Hà Nội', '2002-06-23', 'hiep@gmail.com', 'Trần Văn Hiệp', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '6947253456', 'tranvanhiep', 4, 0),
(495, 'Hà Nội', '2003-06-22', 'hieu@gmail.com', 'Hoàng Ngọc Hiệu', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '2182644781', 'hoangngochieu', 4, 0),
(496, 'Hà Nội', '2005-08-24', 'hoang@gmail.com', 'Dương Văn Hoàng', 'Nam', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '7205685318', 'duongvanhoang', 4, 0),
(497, 'Hà Nội', '2003-08-23', 'hung@gmail.com', 'Đinh Duy Việt Hùng', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '9118200839', 'dinhduyvietnam', 4, 0),
(498, 'Hà Nội', '2005-02-13', 'truc@gmail.com', 'Nguyễn Thị Thanh Trúc', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4950796738', 'nguyenthithanhtruc', 4, 0),
(499, 'Hà Nội', '2005-06-28', 'dat@gmail.com', 'Nguyễn Đức Đạt', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '4458460867', 'nguyenducdat', 4, 0),
(500, 'Hà Nội', '2004-05-23', 'dangthikhanhlinh@gmail.com', 'Đặng Thị Khánh Linh', 'Nữ', '$2a$10$UXU2Vp1VYA2I/tjNgcBb1ubY4yeL8vC9RTZoVBFI9BKUI8Sw/YD7O', '8655787733', 'dangthikhanhlinh', 4, 0),
(502, 'Đà Nẵng', '2003-08-19', 'caomyna2003@gmail.com', NULL, NULL, '$2a$10$gyZiIXieICXkUSqMtEwAR.51TtCgCHCN0r9snC/apN6IF/0OqBfs2', '0899088161', 'admin123', 1, 0),
(503, 'Đà Nẵng', '2003-08-19', 'caomyna03@gmail.com', 'Cao My Na', 'Nữ', '$2a$10$oUUAL7oWKUAF6nWKlvgQ0OhMOGkrGl2Q68ppEupm6sM5Ot5IgQ4b2', '0899088161', 'caona', 4, 0),
(504, 'Đà Nẵng', '2003-04-18', 'nguyenhongvan@gmail.com', 'Nguyễn Hồng Vân', 'Nữ', '$2a$10$y0r0f7H6hLLK1WRvr4bo2OAoBtxVPbeW5LrODbF9Dn688tT18OeqO', '0987248823', 'nguyenvan', 3, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vaccine`
--

CREATE TABLE `vaccine` (
  `id` bigint(20) NOT NULL,
  `country` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `disease` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `price` double NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `vaccine`
--

INSERT INTO `vaccine` (`id`, `country`, `description`, `disease`, `image`, `name`, `price`, `quantity`) VALUES
(1, 'Ấn Độ', 'Bệnh dại là bệnh truyền nhiễm cấp tính do virus Rabies gây ra. Theo thống kê từ Tổ chức Y tế Thế giới (WHO), mỗi...', 'Dại', 'https://vnvc.vn/wp-content/uploads/2021/02/vac-xin-abhayrab.jpg', 'Abhayrab 0,5ml (TB)', 3250000, 0),
(2, 'Ấn Độ', 'Bệnh dại là bệnh truyền nhiễm cấp tính do virus Rabies gây ra. Theo thống kê từ Tổ chức Y tế Thế giới (WHO), mỗi...', 'Dại', 'https://vnvc.vn/wp-content/uploads/2021/02/vac-xin-abhayrab.jpg', 'Abhayrab 0,5ml (TTD)', 2500000, 118),
(3, 'Mỹ', 'Vắc xin Gardasil 9 là vắc xin thế hệ mới đầu tiên phòng ngừa hiệu quả 9 chủng virus HPV gây hàng loạt bệnh nguy...', 'Ung thư cổ tử cung, ung thư hầu họng, sùi mào gà... do HPV (9 chủng)', 'https://vnvc.vn/wp-content/uploads/2022/05/vac-xin-gardasil-9.jpg', 'Gardasil 9 0.5ml', 2950000, 321),
(4, 'Pháp', 'Theo thống kê từ Tổ chức Y tế Thế giới (WHO), mỗi năm có đến 59.000 người tử vong do dại. Dại là căn bệnh...', 'Dại', 'https://vnvc.vn/wp-content/uploads/2017/04/vac-xin-verorab.jpg', 'Verorab 0,5ml (TB)', 4950000, 307),
(5, 'Pháp', 'Theo thống kê từ Tổ chức Y tế Thế giới (WHO), mỗi năm có đến 59.000 người tử vong do dại. Dại là căn bệnh...', 'Dại', 'https://vnvc.vn/wp-content/uploads/2017/04/vac-xin-verorab.jpg', 'Verorab 0,5ml (TTD)', 3700000, 443),
(6, 'Pháp', 'Vắc xin Vaxigrip Tetra là loại vắc xin cúm thế hệ mới phòng được 4 chủng virus cúm, còn gọi là vắc xin Tứ giá,...', 'Cúm', 'https://vnvc.vn/wp-content/uploads/2021/07/vac-xin-vaxigrip-tetra.jpg', 'Vaxigrip Tetra 0.5ml', 3560000, 250),
(7, 'Ấn Độ', 'Vắc xin JEEV là loại vắc xin tinh khiết, bất hoạt qua nuôi cấy từ tế bào Vero, giúp cơ thể tạo ra miễn dịch...', 'Viêm não Nhật Bản', 'https://vnvc.vn/wp-content/uploads/2023/03/vac-xin-jeev.jpg', 'Jeev 3mcg/0,5ml', 3990000, 281),
(8, 'Việt Nam', 'Vắc xin phòng viêm gan B tái tổ hợp Gene-HBvax phòng bệnh do virus viêm gan B – loại virus này có thể lây truyền...', 'Viêm gan B người lớn', 'https://vnvc.vn/wp-content/uploads/2023/03/vac-xin-Gene-HBvax.jpg', 'Gene Hbvax 1ml', 2200000, 304),
(9, 'Việt Nam', 'Vắc xin phòng viêm gan B tái tổ hợp Gene-HBvax phòng bệnh do virus viêm gan B – loại virus này có thể lây truyền...', 'Viêm gan B trẻ em', 'https://vnvc.vn/wp-content/uploads/2023/03/vac-xin-Gene-HBvax.jpg', 'Gene Hbvax 0,5ml', 1990000, 493),
(10, 'Mỹ', 'Địa điểm và giá tiêm vắc xin ung thư cổ tử cung Đã quan hệ có tiêm phòng HPV được không? Bị nhiễm HPV có...', 'Ung thư cổ tử cung, ung thư hầu họng, sùi mào gà... do HPV (4 chủng)', 'https://vnvc.vn/wp-content/uploads/2017/04/vac-xin-gardasil.jpg', 'Gardasil 0.5ml', 1790000, 320),
(11, 'Mỹ', 'Địa điểm và giá tiêm vắc xin ung thư cổ tử cung Đã quan hệ có tiêm phòng HPV được không? Bị nhiễm HPV có...', 'Ung thư cổ tử cung, ung thư hầu họng, sùi mào gà... do HPV (9 chủng)', 'https://vnvc.vn/wp-content/uploads/2017/04/vac-xin-gardasil.jpg', 'Gardasil 9 0.5ml', 2950000, 396),
(12, 'Hà Lan', 'Vắc xin Influvac Tetra là vắc xin Tứ giá thế hệ mới phòng được 4 chủng cúm cho hiệu quả cao, giảm tỷ lệ biến...', 'Cúm', 'https://vnvc.vn/wp-content/uploads/2021/11/vac-xin-influvac-tetra.jpg', 'Influvac tetra 0,5ml - 3560000.0', 2000, 360),
(13, 'Bỉ', 'Lịch tiêm và giá tiền Vắc xin 6 trong 1 Vắc xin 6 trong 1 là mũi gì Bạch hầu, ho gà, uốn ván, viêm...', 'Bạch hầu, ho gà, uốn ván, bại liệt, viêm màng não mủ, viêm phổi do Hib, viêm gan B', 'https://vnvc.vn/wp-content/uploads/2017/04/vac-xin-Infanrix-hexa.jpg', 'Infanrix Hexa (6in1)', 1015000, 159),
(14, 'Pháp', 'Bạch hầu, ho gà, uốn ván, viêm gan B, bại liệt và Các bệnh viêm phổi, viêm màng não do H.influenzae týp B là 6...', 'Bạch hầu, ho gà, uốn ván, bại liệt, viêm màng não mủ, viêm phổi do Hib, viêm gan B', 'https://vnvc.vn/wp-content/uploads/2018/06/vac-xin-hexaxim-2.jpg', 'Hexaxim (6in1)', 1048000, 379),
(15, 'Cu ba', 'Vắc xin Heberbiovac HB là vắc xin viêm gan B tạo miễn dịch chủ động chống nhiễm virus HBV - virus gây viêm gan B...', 'Viêm gan B người lớn', 'https://vnvc.vn/wp-content/uploads/2022/08/vac-xin-Heberbiovac-HB.jpg', 'Heberbiovac 1ml', 2150000, 338),
(16, 'Cu ba', 'Vắc xin Heberbiovac HB là vắc xin viêm gan B tạo miễn dịch chủ động chống nhiễm virus HBV - virus gây viêm gan B...', 'Viêm gan B trẻ em', 'https://vnvc.vn/wp-content/uploads/2022/08/vac-xin-Heberbiovac-HB.jpg', 'Heberbiovac 0,5ml', 1870000, 86),
(17, 'Việt Nam', 'Bé tiêm lao bị sai vị trí, vết thương mưng mủ có sao không? Vắc xin lao có tiêm chung với vắc xin 6 trong...', 'Lao', 'https://vnvc.vn/wp-content/uploads/2017/04/vac-xin-bcg.jpg', 'BCG (lọ 1ml)', 1550000, 126),
(18, 'Việt Nam', 'Trước khi có vắc xin, bệnh sởi gây ra cái chết cho khoảng 2,6 triệu người mỗi năm trên toàn thế giới. Đến nay, sởi...', 'Sởi', 'https://vnvc.vn/wp-content/uploads/2021/02/vac-xin-MVVAC.jpg', 'MVVac (Lọ 5ml)', 3960000, 131),
(19, 'Việt Nam', 'Trước khi có vắc xin, bệnh sởi gây ra cái chết cho khoảng 2,6 triệu người mỗi năm trên toàn thế giới. Đến nay, sởi...', 'Sởi', 'https://vnvc.vn/wp-content/uploads/2021/02/vac-xin-MVVAC.jpg', 'MVVac (Liều 0.5ml)', 2650000, 212),
(20, 'Mỹ', 'Sởi, quai bị, rubella đều là dẫn căn bệnh rất dễ lây qua đường hô hấp nếu chưa có kháng thể phòng bệnh. Bệnh lây...', 'Sởi – Quai bị – Rubella', 'https://vnvc.vn/wp-content/uploads/2017/04/vac-xin-MMR-II.jpg', 'MMR II (3 in 1)', 4450000, 348),
(21, 'Pháp', 'Năm 1973, các nhà khoa học đã quan sát được một loại siêu vi gây bệnh tên là siêu vi viêm gan A. Siêu vi...', 'Viêm gan A', 'https://vnvc.vn/wp-content/uploads/2017/04/vac-xin-avaxim-80U.jpg', 'Avaxim 80U', 6600000, 209),
(22, 'Việt Nam', 'Viêm gan siêu vi A (Hepatitis A) là một bệnh truyền nhiễm có mặt hầu hết khắp nơi trên thế giới. Bệnh thường lây qua...', 'Viêm gan A', 'https://vnvc.vn/wp-content/uploads/2021/02/vac-xin-havax.jpg', 'Havax 0,5ml', 2550000, 304),
(23, 'Việt Nam', 'Uốn ván là bệnh nhiễm trùng cấp tính do vi khuẩn yếm khí Clostridium tetani gây ra. Theo Tổ chức Y tế Thế giới (WHO),...', 'Uốn ván', 'https://vnvc.vn/wp-content/uploads/2021/02/vac-xin-uon-van-hap-phu-tt.jpg', 'Vắc xin uốn ván hấp phụ (TT)', 1490000, 248),
(24, 'Việt Nam', 'Vắc xin uốn ván - bạch hầu hấp phụ (Td) được chỉ định cho trẻ em lứa tuổi lớn (từ 7 tuổi trở lên) và...', 'Bạch hầu – Uốn ván', 'https://vnvc.vn/wp-content/uploads/2020/07/vac-xin-uon-van-bach-hau-hap-phu-td.jpg', 'Uốn ván, bạch hầu hấp phụ (Td) – Lọ 0,5ml', 2250000, 259),
(25, 'Việt Nam', 'Vắc xin uốn ván - bạch hầu hấp phụ (Td) được chỉ định cho trẻ em lứa tuổi lớn (từ 7 tuổi trở lên) và...', 'Bạch hầu – Uốn ván', 'https://vnvc.vn/wp-content/uploads/2020/07/vac-xin-uon-van-bach-hau-hap-phu-td.jpg', 'Uốn ván, bạch hầu hấp phụ (Td) - Liều', 2050000, 343),
(26, 'Việt Nam', 'Uốn ván là bệnh nhiễm trùng cấp tính do vi khuẩn yếm khí Clostridium tetani gây ra. Theo Tổ chức Y tế Thế giới (WHO),...', 'Uốn ván', 'https://vnvc.vn/wp-content/uploads/2021/02/huyet-thanh-uon-van-SAT.jpg', 'Huyết thanh uốn ván (SAT)', 175, 409),
(27, 'Việt Nam', 'Viêm não Nhật Bản là căn bệnh nguy hiểm, rất khó phát hiện do triệu chứng ban đầu rất giống với các bệnh viêm nhiễm...', 'Viêm não Nhật Bản', 'https://vnvc.vn/wp-content/uploads/2017/04/JEVAX.jpg', 'Jevax 1ml', 198, 317);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vaccine_location`
--

CREATE TABLE `vaccine_location` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `closingHours` time DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `fanpage` varchar(255) DEFAULT NULL,
  `imageLink` varchar(255) DEFAULT NULL,
  `nameLocation` varchar(255) DEFAULT NULL,
  `openingHours` time DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `linkMap` mediumtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `vaccine_location`
--

INSERT INTO `vaccine_location` (`id`, `address`, `closingHours`, `email`, `fanpage`, `imageLink`, `nameLocation`, `openingHours`, `phone`, `website`, `linkMap`) VALUES
(1, 'Lô 02-A4.3, Lô 03-A4.3, Khu đất Công viên Bắc Tượng Đài, Q. Hải Châu, Đà Nẵng', '17:30:00', 'cskh@vnvc.vn', 'facebook.com/trungtamtiemchungvnvc', 'https://toplist.vn/images/800px/trung-tam-tiem-chung-vnvc-987057.jpg', 'Trung tâm Tiêm chủng VNVC', '07:30:00', '028 7300 6595', 'https://vnvc.vn/', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3834.323122808932!2d108.22279291144518!3d16.04871363992117!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3142199928e8fd55%3A0x5c3459a8aac018d6!2zVHJ1bmcgdMOibSBUacOqbSBjaOG7p25nIFZOVkMgxJDDoCBO4bq1bmc!5e0!3m2!1svi!2s!4v1724440811225!5m2!1svi!2s'),
(2, '315 Phan Chu Trinh, Q. Hải Châu, Đà Nẵng', '18:00:00', 'yteduphongdanang@gmail.com', 'facebook.com/yteduphongdanang', 'https://toplist.vn/images/800px/trung-tam-y-te-du-phong-da-nang-987487.jpg', 'Trung Tâm Y Tế Dự Phòng Đà Nẵng', '09:00:00', '023 6382 1469', 'yteduphongdanang.vn2', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d1355.573726964011!2d108.21904991998551!3d16.058145437691778!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x314219cbe2a3db61%3A0xc9c9d2544563ae60!2zVHJ1bmcgdMOibSBZIHThur8gROG7sSBwaMOybmcgVHAuIMSQw6AgTuG6tW5g!5e0!3m2!1svi!2s!4v1724441019354!5m2!1svi!2s'),
(3, '43 Đường Cao Thắng, Q. Hải Châu, Đà Nẵng', '17:30:00', 'safpo05danang@gmail.com', 'facebook.com/hethongphongtiemsafpo', 'https://toplist.vn/images/800px/phong-tiem-chung-safpo-987501.jpg', 'Phòng tiêm chủng SAFPO', NULL, '023 6388 8978', 'safpo.com', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3833.792003928154!2d108.21131691144555!3d16.076279689183426!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x314219466899afd9%3A0xe41915b29ae00766!2zUGjDsm5nIFRpw6ptIENo4bunbmcgU2FmcG8gNS4xIMSQw6AgTuG6tW5g!5e0!3m2!1svi!2s!4v1724441122611!5m2!1svi!2s'),
(4, 'Đường 30 Tháng 4, Khu dân cư số 4 đường Nguyễn Tri Phương, Q. Hải Châu, Đà Nẵng', '17:00:00', 'info.DNG@vinmec.com', 'facebook.com/Vinmec/', 'https://toplist.vn/images/800px/benh-vien-da-khoa-quoc-te-vinmec-da-nang-987530.jpg', 'Bệnh viện Đa khoa Quốc tế Vinmec Đà Nẵng', '08:00:00', '023 6371 1111', 'vinmec.com', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3834.5130756035574!2d108.20870481144506!3d16.038843540185084!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3142199455733b71%3A0xe1bad94144e68728!2zQuG7h25oIHZp4buHbiDEkGEga2hvYSBRdeG7kWMgdOG6vyBWaW5tZWMgxJDDoCBO4bq1bmc!5e0!3m2!1svi!2s!4v1724441185897!5m2!1svi!2s'),
(5, '402 Lê Văn Hiến, Q. Ngũ Hành Sơn, Đà Nẵng', '17:00:00', 'tiemchungbvpsndn@gmail.com', 'facebook.com/benhvienphusannhidanangcs1.2/', 'https://toplist.vn/images/800px/don-vi-tiem-chung-benh-vien-phu-san-nhi-da-nang-987565.jpg', 'Đơn vị tiêm chủng - Bệnh viện Phụ sản - Nhi Đà Nẵng', '07:30:00', '023 6395 7309', 'phusannhidanang.org.vn', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3834.817502244123!2d108.24717651144489!3d16.023012940607998!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x31421751fcd1e613%3A0x32a785c729778d11!2zQuG7h25oIFZp4buHbiBQaOG7pSBT4bqjbiAtIE5oaSDEkMOgIE7hurVuZw!5e0!3m2!1svi!2s!4v1724441239665!5m2!1svi!2s'),
(6, '216 Nguyễn Công Trứ, Q. Sơn Trà, Đà Nẵng', '17:30:00', 'benhvien199.bca@gmail.com', 'facebook.com/benhvien199/', 'https://toplist.vn/images/800px/benh-vien-199-988779.jpg', 'Bệnh viện 199', '07:30:00', '1900 986 868', 'https://www.benhvien199.vn/', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3833.987952856135!2d108.23362491144536!3d16.06611493945554!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3142182a592ea333%3A0x4b9afc99cc59a06c!2zQuG7h25oIHZp4buHbiAxOTkgLSBC4buZIEPDtG5nIEFu!5e0!3m2!1svi!2s!4v1724441279982!5m2!1svi!2s'),
(7, '73 Nguyễn Hữu Thọ, Q. Hải Châu, Đà Nẵng', '17:30:00', 'family@familyhospital.vn', 'facebook.com/familyhospitalDN', 'https://toplist.vn/images/800px/benh-vien-da-khoa-gia-dinh-da-nang-988756.jpg', 'Bệnh viện đa khoa Gia đình Đà Nẵng', '07:30:00', '1900 2250', 'familyhospital.vn', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3834.224942721647!2d108.20641601144533!3d16.053812839784786!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x314219beb8af586d%3A0xc2732f3d09cd14bb!2zQuG7h25oIHZp4buHbiDEkGEga2hvYSBHaWEgxJDDrG5oIMSQw6AgTuG6tW5g!5e0!3m2!1svi!2s!4v1724441425832!5m2!1svi!2s'),
(8, 'Lô 02-A4.3, Lô 03-A4.3, Khu đất Công viên Bắc Tượng Đài, Q. Hải Châu, Đà Nẵng', '17:30:00', 'cskh@vnvc.vn', 'facebook.com/trungtamtiemchungvnvc', 'https://toplist.vn/images/800px/trung-tam-tiem-chung-vnvc-987057.jpg', 'Trung tâm Tiêm chủng VN', '07:30:00', '028 7300 6595', 'https://vnvc.vn/', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vaccine_schedule`
--

CREATE TABLE `vaccine_schedule` (
  `id` bigint(20) NOT NULL,
  `vaccinationDate` date DEFAULT NULL,
  `doctor_id` bigint(20) DEFAULT NULL,
  `location_id` bigint(20) DEFAULT NULL,
  `patient_id` bigint(20) DEFAULT NULL,
  `vaccine_id` bigint(20) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `vaccinationTime` time DEFAULT NULL,
  `receptionist_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `vaccine_schedule`
--

INSERT INTO `vaccine_schedule` (`id`, `vaccinationDate`, `doctor_id`, `location_id`, `patient_id`, `vaccine_id`, `status`, `vaccinationTime`, `receptionist_id`) VALUES
(21, '2025-08-26', 1, 7, 290, 1, 'NOT_DUE', '03:27:00', 8),
(22, '2024-08-16', 2, 1, 290, 1, 'CANCELLED', '03:27:00', NULL),
(23, '2024-08-29', 1, 3, 29, 22, 'CANCELLED', NULL, 4),
(24, '2024-08-29', 3, 2, 5, 22, 'CANCELLED', '09:23:00', 1),
(25, '2024-08-29', 4, 3, 3, 21, 'NOT_DUE', '09:48:00', 1),
(27, '2024-08-29', NULL, 3, 2, 22, 'COMPLETED', '08:53:00', NULL),
(28, '2024-08-30', NULL, 3, 3, 22, 'COMPLETED', '09:00:00', NULL),
(29, '2024-10-25', 2, 1, 1, 22, 'NOT_DUE', '08:00:00', NULL),
(30, '2024-10-03', 2, 2, 2, 22, 'COMPLETED', '14:00:00', NULL),
(31, '2024-10-28', 1, 1, 290, 3, 'LATE', '08:00:00', NULL),
(32, '2025-08-29', 1, 2, 290, 12, 'CANCELLED', '09:00:00', 1),
(34, '2025-08-20', 1, 2, 12, 25, 'COMPLETED', '14:00:00', NULL),
(36, '2025-08-22', 3, 3, 293, 5, 'COMPLETED', '14:00:00', 1),
(41, '2025-10-10', 3, 3, 474, 12, 'NOT_DUE', '14:00:00', 1),
(42, '2025-08-22', 1, 2, 474, 9, 'COMPLETED', '08:00:00', 1),
(45, '2025-09-01', NULL, 1, 474, 6, 'NOT_DUE', '08:00:00', NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKo9jy0q3gjigqllvm59pi7rbtp` (`employee_id`);

--
-- Chỉ mục cho bảng `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK6lk0xml9r7okjdq0onka4ytju` (`user_id`),
  ADD KEY `fk_employee_location` (`location_id`);

--
-- Chỉ mục cho bảng `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_notification_user` (`user_id`);

--
-- Chỉ mục cho bảng `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKp6ttmfrxo2ejiunew4ov805uc` (`user_id`);

--
-- Chỉ mục cho bảng `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKsnqp4rxxv2jaiyhrrb54q3m5c` (`receptionist_id`),
  ADD KEY `FK3x4vyj2n13o0xo0h8bvr4m6m9` (`schedule_id`);

--
-- Chỉ mục cho bảng `receptionist`
--
ALTER TABLE `receptionist`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK8h67k044vppps3khu7yqhq7xu` (`employee_id`);

--
-- Chỉ mục cho bảng `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_ktnu5wbb3n2h0kjil0h22xp5e` (`value`);

--
-- Chỉ mục cho bảng `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKn82ha3ccdebhokx3a8fgdqeyy` (`role_id`);

--
-- Chỉ mục cho bảng `vaccine`
--
ALTER TABLE `vaccine`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `vaccine_location`
--
ALTER TABLE `vaccine_location`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `vaccine_schedule`
--
ALTER TABLE `vaccine_schedule`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKij67r838igqxdvhe90clevqq9` (`doctor_id`),
  ADD KEY `FK2qhgdy12ddpnx8ct3t8rb4ei` (`location_id`),
  ADD KEY `FKlvh5yr539kf3roi6exub5ytqk` (`patient_id`),
  ADD KEY `FK4pcvlmsek7e10wf7aud5cxu1u` (`vaccine_id`),
  ADD KEY `fk_schedule_receptionist` (`receptionist_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `doctor`
--
ALTER TABLE `doctor`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `employee`
--
ALTER TABLE `employee`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT cho bảng `notification`
--
ALTER TABLE `notification`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT cho bảng `patient`
--
ALTER TABLE `patient`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=475;

--
-- AUTO_INCREMENT cho bảng `payment`
--
ALTER TABLE `payment`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT cho bảng `receptionist`
--
ALTER TABLE `receptionist`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `role`
--
ALTER TABLE `role`
  MODIFY `id` tinyint(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `user`
--
ALTER TABLE `user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=506;

--
-- AUTO_INCREMENT cho bảng `vaccine`
--
ALTER TABLE `vaccine`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT cho bảng `vaccine_location`
--
ALTER TABLE `vaccine_location`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `vaccine_schedule`
--
ALTER TABLE `vaccine_schedule`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `doctor`
--
ALTER TABLE `doctor`
  ADD CONSTRAINT `fk_doctor_employee` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`id`);

--
-- Các ràng buộc cho bảng `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `fk_employee_location` FOREIGN KEY (`location_id`) REFERENCES `vaccine_location` (`id`),
  ADD CONSTRAINT `fk_employee_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);

--
-- Các ràng buộc cho bảng `notification`
--
ALTER TABLE `notification`
  ADD CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `patient`
--
ALTER TABLE `patient`
  ADD CONSTRAINT `fk_patient_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);

--
-- Các ràng buộc cho bảng `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `fk_payment_receptionist` FOREIGN KEY (`receptionist_id`) REFERENCES `receptionist` (`id`),
  ADD CONSTRAINT `fk_payment_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `vaccine_schedule` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `receptionist`
--
ALTER TABLE `receptionist`
  ADD CONSTRAINT `fk_receptionist_employee` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`id`);

--
-- Các ràng buộc cho bảng `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `fk_user_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`);

--
-- Các ràng buộc cho bảng `vaccine_schedule`
--
ALTER TABLE `vaccine_schedule`
  ADD CONSTRAINT `fk_schedule_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`id`),
  ADD CONSTRAINT `fk_schedule_location` FOREIGN KEY (`location_id`) REFERENCES `vaccine_location` (`id`),
  ADD CONSTRAINT `fk_schedule_patient` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`id`),
  ADD CONSTRAINT `fk_schedule_receptionist` FOREIGN KEY (`receptionist_id`) REFERENCES `receptionist` (`id`),
  ADD CONSTRAINT `fk_schedule_vaccine` FOREIGN KEY (`vaccine_id`) REFERENCES `vaccine` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
