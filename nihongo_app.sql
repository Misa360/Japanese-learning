-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th12 11, 2026 lúc 07:23 PM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `nihongo_app`
--
CREATE DATABASE IF NOT EXISTS `nihongo_app` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `nihongo_app`;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `answers`
--

CREATE TABLE `answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `content` text NOT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` smallint(5) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `answers`
--

INSERT INTO `answers` (`id`, `question_id`, `content`, `is_correct`, `sort_order`) VALUES
(1, 1, 'は (wa)', 1, 1),
(2, 1, 'が (ga)', 0, 2),
(3, 1, 'を (o)', 0, 3),
(4, 2, 'Học sinh', 0, 1),
(5, 2, 'Giáo viên', 1, 2),
(6, 2, 'Bác sĩ', 0, 3),
(7, 3, 'Nắm vững cách phát âm, cách viết và áp dụng vào giao tiếp cơ bản', 1, 1),
(8, 3, 'Chỉ cần nghe qua không cần thực hành luyện viết', 0, 2),
(9, 3, 'Bỏ qua phần ngữ pháp căn bản', 0, 3),
(10, 4, 'Làm ngay bài tập củng cố và ôn lại bằng flashcard mỗi ngày', 1, 1),
(11, 4, 'Chờ đến cuối tuần mới xem lại một lần', 0, 2),
(12, 4, 'Không cần ghi chú lại từ vựng mới', 0, 3);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(100) DEFAULT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `actor_user_id`, `action`, `entity_type`, `entity_id`, `ip_address`, `details`, `created_at`) VALUES
(1, 1, 'quiz.create', 'quiz', 2, NULL, '{\"title\": \"Bài 1\"}', '2026-11-09 21:54:59'),
(2, 1, 'practice.create', 'quiz', 3, NULL, '{\"title\": \"nn\"}', '2026-11-09 22:54:32'),
(3, 1, 'flashcard.deck.create', 'flashcard_deck', 10, NULL, '{\"title\": \"N5\"}', '2026-12-11 18:52:57'),
(4, 1, 'flashcard.deck.update', 'flashcard_deck', 10, NULL, '{\"title\": \"N5\"}', '2026-12-11 18:53:02'),
(5, 1, 'user.lock', 'user', 5, NULL, '{\"field\": \"status\", \"from\": \"active\", \"to\": \"locked\"}', '2026-12-11 21:16:49');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `badges`
--

CREATE TABLE `badges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `icon_path` varchar(500) DEFAULT NULL,
  `criteria_type` varchar(30) NOT NULL,
  `criteria_value` int(10) UNSIGNED NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `badges`
--

INSERT INTO `badges` (`id`, `code`, `name`, `description`, `icon_path`, `criteria_type`, `criteria_value`, `status`, `created_at`) VALUES
(1, 'first_lesson', 'Bước Chân Đầu Tiên', 'Hoàn thành bài học đầu tiên', NULL, 'lesson_complete', 1, 'active', '2026-11-10 23:56:15'),
(2, 'streak_7', 'Chăm Chỉ 7 Ngày', 'Điểm danh liên tiếp trong 7 ngày', NULL, 'checkin_streak', 7, 'active', '2026-11-10 23:56:15'),
(3, 'quiz_master', 'Chiến Binh Trắc Nghiệm', 'Đạt điểm tuyệt đối trong 5 bài quiz', NULL, 'perfect_quiz', 5, 'active', '2026-11-10 23:56:15');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chapters`
--

CREATE TABLE `chapters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `chapters`
--

INSERT INTO `chapters` (`id`, `course_id`, `title`, `description`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Chương 1: Bảng chữ cái & Chào hỏi cơ bản', 'Làm quen với Hiragana, Katakana và phát âm chuẩn', 1, 'active', '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(2, 1, 'Chương 2: Ngữ pháp bài 1 Minna no Nihongo', 'Đại từ nhân xưng và câu khẳng định/phủ định', 2, 'active', '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(3, 2, 'Chương 1: Ôn tập ngữ pháp căn bản', 'Luyện các mẫu câu nâng cao của N5', 1, 'active', '2026-11-10 23:56:15', '2026-11-10 23:56:15'),
(4, 3, 'Chương 1: Khởi động N4', 'Bài học chuyển giao sơ cấp lên trung cấp', 1, 'active', '2026-11-10 23:56:15', '2026-11-10 23:56:15'),
(5, 4, 'Chương 1: Bài học cơ bản', NULL, 1, 'active', '2026-11-18 23:08:46', '2026-11-18 23:08:46'),
(6, 5, 'Chương 1: Nền tảng tiếng Nhật', 'Bảng chữ cái, phát âm và câu giao tiếp đầu tiên.', 1, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19'),
(7, 5, 'Chương 2: Từ vựng và sinh hoạt hằng ngày', 'Từ vựng cơ bản, thời gian và hoạt động thường ngày.', 2, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19'),
(8, 5, 'Chương 3: Địa điểm và giao tiếp', 'Địa điểm, phương hướng, sở thích và lời mời.', 3, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19'),
(9, 5, 'Chương 4: Mẫu câu và động từ', 'Các mẫu câu thiết yếu, động từ và cách diễn đạt nhu cầu.', 4, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19'),
(10, 5, 'Chương 5: Ôn tập JLPT N5', 'Luyện nghe, đọc và tổng ôn kiến thức N5.', 5, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19'),
(11, 6, 'Chương 1: Bài học mẫu N4', 'Một chương mẫu gồm 5 bài để thêm video.', 1, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19'),
(12, 7, 'Chương 1: Bài học mẫu N3', 'Một chương mẫu gồm 5 bài để thêm video.', 1, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19'),
(13, 8, 'Chương 1: Bài học mẫu N2', 'Một chương mẫu gồm 5 bài để thêm video.', 1, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19'),
(14, 9, 'Chương 1: Bài học mẫu N1', 'Một chương mẫu gồm 5 bài để thêm video.', 1, 'active', '2026-12-04 15:45:19', '2026-12-04 15:45:19');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `checkins`
--

CREATE TABLE `checkins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `checkin_date` date NOT NULL,
  `coins_earned` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `streak_day` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `checkins`
--

INSERT INTO `checkins` (`id`, `user_id`, `checkin_date`, `coins_earned`, `streak_day`, `created_at`) VALUES
(1, 4, '2026-12-02', 0, 1, '2026-12-02 17:11:50'),
(3, 4, '2026-12-03', 0, 2, '2026-12-03 16:37:14'),
(4, 4, '2026-12-04', 0, 3, '2026-12-04 09:28:51'),
(5, 4, '2026-12-11', 0, 1, '2026-12-11 18:50:33'),
(6, 5, '2026-12-11', 0, 1, '2026-12-11 20:41:52');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `coin_transactions`
--

CREATE TABLE `coin_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `amount` bigint(20) NOT NULL,
  `balance_after` bigint(20) UNSIGNED NOT NULL,
  `transaction_type` varchar(30) NOT NULL,
  `reference_type` varchar(50) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `idempotency_key` varchar(100) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `coin_transactions`
--

INSERT INTO `coin_transactions` (`id`, `user_id`, `amount`, `balance_after`, `transaction_type`, `reference_type`, `reference_id`, `idempotency_key`, `description`, `created_at`) VALUES
(1, 4, 15, 15, 'lesson_complete', 'lesson', 1, 'lesson_complete:1', 'Hoàn thành bài học (Thưởng nhân 3x từ Day Streak 3 ngày)', '2026-12-04 15:07:10');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `level_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `description` text DEFAULT NULL,
  `thumbnail_path` varchar(500) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `is_free` tinyint(1) NOT NULL DEFAULT 1,
  `required_course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unlock_coins` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `published_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `courses`
--

INSERT INTO `courses` (`id`, `level_id`, `title`, `slug`, `description`, `thumbnail_path`, `price`, `is_free`, `required_course_id`, `unlock_coins`, `status`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Tiếng Nhật N5 Cấp Tốc Dành Cho Người Mới Bắt Đầu', 'tieng-nhat-n5-cap-toc', 'Khóa học cung cấp đầy đủ bảng chữ cái, ngữ pháp và từ vựng sơ cấp.', NULL, 0.00, 1, NULL, 0, 'published', '2026-10-30 12:39:44', '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(2, 1, 'N5 Nâng cao (cần xong N5 Cấp tốc)', 'n5-nang-cao', 'Củng cố N5 trước khi lên N4.', NULL, 0.00, 1, 1, 0, 'published', '2026-11-10 23:56:15', '2026-11-10 23:56:15', '2026-11-10 23:56:15'),
(3, 2, 'N4 Căn bản (mở khóa bằng xu)', 'n4-can-ban', 'Khóa N4 mở bằng xu.', NULL, 0.00, 0, NULL, 20, 'published', '2026-11-10 23:56:15', '2026-11-10 23:56:15', '2026-11-10 23:56:15'),
(4, 3, 'N3-Junbi', 'canh-bao-tinh-trang-cuop-giat-tai-cac-tuyen-duong-ven-bien', 'Giúp người học đã xong khóa sơ cấp bắt đầu vào trình độ trung cấp', 'https://nhatnguaja.edu.vn/khoa-hoc-tieng-nhat-jlpt-n3', 0.00, 1, 1, 0, 'published', NULL, '2026-11-12 10:14:17', '2026-11-12 10:14:17'),
(5, 1, 'Tiếng Nhật JLPT N5 — Cơ bản', 'mau-jlpt-n5-video', 'Khóa mẫu JLPT N5 gồm 25 bài chia thành 5 chương. Thêm video YouTube vào từng bài trong trang quản trị.', NULL, 0.00, 1, NULL, 0, 'published', '2026-12-04 15:45:19', '2026-12-04 15:45:19', '2026-12-04 15:55:58'),
(6, 2, 'Tiếng Nhật JLPT N4 — Sơ cấp nâng cao', 'mau-jlpt-n4-video', 'Khóa mẫu N4 gồm một chương với 5 bài để thêm video YouTube.', NULL, 0.00, 1, NULL, 0, 'published', '2026-12-04 15:45:19', '2026-12-04 15:45:19', '2026-12-04 15:55:58'),
(7, 3, 'Tiếng Nhật JLPT N3 — Trung cấp', 'mau-jlpt-n3-video', 'Khóa mẫu N3 gồm một chương với 5 bài để thêm video YouTube.', NULL, 0.00, 1, NULL, 0, 'published', '2026-12-04 15:45:19', '2026-12-04 15:45:19', '2026-12-04 15:55:58'),
(8, 4, 'Tiếng Nhật JLPT N2 — Thượng cấp', 'mau-jlpt-n2-video', 'Khóa mẫu N2 gồm một chương với 5 bài để thêm video YouTube.', NULL, 0.00, 1, NULL, 0, 'published', '2026-12-04 15:45:19', '2026-12-04 15:45:19', '2026-12-04 15:55:58'),
(9, 5, 'Tiếng Nhật JLPT N1 — Cao cấp', 'mau-jlpt-n1-video', 'Khóa mẫu N1 gồm một chương với 5 bài để thêm video YouTube.', NULL, 0.00, 1, NULL, 0, 'published', '2026-12-04 15:45:19', '2026-12-04 15:45:19', '2026-12-04 15:55:58');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `enrollments`
--

CREATE TABLE `enrollments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `enrolled_at` datetime NOT NULL DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL,
  `last_lesson_id` bigint(20) UNSIGNED DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `enrollments`
--

INSERT INTO `enrollments` (`id`, `user_id`, `course_id`, `status`, `enrolled_at`, `completed_at`, `last_lesson_id`) VALUES
(1, 3, 1, 'active', '2026-11-04 21:35:10', NULL, 1),
(2, 4, 1, 'active', '2026-12-02 17:18:43', NULL, 1),
(3, 4, 5, 'active', '2026-12-04 15:49:38', NULL, 30);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `flashcards`
--

CREATE TABLE `flashcards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `deck_id` bigint(20) UNSIGNED NOT NULL,
  `front_content` text NOT NULL,
  `back_content` text NOT NULL,
  `example_text` text DEFAULT NULL,
  `audio_url` varchar(1000) DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `flashcards`
--

INSERT INTO `flashcards` (`id`, `deck_id`, `front_content`, `back_content`, `example_text`, `audio_url`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 1, 'わたし', 'Tôi (đại từ nhân xưng ngôi thứ nhất)', 'わたしはベトナム人です。', NULL, 1, '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(2, 1, 'あなた', 'Bạn, anh/chị (ngôi thứ hai)', 'あなたはがくせいですか。', NULL, 2, '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(3, 3, '私', 'わたし — Tôi', NULL, NULL, 1, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(4, 3, '私たち', 'わたしたち — Chúng tôi, chúng ta', NULL, NULL, 2, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(5, 3, '貴方', 'あなた — Anh/chị/ông/bà; bạn ngôi thứ hai số ít', NULL, NULL, 3, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(6, 3, 'あの人', 'あのひと — Người kia, người đó', NULL, NULL, 4, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(7, 3, 'あの方', 'あのかた — Vị kia (cách nói lịch sự của あのひと)', NULL, NULL, 5, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(8, 3, '皆さん', 'みなさん — Các anh chị, các ông bà, các bạn, quý vị', NULL, NULL, 6, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(9, 3, '～さん', '～さん — Hậu tố xưng hô lịch sự sau tên người', NULL, NULL, 7, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(10, 3, '～ちゃん', '～ちゃん — Hậu tố thân mật thường dùng sau tên trẻ em', NULL, NULL, 8, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(11, 3, '～くん', '～くん — Hậu tố thường dùng sau tên con trai', NULL, NULL, 9, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(12, 3, '～人', '～じん — Người nước ～; ví dụ アメリカ人 là người Mỹ', NULL, NULL, 10, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(13, 3, '先生', 'せんせい — Thầy/cô (không dùng khi nói về nghề nghiệp của mình)', NULL, NULL, 11, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(14, 3, '教師', 'きょうし — Giáo viên', NULL, NULL, 12, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(15, 3, '学生', 'がくせい — Học sinh, sinh viên', NULL, NULL, 13, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(16, 3, '会社員', 'かいしゃいん — Nhân viên công ty', NULL, NULL, 14, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(17, 3, '社員', 'しゃいん — Nhân viên công ty', NULL, NULL, 15, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(18, 3, '銀行員', 'ぎんこういん — Nhân viên ngân hàng', NULL, NULL, 16, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(19, 3, '医者', 'いしゃ — Bác sĩ', NULL, NULL, 17, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(20, 3, '研究者', 'けんきゅうしゃ — Nhà nghiên cứu', NULL, NULL, 18, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(21, 3, 'エンジニア', 'エンジニア — Kỹ sư', NULL, NULL, 19, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(22, 3, '大学', 'だいがく — Đại học, trường đại học', NULL, NULL, 20, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(23, 3, '病院', 'びょういん — Bệnh viện', NULL, NULL, 21, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(24, 3, '電気', 'でんき — Điện, đèn điện', NULL, NULL, 22, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(25, 3, '誰', 'だれ — Ai, người nào (dạng lịch sự: どなた)', NULL, NULL, 23, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(26, 3, '～歳', '～さい — Tuổi', NULL, NULL, 24, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(27, 3, 'おいくつ', 'おいくつ — Mấy tuổi, bao nhiêu tuổi', NULL, NULL, 25, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(28, 3, 'はい', 'はい — Vâng, dạ', NULL, NULL, 26, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(29, 3, 'いいえ', 'いいえ — Không', NULL, NULL, 27, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(30, 3, '失礼ですが', 'しつれいですが — Xin lỗi, nhưng...', NULL, NULL, 28, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(31, 3, 'お名前は？', 'おなまえは？ — Tên anh/chị là gì?', NULL, NULL, 29, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(32, 3, '初めまして', 'はじめまして — Rất hân hạnh được gặp anh/chị', NULL, NULL, 30, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(33, 3, 'どうぞよろしくお願いします', 'どうぞよろしくおねがいします — Rất mong được anh/chị giúp đỡ', NULL, NULL, 31, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(34, 3, 'こちらは～です', 'こちらは～です — Đây là anh/chị/ông/bà ～', NULL, NULL, 32, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(35, 3, '～から来ました', '～からきました — (Tôi) đến từ ～', NULL, NULL, 33, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(36, 3, 'アメリカ', 'アメリカ — Mỹ', NULL, NULL, 34, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(37, 3, 'イギリス', 'イギリス — Anh', NULL, NULL, 35, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(38, 3, 'インド', 'インド — Ấn Độ', NULL, NULL, 36, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(39, 3, 'インドネシア', 'インドネシア — Indonesia', NULL, NULL, 37, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(40, 3, '韓国', 'かんこく — Hàn Quốc', NULL, NULL, 38, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(41, 3, 'タイ', 'タイ — Thái Lan', NULL, NULL, 39, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(42, 3, '中国', 'ちゅうごく — Trung Quốc', NULL, NULL, 40, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(43, 3, 'ドイツ', 'ドイツ — Đức', NULL, NULL, 41, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(44, 3, '日本', 'にほん — Nhật Bản', NULL, NULL, 42, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(45, 3, 'フランス', 'フランス — Pháp', NULL, NULL, 43, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(46, 3, 'ブラジル', 'ブラジル — Brazil', NULL, NULL, 44, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(47, 3, '桜大学', 'さくらだいがく — Trường Đại học Sakura', NULL, NULL, 45, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(48, 3, '富士大学', 'ふじだいがく — Tên trường Đại học Fuji', NULL, NULL, 46, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(49, 3, 'パワーでんき', 'パワーでんき — Công ty điện Power', NULL, NULL, 47, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(50, 3, 'ブラジルエアー', 'ブラジルエアー — Hãng hàng không Brazil', NULL, NULL, 48, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(51, 3, '神戸病院', 'こうべびょういん — Bệnh viện Kobe', NULL, NULL, 49, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(52, 3, 'エジプト', 'エジプト — Ai Cập', NULL, NULL, 50, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(53, 4, 'オーストラリア', 'オーストラリア — Australia', NULL, NULL, 1, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(54, 4, 'カナダ', 'カナダ — Canada', NULL, NULL, 2, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(55, 4, 'サウジアラビア', 'サウジアラビア — Ả Rập Saudi', NULL, NULL, 3, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(56, 4, 'シンガポール', 'シンガポール — Singapore', NULL, NULL, 4, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(57, 4, 'スペイン', 'スペイン — Tây Ban Nha', NULL, NULL, 5, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(58, 4, 'フィリピン', 'フィリピン — Philippines', NULL, NULL, 6, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(59, 4, 'ベトナム', 'ベトナム — Việt Nam', NULL, NULL, 7, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(60, 4, 'マレーシア', 'マレーシア — Malaysia', NULL, NULL, 8, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(61, 4, 'メキシコ', 'メキシコ — Mexico', NULL, NULL, 9, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(62, 4, 'ロシア', 'ロシア — Nga', NULL, NULL, 10, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(63, 4, 'これ', 'これ — Cái này, đây (vật ở gần người nói)', NULL, NULL, 11, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(64, 4, 'それ', 'それ — Cái đó, đó (vật ở gần người nghe)', NULL, NULL, 12, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(65, 4, 'あれ', 'あれ — Cái kia, kia (vật ở xa cả người nói và người nghe)', NULL, NULL, 13, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(66, 4, 'この～', 'この～ — ～ này', NULL, NULL, 14, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(67, 4, 'その～', 'その～ — ～ đó', NULL, NULL, 15, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(68, 4, 'あの～', 'あの～ — ～ kia', NULL, NULL, 16, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(69, 4, '本', 'ほん — Sách', NULL, NULL, 17, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(70, 4, '辞書', 'じしょ — Từ điển', NULL, NULL, 18, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(71, 4, '雑誌', 'ざっし — Tạp chí', NULL, NULL, 19, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(72, 4, '新聞', 'しんぶん — Báo', NULL, NULL, 20, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(73, 4, 'ノート', 'ノート — Vở', NULL, NULL, 21, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(74, 4, '手帳', 'てちょう — Sổ tay', NULL, NULL, 22, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(75, 4, '名刺', 'めいし — Danh thiếp', NULL, NULL, 23, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(76, 4, 'カード', 'カード — Thẻ, các loại thẻ', NULL, NULL, 24, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(77, 4, 'テレホンカード', 'テレホンカード — Thẻ điện thoại', NULL, NULL, 25, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(78, 4, '鉛筆', 'えんぴつ — Bút chì', NULL, NULL, 26, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(79, 4, 'ボールペン', 'ボールペン — Bút bi', NULL, NULL, 27, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(80, 4, 'シャープペンシル', 'シャープペンシル — Bút chì kim, bút chì bấm', NULL, NULL, 28, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(81, 4, '鍵', 'かぎ — Chìa khóa', NULL, NULL, 29, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(82, 4, '時計', 'とけい — Đồng hồ', NULL, NULL, 30, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(83, 4, '傘', 'かさ — Ô, dù', NULL, NULL, 31, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(84, 4, 'かばん', 'かばん — Cặp sách, túi xách', NULL, NULL, 32, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(85, 4, 'カセットテープ', 'カセットテープ — Băng cassette', NULL, NULL, 33, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(86, 4, 'テープレコーダー', 'テープレコーダー — Máy ghi âm', NULL, NULL, 34, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(87, 4, 'テレビ', 'テレビ — Tivi', NULL, NULL, 35, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(88, 4, 'ラジオ', 'ラジオ — Radio', NULL, NULL, 36, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(89, 4, 'カメラ', 'カメラ — Máy ảnh', NULL, NULL, 37, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(90, 4, 'コンピューター', 'コンピューター — Máy vi tính', NULL, NULL, 38, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(91, 4, '自動車', 'じどうしゃ — Ô tô, xe hơi', NULL, NULL, 39, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(92, 4, '机', 'つくえ — Cái bàn', NULL, NULL, 40, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(93, 4, 'いす', 'いす — Ghế', NULL, NULL, 41, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(94, 4, 'チョコレート', 'チョコレート — Chocolate', NULL, NULL, 42, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(95, 4, 'コーヒー', 'コーヒー — Cà phê', NULL, NULL, 43, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(96, 4, '英語', 'えいご — Tiếng Anh', NULL, NULL, 44, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(97, 4, '日本語', 'にほんご — Tiếng Nhật', NULL, NULL, 45, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(98, 4, '～語', '～ご — Tiếng ～', NULL, NULL, 46, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(99, 4, '何', 'なん — Cái gì', NULL, NULL, 47, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(100, 4, 'そう', 'そう — Đúng vậy', NULL, NULL, 48, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(101, 4, '違います', 'ちがいます — Nhầm rồi', NULL, NULL, 49, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(102, 4, 'そうですか', 'そうですか — Thế à?', NULL, NULL, 50, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(103, 5, 'ほんの気持ちです', 'ほんのきもちです — Đây là chút quà nhỏ của tôi', NULL, NULL, 1, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(104, 5, 'どうぞ', 'どうぞ — Xin mời', NULL, NULL, 2, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(105, 5, 'どうも', 'どうも — Cảm ơn', NULL, NULL, 3, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(106, 5, '「どうも」ありがとうございます', '「どうも」ありがとうございます — Cảm ơn nhiều', NULL, NULL, 4, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(107, 5, 'これからお世話になります', 'これからおせわになります — Từ nay mong được anh/chị giúp đỡ', NULL, NULL, 5, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(108, 5, 'こちらこそよろしく', 'こちらこそよろしく — Chính tôi mới mong được anh/chị giúp đỡ', NULL, NULL, 6, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(109, 5, 'ここ', 'ここ — Chỗ này, đây', NULL, NULL, 7, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(110, 5, 'そこ', 'そこ — Chỗ đó, đó', NULL, NULL, 8, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(111, 5, 'あそこ', 'あそこ — Chỗ kia, kia', NULL, NULL, 9, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(112, 5, 'どこ', 'どこ — Chỗ nào, đâu', NULL, NULL, 10, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(113, 5, 'こちら', 'こちら — Phía này, đằng này, chỗ này (cách nói lịch sự của ここ)', NULL, NULL, 11, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(114, 5, 'そちら', 'そちら — Phía đó, đằng đó, chỗ đó (cách nói lịch sự của そこ)', NULL, NULL, 12, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(115, 5, 'あちら', 'あちら — Phía kia, đằng kia, chỗ kia (cách nói lịch sự của あそこ)', NULL, NULL, 13, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(116, 5, 'どちら', 'どちら — Phía nào, đằng nào, chỗ nào, đâu (cách nói lịch sự của どこ)', NULL, NULL, 14, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(117, 5, '教室', 'きょうしつ — Lớp học, phòng học', NULL, NULL, 15, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(118, 5, '食堂', 'しょくどう — Nhà ăn', NULL, NULL, 16, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(119, 5, '事務所', 'じむしょ — Văn phòng', NULL, NULL, 17, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(120, 5, '会議室', 'かいぎしつ — Phòng họp', NULL, NULL, 18, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(121, 5, '受付', 'うけつけ — Bộ phận tiếp tân, phòng thường trực', NULL, NULL, 19, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(122, 5, 'トイレ', 'トイレ — Nhà vệ sinh, phòng vệ sinh, toa-lét', NULL, NULL, 20, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(123, 5, '部屋', 'へや — Căn phòng', NULL, NULL, 21, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(124, 5, 'エレベーター', 'エレベーター — Thang máy', NULL, NULL, 22, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(125, 5, 'エスカレーター', 'エスカレーター — Thang cuốn', NULL, NULL, 23, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(126, 5, 'お国', 'おくに — Đất nước (cách nói lịch sự)', NULL, NULL, 24, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(127, 5, '会社', 'かいしゃ — Công ty', NULL, NULL, 25, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(128, 5, 'うち', 'うち — Nhà', NULL, NULL, 26, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(129, 5, '電話', 'でんわ — Máy điện thoại, điện thoại', NULL, NULL, 27, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(130, 5, '靴', 'くつ — Giày', NULL, NULL, 28, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(131, 5, 'ネクタイ', 'ネクタイ — Cà vạt', NULL, NULL, 29, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(132, 5, 'ワイン', 'ワイン — Rượu vang', NULL, NULL, 30, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(133, 5, 'たばこ', 'たばこ — Thuốc lá', NULL, NULL, 31, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(134, 5, '売り場', 'うりば — Quầy bán', NULL, NULL, 32, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(135, 5, '地下', 'ちか — Tầng hầm, dưới mặt đất', NULL, NULL, 33, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(136, 5, '～階', '～かい（がい） — Tầng thứ ～', NULL, NULL, 34, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(137, 5, '何階', 'なんがい — Tầng mấy', NULL, NULL, 35, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(138, 5, '～円', '～えん — ～ yên', NULL, NULL, 36, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(139, 5, 'いくら', 'いくら — Bao nhiêu tiền', NULL, NULL, 37, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(140, 5, '百', 'ひゃく — Một trăm', NULL, NULL, 38, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(141, 5, '千', 'せん — Một nghìn', NULL, NULL, 39, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(142, 5, '万', 'まん — Mười nghìn, vạn', NULL, NULL, 40, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(143, 5, 'すみません', 'すみません — Xin lỗi', NULL, NULL, 41, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(144, 5, '～でございます', '～でございます — Cách nói lịch sự của ～です', NULL, NULL, 42, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(145, 5, '「～を」見せてください', '「～を」みせてください — Cho tôi xem ～', NULL, NULL, 43, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(146, 5, 'じゃ', 'じゃ — Thế thì, vậy thì', NULL, NULL, 44, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(147, 5, '「～を」ください', '「～を」ください — Cho tôi ～', NULL, NULL, 45, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(148, 5, '新大阪', 'しんおおさか — Tên một nhà ga ở Osaka', NULL, NULL, 46, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(149, 5, 'イタリア', 'イタリア — Ý', NULL, NULL, 47, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(150, 5, 'スイス', 'スイス — Thụy Sĩ', NULL, NULL, 48, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(151, 5, 'ロビー', 'ロビー — Hành lang, đại sảnh', NULL, NULL, 49, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(152, 5, '起きます', 'おきます — Dậy, thức dậy', NULL, NULL, 50, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(153, 6, '寝ます', 'ねます — Ngủ, đi ngủ', NULL, NULL, 1, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(154, 6, '働きます', 'はたらきます — Làm việc', NULL, NULL, 2, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(155, 6, '休みます', 'やすみます — Nghỉ, nghỉ ngơi', NULL, NULL, 3, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(156, 6, '勉強します', 'べんきょうします — Học', NULL, NULL, 4, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(157, 6, '終わります', 'おわります — Hết, kết thúc, xong', NULL, NULL, 5, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(158, 6, 'デパート', 'デパート — Bách hóa', NULL, NULL, 6, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(159, 6, '銀行', 'ぎんこう — Ngân hàng', NULL, NULL, 7, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(160, 6, '郵便局', 'ゆうびんきょく — Bưu điện', NULL, NULL, 8, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(161, 6, '図書館', 'としょかん — Thư viện', NULL, NULL, 9, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(162, 6, '美術館', 'びじゅつかん — Bảo tàng mỹ thuật', NULL, NULL, 10, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(163, 6, '今', 'いま — Bây giờ', NULL, NULL, 11, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(164, 6, '～時', '～じ — ～ giờ', NULL, NULL, 12, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(165, 6, '～分', '～ふん — ～ phút', NULL, NULL, 13, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(166, 6, '半', 'はん — Rưỡi, nửa', NULL, NULL, 14, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(167, 6, '何時', 'なんじ — Mấy giờ', NULL, NULL, 15, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(168, 6, '何分', 'なんぷん — Mấy phút', NULL, NULL, 16, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(169, 6, '午前', 'ごぜん — Buổi sáng, trước 12 giờ trưa', NULL, NULL, 17, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(170, 6, '午後', 'ごご — Buổi chiều, sau 12 giờ trưa', NULL, NULL, 18, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(171, 6, '朝', 'あさ — Buổi sáng, sáng', NULL, NULL, 19, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(172, 6, '昼', 'ひる — Buổi trưa, trưa', NULL, NULL, 20, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(173, 6, '晩', 'ばん — Buổi tối', NULL, NULL, 21, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(174, 6, '夜', 'よる — Tối', NULL, NULL, 22, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(175, 6, '一昨日', 'おととい — Hôm kia', NULL, NULL, 23, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(176, 6, '昨日', 'きのう — Hôm qua', NULL, NULL, 24, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(177, 6, '今日', 'きょう — Hôm nay', NULL, NULL, 25, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(178, 6, '明日', 'あした — Ngày mai', NULL, NULL, 26, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(179, 6, '明後日', 'あさって — Ngày kia', NULL, NULL, 27, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(180, 6, '今朝', 'けさ — Sáng nay', NULL, NULL, 28, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(181, 6, '今晩', 'こんばん — Tối nay', NULL, NULL, 29, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(182, 6, '休み', 'やすみ — Nghỉ, nghỉ phép, ngày nghỉ', NULL, NULL, 30, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(183, 6, '昼休み', 'ひるやすみ — Nghỉ trưa', NULL, NULL, 31, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(184, 6, '毎朝', 'まいあさ — Hàng sáng, mỗi sáng', NULL, NULL, 32, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(185, 6, '毎晩', 'まいばん — Hàng tối, mỗi tối', NULL, NULL, 33, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(186, 6, '毎日', 'まいにち — Hàng ngày, mỗi ngày', NULL, NULL, 34, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(187, 6, '月曜日', 'げつようび — Thứ hai', NULL, NULL, 35, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(188, 6, '火曜日', 'かようび — Thứ ba', NULL, NULL, 36, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(189, 6, '水曜日', 'すいようび — Thứ tư', NULL, NULL, 37, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(190, 6, '木曜日', 'もくようび — Thứ năm', NULL, NULL, 38, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(191, 6, '金曜日', 'きんようび — Thứ sáu', NULL, NULL, 39, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(192, 6, '土曜日', 'どようび — Thứ bảy', NULL, NULL, 40, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(193, 6, '日曜日', 'にちようび — Chủ Nhật', NULL, NULL, 41, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(194, 6, '何曜日', 'なんようび — Thứ mấy', NULL, NULL, 42, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(195, 6, '番号', 'ばんごう — Số, số điện thoại, số phòng', NULL, NULL, 43, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(196, 6, '何番', 'なんばん — Số bao nhiêu, số mấy', NULL, NULL, 44, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(197, 6, '～から', '～から — ～ từ', NULL, NULL, 45, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(198, 6, '～まで', '～まで — ～ đến', NULL, NULL, 46, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(199, 6, '～と～', '～と～ — Và (dùng để nối hai danh từ)', NULL, NULL, 47, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(200, 6, 'そちら', 'そちら — Ông/bà, phía ông/phía bà', NULL, NULL, 48, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(201, 6, 'たいへんですね', 'たいへんですね — Anh/chị vất vả quá (dùng để bày tỏ sự thông cảm)', NULL, NULL, 49, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(202, 6, 'えーと', 'えーと — Ừ, à (từ đệm khi đang nghĩ)', NULL, NULL, 50, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(203, 7, 'お願いします', 'おねがいします — Nhờ anh/chị; phiền anh/chị', NULL, NULL, 1, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(204, 7, 'かしこまりました', 'かしこまりました — Tôi hiểu rồi ạ, vâng, được rồi ạ', NULL, NULL, 2, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(205, 7, 'お問い合わせの番号', 'おといあわせのばんごう — Số điện thoại mà ông/bà muốn hỏi', NULL, NULL, 3, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(206, 7, '「どうも」ありがとうございます', '「どうも」ありがとうございます — Xin cảm ơn ông/bà', NULL, NULL, 4, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(207, 7, 'ニューヨーク', 'ニューヨーク — New York', NULL, NULL, 5, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(208, 7, 'ペキン', 'ペキン — Bắc Kinh', NULL, NULL, 6, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(209, 7, 'ロンドン', 'ロンドン — Luân Đôn', NULL, NULL, 7, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(210, 7, 'バンコク', 'バンコク — Bangkok', NULL, NULL, 8, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(211, 7, 'ロサンゼルス', 'ロサンゼルス — Los Angeles', NULL, NULL, 9, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(212, 7, '行きます', 'いきます — Đi', NULL, NULL, 10, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(213, 7, '来ます', 'きます — Đến', NULL, NULL, 11, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(214, 7, '帰ります', 'かえります — Về', NULL, NULL, 12, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(215, 7, '学校', 'がっこう — Trường học', NULL, NULL, 13, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(216, 7, 'スーパー', 'スーパー — Siêu thị', NULL, NULL, 14, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(217, 7, '駅', 'えき — Ga, nhà ga', NULL, NULL, 15, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(218, 7, '飛行機', 'ひこうき — Máy bay', NULL, NULL, 16, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(219, 7, '船', 'ふね — Thuyền, tàu thủy', NULL, NULL, 17, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(220, 7, '電車', 'でんしゃ — Tàu điện', NULL, NULL, 18, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(221, 7, '地下鉄', 'ちかてつ — Tàu điện ngầm', NULL, NULL, 19, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(222, 7, '新幹線', 'しんかんせん — Tàu Shinkansen, tàu điện siêu tốc của Nhật', NULL, NULL, 20, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(223, 7, 'バス', 'バス — Xe buýt', NULL, NULL, 21, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(224, 7, 'タクシー', 'タクシー — Tắc-xi', NULL, NULL, 22, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(225, 7, '自転車', 'じてんしゃ — Xe đạp', NULL, NULL, 23, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(226, 7, '歩いて', 'あるいて — Đi bộ', NULL, NULL, 24, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(227, 7, '人', 'ひと — Người', NULL, NULL, 25, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(228, 7, '友達', 'ともだち — Bạn, bạn bè', NULL, NULL, 26, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(229, 7, '彼', 'かれ — Anh ấy, bạn trai', NULL, NULL, 27, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(230, 7, '彼女', 'かのじょ — Chị ấy, bạn gái', NULL, NULL, 28, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(231, 7, '家族', 'かぞく — Gia đình', NULL, NULL, 29, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(232, 7, '一人', 'ひとり — Một mình', NULL, NULL, 30, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(233, 7, '先週', 'せんしゅう — Tuần trước', NULL, NULL, 31, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(234, 7, '今週', 'こんしゅう — Tuần này', NULL, NULL, 32, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(235, 7, '来週', 'らいしゅう — Tuần sau', NULL, NULL, 33, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(236, 7, '去年', 'きょねん — Năm ngoái', NULL, NULL, 34, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(237, 7, '今年', 'ことし — Năm nay', NULL, NULL, 35, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(238, 7, '来年', 'らいねん — Năm sau', NULL, NULL, 36, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(239, 7, '～月', '～がつ — Tháng ～', NULL, NULL, 37, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(240, 7, '何月', 'なんがつ — Tháng mấy', NULL, NULL, 38, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(241, 7, '一日', 'ついたち — Ngày mồng 1', NULL, NULL, 39, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(242, 7, '二日', 'ふつか — Ngày mồng 2; hai ngày', NULL, NULL, 40, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(243, 7, '三日', 'みっか — Ngày mồng 3; ba ngày', NULL, NULL, 41, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(244, 7, '四日', 'よっか — Ngày mồng 4; bốn ngày', NULL, NULL, 42, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(245, 7, '五日', 'いつか — Ngày mồng 5; năm ngày', NULL, NULL, 43, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(246, 7, '六日', 'むいか — Ngày mồng 6; sáu ngày', NULL, NULL, 44, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(247, 7, '七日', 'なのか — Ngày mồng 7; bảy ngày', NULL, NULL, 45, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(248, 7, '八日', 'ようか — Ngày mồng 8; tám ngày', NULL, NULL, 46, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(249, 7, '九日', 'ここのか — Ngày mồng 9; chín ngày', NULL, NULL, 47, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(250, 7, '十日', 'とおか — Ngày mồng 10; mười ngày', NULL, NULL, 48, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(251, 7, '十四日', 'じゅうよっか — Ngày 14; mười bốn ngày', NULL, NULL, 49, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(252, 7, '二十日', 'はつか — Ngày 20; hai mươi ngày', NULL, NULL, 50, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(253, 9, 'みず', 'Nước (mizu)', NULL, NULL, 1, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(254, 9, 'ひ', 'Lửa (hi)', NULL, NULL, 2, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(255, 9, 'ひと', 'Người (hito)', NULL, NULL, 3, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(256, 9, 'やま', 'Núi (yama)', NULL, NULL, 4, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(257, 9, 'かわ', 'Sông (kawa)', NULL, NULL, 5, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(258, 9, 'つき', 'Mặt trăng (tsuki)', NULL, NULL, 6, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(259, 9, 'き', 'Cây (ki)', NULL, NULL, 7, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(260, 9, 'ほん', 'Sách (hon)', NULL, NULL, 8, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(261, 9, 'がっこう', 'Trường học (gakkou)', NULL, NULL, 9, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(262, 9, 'せんせい', 'Giáo viên (sensei)', NULL, NULL, 10, '2026-12-04 13:25:52', '2026-12-04 13:25:52'),
(263, 11, '案内', 'あんない — hướng dẫn; chỉ dẫn', NULL, NULL, 1, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(264, 11, '安全', 'あんぜん — an toàn', NULL, NULL, 2, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(265, 11, '必要', 'ひつよう — cần thiết', NULL, NULL, 3, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(266, 11, '用意', 'ようい — chuẩn bị', NULL, NULL, 4, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(267, 11, '連絡', 'れんらく — liên lạc', NULL, NULL, 5, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(268, 11, '予定', 'よてい — dự định; lịch trình', NULL, NULL, 6, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(269, 11, '経験', 'けいけん — kinh nghiệm; trải nghiệm', NULL, NULL, 7, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(270, 11, '説明', 'せつめい — giải thích', NULL, NULL, 8, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(271, 11, '招待', 'しょうたい — mời', NULL, NULL, 9, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(272, 11, '相談', 'そうだん — bàn bạc; trao đổi', NULL, NULL, 10, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(273, 11, '運転', 'うんてん — lái xe; vận hành', NULL, NULL, 11, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(274, 11, '特別', 'とくべつ — đặc biệt', NULL, NULL, 12, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(275, 11, '苦手', 'にがて — kém; không giỏi; không thích', NULL, NULL, 13, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(276, 11, '残念', 'ざんねん — đáng tiếc', NULL, NULL, 14, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(277, 11, '間に合う', 'まにあう — kịp giờ', NULL, NULL, 15, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(278, 11, '片付ける', 'かたづける — dọn dẹp; sắp xếp', NULL, NULL, 16, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(279, 12, '影響', 'えいきょう — ảnh hưởng', NULL, NULL, 1, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(280, 12, '確認', 'かくにん — xác nhận; kiểm tra', NULL, NULL, 2, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(281, 12, '結果', 'けっか — kết quả', NULL, NULL, 3, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(282, 12, '原因', 'げんいん — nguyên nhân', NULL, NULL, 4, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(283, 12, '関係', 'かんけい — quan hệ; liên quan', NULL, NULL, 5, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(284, 12, '機会', 'きかい — cơ hội; dịp', NULL, NULL, 6, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(285, 12, '基本', 'きほん — cơ bản; nền tảng', NULL, NULL, 7, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(286, 12, '教育', 'きょういく — giáo dục', NULL, NULL, 8, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(287, 12, '協力', 'きょうりょく — hợp tác; giúp đỡ', NULL, NULL, 9, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(288, 12, '競争', 'きょうそう — cạnh tranh', NULL, NULL, 10, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(289, 12, '国際', 'こくさい — quốc tế', NULL, NULL, 11, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(290, 12, '最近', 'さいきん — gần đây', NULL, NULL, 12, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(291, 12, '自然', 'しぜん — tự nhiên; thiên nhiên', NULL, NULL, 13, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(292, 12, '社会', 'しゃかい — xã hội', NULL, NULL, 14, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(293, 12, '十分', 'じゅうぶん — đầy đủ; đủ', NULL, NULL, 15, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(294, 12, '進歩', 'しんぽ — tiến bộ', NULL, NULL, 16, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(295, 13, '維持', 'いじ — duy trì; giữ gìn', NULL, NULL, 1, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(296, 13, '応援', 'おうえん — cổ vũ; hỗ trợ', NULL, NULL, 2, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(297, 13, '改善', 'かいぜん — cải thiện', NULL, NULL, 3, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(298, 13, '拡大', 'かくだい — mở rộng', NULL, NULL, 4, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(299, 13, '活躍', 'かつやく — hoạt động tích cực; thành công', NULL, NULL, 5, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(300, 13, '観察', 'かんさつ — quan sát', NULL, NULL, 6, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(301, 13, '管理', 'かんり — quản lý', NULL, NULL, 7, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(302, 13, '共通', 'きょうつう — chung; điểm chung', NULL, NULL, 8, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(303, 13, '許可', 'きょか — cho phép; giấy phép', NULL, NULL, 9, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(304, 13, '現象', 'げんしょう — hiện tượng', NULL, NULL, 10, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(305, 13, '貢献', 'こうけん — đóng góp', NULL, NULL, 11, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(306, 13, '傾向', 'けいこう — khuynh hướng; xu hướng', NULL, NULL, 12, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(307, 13, '減少', 'げんしょう — giảm sút', NULL, NULL, 13, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(308, 13, '主張', 'しゅちょう — chủ trương; khẳng định', NULL, NULL, 14, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(309, 13, '状況', 'じょうきょう — tình hình; trạng thái', NULL, NULL, 15, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(310, 13, '責任', 'せきにん — trách nhiệm', NULL, NULL, 16, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(311, 14, '曖昧', 'あいまい — mơ hồ; không rõ ràng', NULL, NULL, 1, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(312, 14, '圧倒', 'あっとう — áp đảo; lấn át', NULL, NULL, 2, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(313, 14, '意図', 'いと — ý định; dụng ý', NULL, NULL, 3, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(314, 14, '円滑', 'えんかつ — suôn sẻ; trôi chảy', NULL, NULL, 4, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(315, 14, '脅かす', 'おびやかす — đe dọa; uy hiếp', NULL, NULL, 5, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(316, 14, '介入', 'かいにゅう — can thiệp', NULL, NULL, 6, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(317, 14, '格差', 'かくさ — chênh lệch; khoảng cách', NULL, NULL, 7, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(318, 14, '懸念', 'けねん — lo ngại; quan ngại', NULL, NULL, 8, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(319, 14, '趣旨', 'しゅし — mục đích; chủ旨', NULL, NULL, 9, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(320, 14, '促進', 'そくしん — thúc đẩy; xúc tiến', NULL, NULL, 10, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(321, 14, '妥協', 'だきょう — thỏa hiệp', NULL, NULL, 11, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(322, 14, '抽象', 'ちゅうしょう — trừu tượng', NULL, NULL, 12, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(323, 14, '徹底', 'てってい — triệt để; toàn diện', NULL, NULL, 13, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(324, 14, '伴う', 'ともなう — đi kèm; kéo theo', NULL, NULL, 14, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(325, 14, '把握', 'はあく — nắm bắt; hiểu rõ', NULL, NULL, 15, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(326, 14, '踏まえる', 'ふまえる — căn cứ vào; dựa trên', NULL, NULL, 16, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(327, 15, '経験', 'Kinh nghiệm', NULL, NULL, 1, '2026-12-11 20:29:56', '2026-12-11 20:29:56'),
(328, 15, '必要', 'Cần thiết', NULL, NULL, 2, '2026-12-11 20:29:56', '2026-12-11 20:29:56'),
(329, 15, '準備', 'Chuẩn bị', NULL, NULL, 3, '2026-12-11 20:29:56', '2026-12-11 20:29:56'),
(330, 15, '連絡', 'Liên lạc', NULL, NULL, 4, '2026-12-11 20:29:56', '2026-12-11 20:29:56'),
(331, 15, '安全', 'An toàn', NULL, NULL, 5, '2026-12-11 20:29:56', '2026-12-11 20:29:56');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `flashcard_decks`
--

CREATE TABLE `flashcard_decks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `folder_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `jlpt_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `visibility` varchar(20) NOT NULL DEFAULT 'private',
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `flashcard_decks`
--

INSERT INTO `flashcard_decks` (`id`, `user_id`, `folder_id`, `title`, `description`, `jlpt_level_id`, `visibility`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, '50 Từ vựng N5 cơ bản nhất', 'Bộ thẻ từ vựng chuẩn do hệ thống phát hành', 1, 'public', 'active', NULL, '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(2, 3, NULL, 'n', 'n', NULL, 'private', 'active', NULL, '2026-11-04 22:47:29', '2026-11-04 22:47:29'),
(3, NULL, NULL, 'N5 - Phần 1', 'Từ vựng N5 mục 1-50, theo thứ tự tài liệu tổng hợp.', 1, 'public', 'active', NULL, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(4, NULL, NULL, 'N5 - Phần 2', 'Từ vựng N5 mục 51-100, theo thứ tự tài liệu tổng hợp.', 1, 'public', 'active', NULL, '2026-12-03 18:47:04', '2026-12-03 18:47:04'),
(5, NULL, NULL, 'N5 - Phần 3', 'Từ vựng N5 mục 101-150, theo thứ tự tài liệu tổng hợp.', 1, 'public', 'active', NULL, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(6, NULL, NULL, 'N5 - Phần 4', 'Từ vựng N5 mục 151-200, theo thứ tự tài liệu tổng hợp.', 1, 'public', 'active', NULL, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(7, NULL, NULL, 'N5 - Phần 5', 'Từ vựng N5 mục 201-250, theo thứ tự tài liệu tổng hợp.', 1, 'public', 'active', NULL, '2026-12-03 18:47:05', '2026-12-03 18:47:05'),
(8, 4, NULL, 'Nhu', 'N5', NULL, 'private', 'archived', NULL, '2026-12-03 18:50:19', '2026-12-11 20:13:48'),
(9, 4, 1, 'nhu2', NULL, 2, 'public', 'active', NULL, '2026-12-04 13:25:52', '2026-12-11 20:14:41'),
(10, NULL, NULL, 'N5', NULL, 1, 'public', 'active', 1, '2026-12-11 18:52:57', '2026-12-11 18:52:57'),
(11, NULL, NULL, 'JLPT N4 - Từ vựng cốt lõi', 'Bộ từ vựng ôn tập JLPT N4.', 2, 'public', 'active', NULL, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(12, NULL, NULL, 'JLPT N3 - Từ vựng cốt lõi', 'Bộ từ vựng ôn tập JLPT N3.', 3, 'public', 'active', NULL, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(13, NULL, NULL, 'JLPT N2 - Từ vựng cốt lõi', 'Bộ từ vựng ôn tập JLPT N2.', 4, 'public', 'active', NULL, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(14, NULL, NULL, 'JLPT N1 - Từ vựng cốt lõi', 'Bộ từ vựng ôn tập JLPT N1.', 5, 'public', 'active', NULL, '2026-12-11 20:23:33', '2026-12-11 20:23:33'),
(15, 4, NULL, 'N2 Cơ bản', NULL, 4, 'private', 'active', NULL, '2026-12-11 20:29:56', '2026-12-11 20:29:56');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `flashcard_folders`
--

CREATE TABLE `flashcard_folders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `jlpt_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `visibility` varchar(20) NOT NULL DEFAULT 'private',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `flashcard_folders`
--

INSERT INTO `flashcard_folders` (`id`, `user_id`, `title`, `description`, `jlpt_level_id`, `visibility`, `created_at`, `updated_at`) VALUES
(1, 4, 'N5- 100', NULL, NULL, 'private', '2026-12-11 20:13:30', '2026-12-11 20:13:30');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `flashcard_import_batches`
--

CREATE TABLE `flashcard_import_batches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `deck_id` bigint(20) UNSIGNED NOT NULL,
  `imported_by` bigint(20) UNSIGNED DEFAULT NULL,
  `source_name` varchar(255) DEFAULT NULL,
  `total_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `success_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `failed_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `error_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`error_details`)),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `flashcard_reviews`
--

CREATE TABLE `flashcard_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `flashcard_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `reviewed_at` datetime NOT NULL DEFAULT current_timestamp(),
  `next_review_at` datetime DEFAULT NULL,
  `interval_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `ease_factor` decimal(4,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `flashcard_reviews`
--

INSERT INTO `flashcard_reviews` (`id`, `user_id`, `flashcard_id`, `rating`, `reviewed_at`, `next_review_at`, `interval_days`, `ease_factor`) VALUES
(1, 3, 1, 2, '2026-11-04 22:17:54', '2026-11-05 22:17:54', 1, 2.35),
(2, 3, 2, 3, '2026-11-04 23:05:47', '2026-11-05 23:05:47', 1, 2.50),
(3, 4, 1, 1, '2026-12-03 19:03:35', '2026-12-03 19:03:35', 0, 2.30),
(4, 4, 3, 1, '2026-12-03 19:03:56', '2026-12-03 19:03:56', 0, 2.30),
(5, 4, 4, 1, '2026-12-03 19:07:45', '2026-12-03 19:07:45', 0, 2.30),
(6, 4, 6, 2, '2026-12-03 19:07:58', '2026-12-04 19:07:58', 1, 2.35),
(7, 4, 7, 2, '2026-12-03 19:08:40', '2026-12-04 19:08:40', 1, 2.35),
(8, 4, 2, 3, '2026-12-03 20:11:59', '2026-12-04 20:11:59', 1, 2.50),
(9, 4, 3, 1, '2026-12-04 10:11:43', '2026-12-04 10:11:43', 0, 2.10),
(10, 4, 4, 2, '2026-12-04 10:11:44', '2026-12-05 10:11:44', 1, 2.15),
(11, 4, 3, 1, '2026-12-04 10:19:12', '2026-12-04 10:19:12', 0, 1.90),
(12, 4, 3, 3, '2026-12-04 10:19:20', '2026-12-05 10:19:20', 1, 1.90),
(13, 4, 253, 1, '2026-12-04 15:38:12', '2026-12-04 15:38:12', 0, 2.30),
(14, 4, 254, 2, '2026-12-04 15:38:15', '2026-12-05 15:38:15', 1, 2.35),
(15, 4, 255, 1, '2026-12-04 15:38:16', '2026-12-04 15:38:16', 0, 2.30),
(16, 4, 256, 2, '2026-12-04 15:38:18', '2026-12-05 15:38:18', 1, 2.35),
(17, 4, 257, 3, '2026-12-04 15:38:20', '2026-12-05 15:38:20', 1, 2.50),
(18, 4, 258, 1, '2026-12-04 15:38:21', '2026-12-04 15:38:21', 0, 2.30),
(19, 4, 259, 3, '2026-12-04 15:38:23', '2026-12-05 15:38:23', 1, 2.50),
(20, 4, 260, 2, '2026-12-04 15:38:25', '2026-12-05 15:38:25', 1, 2.35),
(21, 4, 261, 3, '2026-12-04 15:38:28', '2026-12-05 15:38:28', 1, 2.50),
(22, 4, 262, 1, '2026-12-04 15:38:30', '2026-12-04 15:38:30', 0, 2.30),
(23, 4, 253, 2, '2026-12-04 15:38:48', '2026-12-05 15:38:48', 1, 2.15),
(24, 4, 255, 1, '2026-12-04 15:38:50', '2026-12-04 15:38:50', 0, 2.10),
(25, 4, 258, 1, '2026-12-04 15:38:52', '2026-12-04 15:38:52', 0, 2.10),
(26, 4, 262, 1, '2026-12-04 15:38:54', '2026-12-04 15:38:54', 0, 2.10),
(27, 4, 295, 3, '2026-12-11 20:24:59', '2026-12-12 20:24:59', 1, 2.50);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `goals`
--

CREATE TABLE `goals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `goal_type` varchar(30) NOT NULL,
  `target_value` int(10) UNSIGNED NOT NULL,
  `period_type` varchar(20) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `grammar_points`
--

CREATE TABLE `grammar_points` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `pattern` varchar(255) DEFAULT NULL,
  `explanation_vi` mediumtext NOT NULL,
  `example_ja` text DEFAULT NULL,
  `example_vi` text DEFAULT NULL,
  `jlpt_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `grammar_points`
--

INSERT INTO `grammar_points` (`id`, `title`, `pattern`, `explanation_vi`, `example_ja`, `example_vi`, `jlpt_level_id`, `created_at`) VALUES
(1, 'Câu khẳng định', 'N1 は N2 です', 'Dùng để biểu thị N1 là N2. は đọc là wa.', 'わたしはがくせいです。', 'Tôi là học sinh.', 1, '2026-10-30 12:39:44');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `kanji`
--

CREATE TABLE `kanji` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `character_kanji` varchar(10) NOT NULL,
  `onyomi` varchar(255) DEFAULT NULL,
  `kunyomi` varchar(255) DEFAULT NULL,
  `meaning_vi` varchar(500) NOT NULL,
  `stroke_count` tinyint(3) UNSIGNED DEFAULT NULL,
  `jlpt_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `kanji`
--

INSERT INTO `kanji` (`id`, `character_kanji`, `onyomi`, `kunyomi`, `meaning_vi`, `stroke_count`, `jlpt_level_id`, `created_at`) VALUES
(1, '日', 'NICHI, JITSU', 'hi, -bi, -ka', 'Ngày, mặt trời, Nhật Bản', 4, 1, '2026-10-30 12:39:44'),
(2, '本', 'HON', 'moto', 'Sách, nguồn gốc', 5, 1, '2026-10-30 12:39:44');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lessons`
--

CREATE TABLE `lessons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `description` text DEFAULT NULL,
  `lesson_type` varchar(30) NOT NULL,
  `duration_seconds` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` int(10) UNSIGNED NOT NULL,
  `is_preview` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `published_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `lessons`
--

INSERT INTO `lessons` (`id`, `chapter_id`, `title`, `slug`, `description`, `lesson_type`, `duration_seconds`, `sort_order`, `is_preview`, `status`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Bài 1: Làm quen với Hiragana (A, I, U, E, O)', 'bai-1-hiragana-hang-a', NULL, 'mixed', 600, 1, 0, 'published', '2026-10-30 12:39:44', '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(2, 2, 'Bài 2: Mẫu câu ~ wa ~ desu', 'bai-2-mau-cau-khang-dinh', NULL, 'mixed', 900, 1, 0, 'published', '2026-10-30 12:39:44', '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(3, 3, 'Ôn tập N5 - bài 1', 'on-tap-n5-1', NULL, 'mixed', 300, 1, 0, 'published', '2026-11-10 23:56:15', '2026-11-10 23:56:15', '2026-11-10 23:56:15'),
(4, 4, 'N4 - bài 1', 'n4-bai-1', NULL, 'mixed', 300, 1, 0, 'published', '2026-11-10 23:56:15', '2026-11-10 23:56:15', '2026-11-10 23:56:15'),
(5, 5, 'Bài 1', '5-dieu-can-lam-sau-thi-jlpt-de-vua-duoc-nghi-ngoi-ma-van-khong-quen-kien-thuc-6405', NULL, 'video', 600, 1, 1, 'published', '2026-11-18 23:08:46', '2026-11-18 23:08:46', '2026-11-18 23:08:46'),
(6, 14, 'Bài 05: Luyện tập tổng hợp N1', 'n1-bai-05-luyen-tap', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(7, 14, 'Bài 04: Nghe hiểu chủ đề chuyên môn', 'n1-bai-04-nghe-hieu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(8, 14, 'Bài 03: Đọc hiểu văn bản chuyên sâu', 'n1-bai-03-doc-hieu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(9, 14, 'Bài 02: Thành ngữ và cách dùng tinh tế', 'n1-bai-02-thanh-ngu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(10, 14, 'Bài 01: Ngữ pháp và từ vựng cao cấp N1', 'n1-bai-01-ngu-phap', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 1, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(11, 13, 'Bài 05: Luyện tập tổng hợp N2', 'n2-bai-05-luyen-tap', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(12, 13, 'Bài 04: Nghe hiểu nội dung dài', 'n2-bai-04-nghe-hieu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(13, 13, 'Bài 03: Đọc hiểu văn bản thông tin', 'n2-bai-03-doc-hieu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(14, 13, 'Bài 02: Từ vựng và sắc thái biểu đạt', 'n2-bai-02-tu-vung', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(15, 13, 'Bài 01: Ngữ pháp nâng cao N2', 'n2-bai-01-ngu-phap', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 1, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(16, 12, 'Bài 05: Luyện tập tổng hợp N3', 'n3-bai-05-luyen-tap', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(17, 12, 'Bài 04: Nghe hiểu hội thoại', 'n3-bai-04-nghe-hieu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(18, 12, 'Bài 03: Đọc hiểu đoạn văn', 'n3-bai-03-doc-hieu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(19, 12, 'Bài 02: Từ vựng theo ngữ cảnh', 'n3-bai-02-tu-vung', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(20, 12, 'Bài 01: Ngữ pháp và diễn đạt trung cấp', 'n3-bai-01-ngu-phap', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 1, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(21, 11, 'Bài 05: Đọc và nghe hiểu N4', 'n4-bai-05-doc-nghe', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(22, 11, 'Bài 04: Hội thoại trong đời sống', 'n4-bai-04-hoi-thoai', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(23, 11, 'Bài 03: Kể chuyện ở quá khứ', 'n4-bai-03-qua-khu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(24, 11, 'Bài 02: Động từ và diễn đạt kế hoạch', 'n4-bai-02-dong-tu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(25, 11, 'Bài 01: Ôn tập và mở rộng ngữ pháp N4', 'n4-bai-01-ngu-phap', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 1, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(26, 6, 'Bài 05: Quốc gia, nghề nghiệp và ngôn ngữ', 'n5-bai-05-quoc-gia-nghe-nghiep', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(27, 6, 'Bài 04: Đại từ và câu giới thiệu', 'n5-bai-04-dai-tu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(28, 6, 'Bài 03: Chào hỏi và giới thiệu bản thân', 'n5-bai-03-chao-hoi', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(29, 6, 'Bài 02: Katakana và từ mượn', 'n5-bai-02-katakana', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(30, 6, 'Bài 01: Phát âm và bảng chữ cái Hiragana', 'n5-bai-01-hiragana', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 1, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(31, 7, 'Bài 10: Ăn uống và gọi món', 'n5-bai-10-an-uong', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(32, 7, 'Bài 09: Gia đình và miêu tả người', 'n5-bai-09-gia-dinh', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(33, 7, 'Bài 08: Hoạt động thường ngày', 'n5-bai-08-hoat-dong', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(34, 7, 'Bài 07: Thời gian và lịch hằng ngày', 'n5-bai-07-thoi-gian', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(35, 7, 'Bài 06: Đồ vật và cách hỏi giá', 'n5-bai-06-do-vat-gia-ca', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(36, 8, 'Bài 15: Mua sắm và số lượng', 'n5-bai-15-mua-sam', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(37, 8, 'Bài 14: Mời, rủ và hẹn gặp', 'n5-bai-14-loi-moi', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(38, 8, 'Bài 13: Sở thích và khả năng', 'n5-bai-13-so-thich', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(39, 8, 'Bài 12: Phương tiện và cách di chuyển', 'n5-bai-12-phuong-tien', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(40, 8, 'Bài 11: Địa điểm và phương hướng', 'n5-bai-11-dia-diem', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(41, 9, 'Bài 20: So sánh và lựa chọn', 'n5-bai-20-so-sanh', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(42, 9, 'Bài 19: Tính từ và miêu tả sự vật', 'n5-bai-19-tinh-tu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(43, 9, 'Bài 18: Mong muốn và dự định', 'n5-bai-18-mong-muon', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(44, 9, 'Bài 17: Xin phép và nhờ vả', 'n5-bai-17-xin-phep', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(45, 9, 'Bài 16: Động từ thể ます và lịch trình', 'n5-bai-16-dong-tu-masu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(46, 10, 'Bài 25: Tổng ôn và luyện đề JLPT N5', 'n5-bai-25-tong-on', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 5, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(47, 10, 'Bài 24: Đọc hiểu và nghe hiểu cơ bản', 'n5-bai-24-doc-nghe', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 4, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(48, 10, 'Bài 23: Lý do, ý kiến và cảm nhận', 'n5-bai-23-ly-do-y-kien', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 3, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(49, 10, 'Bài 22: Thể て và các cách sử dụng', 'n5-bai-22-the-te', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 2, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30'),
(50, 10, 'Bài 21: Thể quá khứ và kể trải nghiệm', 'n5-bai-21-qua-khu', 'Bài mẫu — thêm video YouTube trong Quản trị > Khóa học > Nội dung bài học.', 'video', 0, 1, 0, 'published', '2026-12-04 15:55:30', '2026-12-04 15:45:20', '2026-12-04 15:55:30');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lesson_grammar`
--

CREATE TABLE `lesson_grammar` (
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `grammar_id` bigint(20) UNSIGNED NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `lesson_grammar`
--

INSERT INTO `lesson_grammar` (`lesson_id`, `grammar_id`, `sort_order`) VALUES
(2, 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lesson_kanji`
--

CREATE TABLE `lesson_kanji` (
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `kanji_id` bigint(20) UNSIGNED NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `lesson_kanji`
--

INSERT INTO `lesson_kanji` (`lesson_id`, `kanji_id`, `sort_order`) VALUES
(2, 1, 1),
(2, 2, 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lesson_progress`
--

CREATE TABLE `lesson_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'not_started',
  `progress_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `last_position_seconds` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `lesson_progress`
--

INSERT INTO `lesson_progress` (`id`, `user_id`, `lesson_id`, `status`, `progress_percent`, `last_position_seconds`, `started_at`, `completed_at`, `updated_at`) VALUES
(1, 4, 1, 'completed', 100.00, 378, '2026-12-03 17:32:32', '2026-12-04 15:07:10', '2026-12-11 21:06:18'),
(33, 5, 10, 'in_progress', 0.00, 30, '2026-12-11 20:43:01', NULL, '2026-12-11 20:43:23');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lesson_vocabulary`
--

CREATE TABLE `lesson_vocabulary` (
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `vocabulary_id` bigint(20) UNSIGNED NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `lesson_vocabulary`
--

INSERT INTO `lesson_vocabulary` (`lesson_id`, `vocabulary_id`, `sort_order`) VALUES
(2, 1, 1),
(2, 2, 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `levels`
--

CREATE TABLE `levels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `sort_order` smallint(5) UNSIGNED NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `levels`
--

INSERT INTO `levels` (`id`, `code`, `name`, `sort_order`, `description`) VALUES
(1, 'N5', 'JLPT N5 - Sơ cấp 1', 1, 'Trình độ căn bản nhất, bảng chữ cái và giao tiếp cơ bản'),
(2, 'N4', 'JLPT N4 - Sơ cấp 2', 2, 'Trình độ sơ cấp nâng cao'),
(3, 'N3', 'JLPT N3 - Trung cấp', 3, 'Cầu nối giữa sơ cấp và cao cấp'),
(4, 'N2', 'JLPT N2 - Thượng cấp', 4, 'Trình độ sử dụng trong công việc hàng ngày'),
(5, 'N1', 'JLPT N1 - Cao cấp', 5, 'Trình độ cao nhất, giao tiếp phức tạp và chuyên ngành');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `identifier` varchar(255) NOT NULL,
  `ip_address` varbinary(16) DEFAULT NULL,
  `success` tinyint(1) NOT NULL,
  `attempted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `user_id`, `identifier`, `ip_address`, `success`, `attempted_at`, `expires_at`) VALUES
(4, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-02 16:01:06', NULL),
(5, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-02 16:01:14', NULL),
(6, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-02 16:01:44', NULL),
(7, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-02 16:01:55', NULL),
(8, NULL, 'thachlam', 0x00000000000000000000000000000001, 0, '2026-12-02 16:02:04', NULL),
(9, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-02 16:03:15', NULL),
(10, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-11 18:50:06', NULL),
(13, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-11 21:18:43', NULL),
(14, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-11 21:18:51', NULL),
(15, 3, 'lamnhu1095@gmail.com', 0x00000000000000000000000000000001, 0, '2026-12-11 21:20:00', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `materials`
--

CREATE TABLE `materials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` bigint(20) UNSIGNED NOT NULL,
  `material_type` varchar(30) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content_text` mediumtext DEFAULT NULL,
  `media_url` varchar(1000) DEFAULT NULL,
  `thumbnail_url` varchar(1000) DEFAULT NULL,
  `duration_seconds` int(10) UNSIGNED DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `materials`
--

INSERT INTO `materials` (`id`, `lesson_id`, `material_type`, `title`, `content_text`, `media_url`, `thumbnail_url`, `duration_seconds`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 1, 'video', 'Video bài học N5', NULL, 'https://www.youtube.com/watch?v=qnhIxmY2yvU', NULL, NULL, 1, '2026-10-30 12:39:44', '2026-12-11 20:42:36'),
(2, 1, 'text', 'Bảng quy tắc viết nét chuẩn', '<p>Chú ý nét bút từ trái qua phải, từ trên xuống dưới...</p>', NULL, NULL, NULL, 2, '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(3, 1, 'transcript', 'Transcript bài 1', 'あ (a) い (i) う (u) え (e) お (o)', NULL, NULL, NULL, 3, '2026-11-10 23:56:15', '2026-11-10 23:56:15'),
(4, 2, 'document', 'Phiếu bài tập bài 2', NULL, 'https://example.com/files/bai2.pdf', NULL, NULL, 1, '2026-11-10 23:56:15', '2026-11-10 23:56:15'),
(5, 5, 'video', 'Video bài giảng: Bài 1', NULL, 'https://youtu.be/CW_piUZm4d0?si=iAgGvtCZ6EmOjUgL', '/media/thumbnail/01982f834d3fd828f52d2bb3f751a9d7.webp', NULL, 1, '2026-11-18 23:08:46', '2026-11-18 23:08:46'),
(6, 10, 'video', 'Video bài học N1', NULL, 'https://www.youtube.com/watch?v=6HUQ-mz92Oc', NULL, NULL, 1, '2026-12-11 20:42:36', '2026-12-11 20:42:36');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `questions`
--

CREATE TABLE `questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `section_id` bigint(20) UNSIGNED DEFAULT NULL,
  `question_type` varchar(30) NOT NULL,
  `content` mediumtext NOT NULL,
  `audio_url` varchar(1000) DEFAULT NULL,
  `image_url` varchar(1000) DEFAULT NULL,
  `explanation` mediumtext DEFAULT NULL,
  `points` decimal(7,2) NOT NULL DEFAULT 1.00,
  `sort_order` int(10) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `questions`
--

INSERT INTO `questions` (`id`, `quiz_id`, `section_id`, `question_type`, `content`, `audio_url`, `image_url`, `explanation`, `points`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'single_choice', 'Điền trợ từ thích hợp: わたし (___) 田中 です。', NULL, NULL, NULL, 5.00, 1, '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(2, 1, NULL, 'single_choice', 'Từ \"せんせい\" có nghĩa là gì?', NULL, NULL, NULL, 5.00, 2, '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(3, 2, NULL, 'single_choice', 'Sau khi xem video bài giảng \'Bài 1: Làm quen với Hiragana (A, I, U, E, O)\', ý nghĩa hoặc kiến thức trọng tâm bài học hướng tới là gì?', NULL, NULL, 'Kiến thức trong video là nền tảng quan trọng giúp bạn nắm vững phát âm, từ vựng và cấu trúc câu tiếng Nhật.', 5.00, 1, '2026-11-13 12:03:11', '2026-11-13 12:03:11'),
(4, 2, NULL, 'single_choice', 'Phương pháp học hiệu quả nhất sau khi xem xong video bài giảng là gì?', NULL, NULL, 'Ôn luyện lặp lại ngắt quãng (Spaced Repetition) và làm bài tập ngay sau khi học giúp ghi nhớ sâu hơn 80%.', 5.00, 2, '2026-11-13 12:03:11', '2026-11-13 12:03:11');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `quiz_type` varchar(30) NOT NULL,
  `jlpt_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `exam_period` date DEFAULT NULL,
  `time_limit_seconds` int(10) UNSIGNED DEFAULT NULL,
  `passing_score` decimal(5,2) DEFAULT NULL,
  `max_attempts` smallint(5) UNSIGNED DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `show_answer_mode` varchar(20) NOT NULL DEFAULT 'after_submit',
  `shuffle_questions` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `quizzes`
--

INSERT INTO `quizzes` (`id`, `lesson_id`, `title`, `description`, `quiz_type`, `jlpt_level_id`, `exam_period`, `time_limit_seconds`, `passing_score`, `max_attempts`, `sort_order`, `show_answer_mode`, `shuffle_questions`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 2, 'Kiểm tra nhanh bài 2', NULL, 'lesson', 1, NULL, 300, 80.00, NULL, 0, 'after_submit', 0, 'published', NULL, '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(2, 1, 'Bài 1', NULL, 'lesson', NULL, NULL, NULL, NULL, NULL, 0, 'after_submit', 0, 'draft', NULL, '2026-11-09 21:54:59', '2026-11-09 21:54:59'),
(3, NULL, 'nn', NULL, 'practice', 1, NULL, 50, 100.00, 1, 1, 'immediate', 1, 'draft', NULL, '2026-11-09 22:54:32', '2026-11-09 22:54:32');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_attempts`
--

CREATE TABLE `quiz_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `attempt_no` int(10) UNSIGNED NOT NULL,
  `score` decimal(7,2) DEFAULT NULL,
  `total_points` decimal(7,2) NOT NULL,
  `correct_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL,
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `submitted_at` datetime DEFAULT NULL,
  `duration_seconds` int(10) UNSIGNED DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `quiz_attempts`
--

INSERT INTO `quiz_attempts` (`id`, `user_id`, `quiz_id`, `attempt_no`, `score`, `total_points`, `correct_count`, `status`, `started_at`, `submitted_at`, `duration_seconds`) VALUES
(1, 4, 2, 1, 0.00, 10.00, 0, 'failed', '2026-12-11 20:31:50', '2026-12-11 20:31:50', 60);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_attempt_answers`
--

CREATE TABLE `quiz_attempt_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `selected_answer_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`selected_answer_ids`)),
  `text_answer` text DEFAULT NULL,
  `is_correct` tinyint(1) DEFAULT NULL,
  `points_awarded` decimal(7,2) NOT NULL DEFAULT 0.00,
  `answered_at` datetime DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_attempt_sections`
--

CREATE TABLE `quiz_attempt_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `section_id` bigint(20) UNSIGNED NOT NULL,
  `score` decimal(7,2) NOT NULL DEFAULT 0.00,
  `total_points` decimal(7,2) NOT NULL DEFAULT 0.00,
  `correct_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `passed` tinyint(1) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_sections`
--

CREATE TABLE `quiz_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `section_type` varchar(30) NOT NULL DEFAULT 'other',
  `time_limit_seconds` int(10) UNSIGNED DEFAULT NULL,
  `max_score` decimal(7,2) DEFAULT NULL,
  `passing_score` decimal(7,2) DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `rewards`
--

CREATE TABLE `rewards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `coin_cost` bigint(20) UNSIGNED NOT NULL,
  `reward_type` varchar(30) NOT NULL,
  `stock_quantity` int(10) UNSIGNED DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `rewards`
--

INSERT INTO `rewards` (`id`, `title`, `description`, `coin_cost`, `reward_type`, `stock_quantity`, `status`, `starts_at`, `ends_at`, `created_at`, `updated_at`) VALUES
(1, 'Voucher giảm 50.000đ khóa N4', 'Áp dụng cho mọi học viên mua khóa học tiếp theo', 200, 'coupon', 100, 'active', NULL, NULL, '2026-10-30 12:39:44', '2026-10-30 12:39:44'),
(2, 'Avatar Khung Vàng Giới Hạn', 'Trang trí hồ sơ cá nhân đặc biệt', 500, 'avatar_frame', NULL, 'active', NULL, NULL, '2026-10-30 12:39:44', '2026-10-30 12:39:44');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `reward_redemptions`
--

CREATE TABLE `reward_redemptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `reward_id` bigint(20) UNSIGNED NOT NULL,
  `coin_cost` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(20) NOT NULL,
  `redemption_code` varchar(100) DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT current_timestamp(),
  `processed_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'admin', 'Quản trị viên toàn quyền hệ thống', '2026-10-30 12:37:30'),
(2, 'user', 'Học viên thông thường', '2026-10-30 12:37:30');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `study_logs`
--

CREATE TABLE `study_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` bigint(20) UNSIGNED DEFAULT NULL,
  `activity_type` varchar(30) NOT NULL,
  `duration_seconds` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `logged_at` datetime NOT NULL DEFAULT current_timestamp(),
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `study_logs`
--

INSERT INTO `study_logs` (`id`, `user_id`, `lesson_id`, `activity_type`, `duration_seconds`, `logged_at`, `metadata`) VALUES
(1, 3, 1, 'lesson_view', 0, '2026-11-04 21:36:05', NULL),
(2, 3, 1, 'lesson_view', 0, '2026-11-04 22:17:27', NULL),
(3, 3, 1, 'lesson_view', 0, '2026-11-05 09:25:09', NULL),
(4, 3, 1, 'lesson_view', 0, '2026-11-07 11:15:26', NULL),
(5, 3, 1, 'lesson_view', 0, '2026-11-07 12:56:21', NULL),
(6, 4, 1, 'lesson_view', 0, '2026-12-02 17:18:47', NULL),
(7, 4, 1, 'lesson_view', 0, '2026-12-03 17:20:24', NULL),
(8, 4, 2, 'lesson_view', 0, '2026-12-03 17:23:55', NULL),
(9, 4, 1, 'lesson_view', 0, '2026-12-03 17:32:13', NULL),
(10, 4, 1, 'lesson_view', 0, '2026-12-03 17:46:41', NULL),
(11, 4, 1, 'lesson_view', 0, '2026-12-04 10:36:06', NULL),
(12, 4, 1, 'lesson_view', 0, '2026-12-04 15:06:59', NULL),
(13, 4, 2, 'lesson_view', 0, '2026-12-04 15:07:20', NULL),
(14, 4, 30, 'lesson_view', 0, '2026-12-04 15:57:29', NULL),
(15, 4, 1, 'lesson_view', 0, '2026-12-04 15:58:47', NULL),
(16, 4, 1, 'lesson_view', 0, '2026-12-11 20:09:11', NULL),
(17, 4, 10, 'lesson_view', 0, '2026-12-11 20:30:43', NULL),
(18, 4, 1, 'lesson_view', 0, '2026-12-11 20:31:03', NULL),
(19, 4, 30, 'lesson_view', 0, '2026-12-11 20:36:18', NULL),
(20, 4, 29, 'lesson_view', 0, '2026-12-11 20:37:07', NULL),
(21, 4, 35, 'lesson_view', 0, '2026-12-11 20:37:45', NULL),
(22, 5, 10, 'lesson_view', 0, '2026-12-11 20:42:49', NULL),
(23, 4, 35, 'lesson_view', 0, '2026-12-11 21:04:15', NULL),
(24, 4, 30, 'lesson_view', 0, '2026-12-11 21:04:20', NULL),
(25, 4, 1, 'lesson_view', 0, '2026-12-11 21:04:34', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `full_name` varchar(100) NOT NULL,
  `gender` enum('male','female') DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `avatar_path` varchar(500) DEFAULT NULL,
  `target_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `bio` varchar(500) DEFAULT NULL,
  `coin_balance` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `email_verified_at` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `role_id`, `username`, `full_name`, `gender`, `email`, `password_hash`, `avatar_path`, `target_level_id`, `date_of_birth`, `bio`, `coin_balance`, `status`, `email_verified_at`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin', 'Quản Trị Viên', NULL, 'admin@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, NULL, NULL, NULL, 1000, 'active', '2026-10-30 12:39:44', '2026-12-11 21:27:56', '2026-10-30 12:39:44', '2026-12-11 21:27:56'),
(2, 2, 'student', 'Học Viên Demo', NULL, 'student@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, NULL, NULL, NULL, 50, 'active', '2026-10-30 12:39:44', NULL, '2026-10-30 12:39:44', '2026-11-03 17:22:10'),
(3, 2, 'Nhuth_77', 'Phan Lam Như', 'male', 'lamnhu1095@gmail.com', '$2a$12$BeETeJR/7cY.NY2edjzn7uzdXlpLwG2p8S6qgXLNuZF/wZYg/m95G', '5b4a5d47f956a8757f645c3944e0d4bb.jpg', 1, NULL, NULL, 0, 'active', NULL, '2026-11-30 16:22:40', '2026-11-04 00:12:50', '2026-11-30 16:22:40'),
(4, 2, 'thienbaoo1095', 'Bao Thien', 'male', 'thienbaoo1095@gmail.com', '$2a$12$qdfHXNxK1rsA5vl07g6kduNuTMO2rFq32u2nURFraaqkcVexvJ.Nq', NULL, NULL, NULL, NULL, 15, 'active', NULL, '2026-12-11 21:20:12', '2026-11-11 00:14:57', '2026-12-11 21:20:12'),
(5, 2, 'LamChi', 'Lam Chi Phan', 'female', 'lamchi1095@gmail.com', '$2a$12$J5.DfSQ/YoG1FnLuqUDEfuLAjDGTzU6WXmc2EpQwhKWaLjMdxgNjO', NULL, NULL, NULL, NULL, 0, 'locked', NULL, '2026-12-11 20:41:52', '2026-12-11 20:41:48', '2026-12-11 21:16:49');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_badges`
--

CREATE TABLE `user_badges` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `badge_id` bigint(20) UNSIGNED NOT NULL,
  `earned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `progress_value` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_flashcard_favorites`
--

CREATE TABLE `user_flashcard_favorites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `folder_id` bigint(20) UNSIGNED DEFAULT NULL,
  `deck_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Đang đổ dữ liệu cho bảng `user_flashcard_favorites`
--

INSERT INTO `user_flashcard_favorites` (`id`, `user_id`, `folder_id`, `deck_id`, `created_at`) VALUES
(1, 4, NULL, 3, '2026-12-03 21:03:06'),
(2, 4, NULL, 13, '2026-12-11 20:24:40');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_flashcard_recent`
--

CREATE TABLE `user_flashcard_recent` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `deck_id` bigint(20) UNSIGNED NOT NULL,
  `last_viewed_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user_flashcard_recent`
--

INSERT INTO `user_flashcard_recent` (`user_id`, `deck_id`, `last_viewed_at`) VALUES
(4, 1, '2026-12-04 11:06:43'),
(4, 8, '2026-12-04 11:57:05'),
(4, 4, '2026-12-04 14:19:50'),
(4, 5, '2026-12-04 14:22:16'),
(4, 3, '2026-12-04 15:12:43'),
(4, 9, '2026-12-04 15:38:09'),
(4, 13, '2026-12-11 20:24:40'),
(4, 15, '2026-12-11 20:29:56');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_flashcard_states`
--

CREATE TABLE `user_flashcard_states` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `flashcard_id` bigint(20) UNSIGNED NOT NULL,
  `repetition_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `interval_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `ease_factor` decimal(4,2) NOT NULL DEFAULT 2.50,
  `next_review_at` datetime NOT NULL,
  `last_reviewed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user_flashcard_states`
--

INSERT INTO `user_flashcard_states` (`user_id`, `flashcard_id`, `repetition_count`, `interval_days`, `ease_factor`, `next_review_at`, `last_reviewed_at`) VALUES
(3, 1, 1, 1, 2.35, '2026-11-05 22:17:54', '2026-11-04 22:17:54'),
(3, 2, 1, 1, 2.50, '2026-11-05 23:05:47', '2026-11-04 23:05:47'),
(4, 1, 0, 0, 2.30, '2026-12-03 19:03:35', '2026-12-03 19:03:35'),
(4, 2, 1, 1, 2.50, '2026-12-04 20:11:59', '2026-12-03 20:11:59'),
(4, 3, 1, 1, 1.90, '2026-12-05 10:19:20', '2026-12-04 10:19:20'),
(4, 4, 1, 1, 2.15, '2026-12-05 10:11:44', '2026-12-04 10:11:44'),
(4, 6, 1, 1, 2.35, '2026-12-04 19:07:58', '2026-12-03 19:07:58'),
(4, 7, 1, 1, 2.35, '2026-12-04 19:08:40', '2026-12-03 19:08:40'),
(4, 253, 1, 1, 2.15, '2026-12-05 15:38:48', '2026-12-04 15:38:48'),
(4, 254, 1, 1, 2.35, '2026-12-05 15:38:15', '2026-12-04 15:38:15'),
(4, 255, 0, 0, 2.10, '2026-12-04 15:38:50', '2026-12-04 15:38:50'),
(4, 256, 1, 1, 2.35, '2026-12-05 15:38:18', '2026-12-04 15:38:18'),
(4, 257, 1, 1, 2.50, '2026-12-05 15:38:20', '2026-12-04 15:38:20'),
(4, 258, 0, 0, 2.10, '2026-12-04 15:38:52', '2026-12-04 15:38:52'),
(4, 259, 1, 1, 2.50, '2026-12-05 15:38:23', '2026-12-04 15:38:23'),
(4, 260, 1, 1, 2.35, '2026-12-05 15:38:25', '2026-12-04 15:38:25'),
(4, 261, 1, 1, 2.50, '2026-12-05 15:38:28', '2026-12-04 15:38:28'),
(4, 262, 0, 0, 2.10, '2026-12-04 15:38:54', '2026-12-04 15:38:54'),
(4, 295, 1, 1, 2.50, '2026-12-12 20:24:59', '2026-12-11 20:24:59');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vocabulary`
--

CREATE TABLE `vocabulary` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `word` varchar(100) NOT NULL,
  `reading` varchar(150) DEFAULT NULL,
  `meaning_vi` varchar(500) NOT NULL,
  `example_ja` text DEFAULT NULL,
  `example_vi` text DEFAULT NULL,
  `audio_url` varchar(1000) DEFAULT NULL,
  `jlpt_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vocabulary`
--

INSERT INTO `vocabulary` (`id`, `word`, `reading`, `meaning_vi`, `example_ja`, `example_vi`, `audio_url`, `jlpt_level_id`, `created_at`) VALUES
(1, 'わたし', 'watashi', 'Tôi', 'わたしは田中です。', 'Tôi là Tanaka.', NULL, 1, '2026-10-30 12:39:44'),
(2, 'せんせい', 'sensei', 'Thầy/Cô giáo', 'あのかたは先生です。', 'Vị kia là giáo viên.', NULL, 1, '2026-10-30 12:39:44');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `answers`
--
ALTER TABLE `answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_answers_question_order` (`question_id`,`sort_order`);

--
-- Chỉ mục cho bảng `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_logs_actor_created` (`actor_user_id`,`created_at`),
  ADD KEY `idx_audit_logs_entity` (`entity_type`,`entity_id`),
  ADD KEY `idx_audit_logs_created` (`created_at`);

--
-- Chỉ mục cho bảng `badges`
--
ALTER TABLE `badges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_badges_code` (`code`);

--
-- Chỉ mục cho bảng `chapters`
--
ALTER TABLE `chapters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_chapters_course_order` (`course_id`,`sort_order`);

--
-- Chỉ mục cho bảng `checkins`
--
ALTER TABLE `checkins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_checkins_user_date` (`user_id`,`checkin_date`),
  ADD KEY `idx_checkins_user_date` (`user_id`,`checkin_date`);

--
-- Chỉ mục cho bảng `coin_transactions`
--
ALTER TABLE `coin_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_coin_tx_user_idempotency` (`user_id`,`idempotency_key`),
  ADD KEY `idx_coin_tx_user_created` (`user_id`,`created_at`),
  ADD KEY `idx_coin_tx_ref` (`reference_type`,`reference_id`);

--
-- Chỉ mục cho bảng `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_courses_slug` (`slug`),
  ADD KEY `idx_courses_level_status` (`level_id`,`status`),
  ADD KEY `idx_courses_status_published` (`status`,`published_at`),
  ADD KEY `idx_courses_required` (`required_course_id`);

--
-- Chỉ mục cho bảng `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_enrollments_user_course` (`user_id`,`course_id`),
  ADD KEY `idx_enrollments_course_status` (`course_id`,`status`),
  ADD KEY `idx_enrollments_user_status` (`user_id`,`status`),
  ADD KEY `fk_enrollments_last_lesson` (`last_lesson_id`);

--
-- Chỉ mục cho bảng `flashcards`
--
ALTER TABLE `flashcards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_flashcards_deck_order` (`deck_id`,`sort_order`);

--
-- Chỉ mục cho bảng `flashcard_decks`
--
ALTER TABLE `flashcard_decks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_decks_user_visibility` (`user_id`,`visibility`),
  ADD KEY `idx_decks_level_visibility` (`jlpt_level_id`,`visibility`),
  ADD KEY `fk_flashcard_decks_created_by` (`created_by`),
  ADD KEY `idx_fdecks_folder` (`folder_id`);

--
-- Chỉ mục cho bảng `flashcard_folders`
--
ALTER TABLE `flashcard_folders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ffolders_user_visibility` (`user_id`,`visibility`),
  ADD KEY `idx_ffolders_level` (`jlpt_level_id`);

--
-- Chỉ mục cho bảng `flashcard_import_batches`
--
ALTER TABLE `flashcard_import_batches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_fimport_user` (`imported_by`),
  ADD KEY `idx_fimport_deck_created` (`deck_id`,`created_at`);

--
-- Chỉ mục cho bảng `flashcard_reviews`
--
ALTER TABLE `flashcard_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_freviews_flashcard` (`flashcard_id`),
  ADD KEY `idx_freviews_user_reviewed` (`user_id`,`flashcard_id`,`reviewed_at`);

--
-- Chỉ mục cho bảng `goals`
--
ALTER TABLE `goals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_goals_user_status` (`user_id`,`status`),
  ADD KEY `idx_goals_user_dates` (`user_id`,`start_date`,`end_date`);

--
-- Chỉ mục cho bảng `grammar_points`
--
ALTER TABLE `grammar_points`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_grammar_points_level` (`jlpt_level_id`);

--
-- Chỉ mục cho bảng `kanji`
--
ALTER TABLE `kanji`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_kanji_character` (`character_kanji`),
  ADD KEY `idx_kanji_level` (`jlpt_level_id`);

--
-- Chỉ mục cho bảng `lessons`
--
ALTER TABLE `lessons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_lessons_chapter_slug` (`chapter_id`,`slug`),
  ADD UNIQUE KEY `uq_lessons_chapter_order` (`chapter_id`,`sort_order`);

--
-- Chỉ mục cho bảng `lesson_grammar`
--
ALTER TABLE `lesson_grammar`
  ADD PRIMARY KEY (`lesson_id`,`grammar_id`),
  ADD KEY `fk_lg_grammar` (`grammar_id`);

--
-- Chỉ mục cho bảng `lesson_kanji`
--
ALTER TABLE `lesson_kanji`
  ADD PRIMARY KEY (`lesson_id`,`kanji_id`),
  ADD KEY `fk_lk_kanji` (`kanji_id`);

--
-- Chỉ mục cho bảng `lesson_progress`
--
ALTER TABLE `lesson_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_progress_user_lesson` (`user_id`,`lesson_id`),
  ADD KEY `idx_progress_user_status` (`user_id`,`status`),
  ADD KEY `idx_progress_lesson` (`lesson_id`);

--
-- Chỉ mục cho bảng `lesson_vocabulary`
--
ALTER TABLE `lesson_vocabulary`
  ADD PRIMARY KEY (`lesson_id`,`vocabulary_id`),
  ADD KEY `fk_lv_vocabulary` (`vocabulary_id`);

--
-- Chỉ mục cho bảng `levels`
--
ALTER TABLE `levels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_levels_code` (`code`);

--
-- Chỉ mục cho bảng `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_login_attempts_user_id` (`user_id`),
  ADD KEY `idx_login_attempts_identifier_attempted` (`identifier`,`attempted_at`),
  ADD KEY `idx_login_attempts_ip_attempted` (`ip_address`,`attempted_at`),
  ADD KEY `idx_login_attempts_expires_at` (`expires_at`);

--
-- Chỉ mục cho bảng `materials`
--
ALTER TABLE `materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_materials_lesson_order` (`lesson_id`,`sort_order`);

--
-- Chỉ mục cho bảng `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_questions_quiz_order` (`quiz_id`,`sort_order`),
  ADD KEY `idx_questions_section` (`section_id`);

--
-- Chỉ mục cho bảng `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_quizzes_level_id` (`jlpt_level_id`),
  ADD KEY `idx_quizzes_lesson_status` (`lesson_id`,`status`),
  ADD KEY `idx_quizzes_type_level` (`quiz_type`,`jlpt_level_id`,`status`),
  ADD KEY `fk_quizzes_created_by` (`created_by`),
  ADD KEY `idx_quizzes_lesson_order` (`lesson_id`,`sort_order`),
  ADD KEY `idx_quizzes_mock_period` (`quiz_type`,`exam_period`,`jlpt_level_id`,`status`);

--
-- Chỉ mục cho bảng `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_quiz_attempts_user_quiz_no` (`user_id`,`quiz_id`,`attempt_no`),
  ADD KEY `idx_quiz_attempts_user_submitted` (`user_id`,`submitted_at`),
  ADD KEY `idx_quiz_attempts_quiz_status` (`quiz_id`,`status`);

--
-- Chỉ mục cho bảng `quiz_attempt_answers`
--
ALTER TABLE `quiz_attempt_answers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_attempt_answers_attempt_question` (`attempt_id`,`question_id`),
  ADD KEY `fk_qaa_question` (`question_id`);

--
-- Chỉ mục cho bảng `quiz_attempt_sections`
--
ALTER TABLE `quiz_attempt_sections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_qas_attempt_section` (`attempt_id`,`section_id`),
  ADD KEY `fk_qas_section` (`section_id`);

--
-- Chỉ mục cho bảng `quiz_sections`
--
ALTER TABLE `quiz_sections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_quiz_sections_quiz_order` (`quiz_id`,`sort_order`);

--
-- Chỉ mục cho bảng `rewards`
--
ALTER TABLE `rewards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rewards_status_dates` (`status`,`starts_at`,`ends_at`);

--
-- Chỉ mục cho bảng `reward_redemptions`
--
ALTER TABLE `reward_redemptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_redemptions_code` (`redemption_code`),
  ADD KEY `idx_redemptions_user_requested` (`user_id`,`requested_at`),
  ADD KEY `idx_redemptions_reward_status` (`reward_id`,`status`);

--
-- Chỉ mục cho bảng `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_roles_name` (`name`);

--
-- Chỉ mục cho bảng `study_logs`
--
ALTER TABLE `study_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_study_logs_lesson_id` (`lesson_id`),
  ADD KEY `idx_study_logs_user_logged` (`user_id`,`logged_at`),
  ADD KEY `idx_study_logs_user_activity` (`user_id`,`activity_type`,`logged_at`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD UNIQUE KEY `uq_users_username` (`username`),
  ADD KEY `idx_users_role_status` (`role_id`,`status`),
  ADD KEY `fk_users_target_level` (`target_level_id`);

--
-- Chỉ mục cho bảng `user_badges`
--
ALTER TABLE `user_badges`
  ADD PRIMARY KEY (`user_id`,`badge_id`),
  ADD KEY `idx_user_badges_badge_earned` (`badge_id`,`earned_at`);

--
-- Chỉ mục cho bảng `user_flashcard_favorites`
--
ALTER TABLE `user_flashcard_favorites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_uff_user_folder` (`user_id`,`folder_id`),
  ADD UNIQUE KEY `uq_uff_user_deck` (`user_id`,`deck_id`),
  ADD KEY `fk_uff_folder` (`folder_id`),
  ADD KEY `fk_uff_deck` (`deck_id`);

--
-- Chỉ mục cho bảng `user_flashcard_recent`
--
ALTER TABLE `user_flashcard_recent`
  ADD PRIMARY KEY (`user_id`,`deck_id`),
  ADD KEY `fk_ufrecent_deck` (`deck_id`),
  ADD KEY `idx_ufrecent_user_time` (`user_id`,`last_viewed_at`);

--
-- Chỉ mục cho bảng `user_flashcard_states`
--
ALTER TABLE `user_flashcard_states`
  ADD PRIMARY KEY (`user_id`,`flashcard_id`),
  ADD KEY `fk_ufs_flashcard` (`flashcard_id`),
  ADD KEY `idx_ufs_user_next_review` (`user_id`,`next_review_at`);

--
-- Chỉ mục cho bảng `vocabulary`
--
ALTER TABLE `vocabulary`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_vocabulary_word` (`word`),
  ADD KEY `idx_vocabulary_level` (`jlpt_level_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `answers`
--
ALTER TABLE `answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `badges`
--
ALTER TABLE `badges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `chapters`
--
ALTER TABLE `chapters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `checkins`
--
ALTER TABLE `checkins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `coin_transactions`
--
ALTER TABLE `coin_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `flashcards`
--
ALTER TABLE `flashcards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=332;

--
-- AUTO_INCREMENT cho bảng `flashcard_decks`
--
ALTER TABLE `flashcard_decks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `flashcard_folders`
--
ALTER TABLE `flashcard_folders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `flashcard_import_batches`
--
ALTER TABLE `flashcard_import_batches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `flashcard_reviews`
--
ALTER TABLE `flashcard_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT cho bảng `goals`
--
ALTER TABLE `goals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `grammar_points`
--
ALTER TABLE `grammar_points`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `kanji`
--
ALTER TABLE `kanji`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `lessons`
--
ALTER TABLE `lessons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT cho bảng `lesson_progress`
--
ALTER TABLE `lesson_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `levels`
--
ALTER TABLE `levels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `materials`
--
ALTER TABLE `materials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `questions`
--
ALTER TABLE `questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `quiz_attempt_answers`
--
ALTER TABLE `quiz_attempt_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `quiz_attempt_sections`
--
ALTER TABLE `quiz_attempt_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `quiz_sections`
--
ALTER TABLE `quiz_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `rewards`
--
ALTER TABLE `rewards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `reward_redemptions`
--
ALTER TABLE `reward_redemptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `study_logs`
--
ALTER TABLE `study_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `user_flashcard_favorites`
--
ALTER TABLE `user_flashcard_favorites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `vocabulary`
--
ALTER TABLE `vocabulary`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `answers`
--
ALTER TABLE `answers`
  ADD CONSTRAINT `fk_answers_question_id` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_logs_actor` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `chapters`
--
ALTER TABLE `chapters`
  ADD CONSTRAINT `fk_chapters_course_id` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `checkins`
--
ALTER TABLE `checkins`
  ADD CONSTRAINT `fk_checkins_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `coin_transactions`
--
ALTER TABLE `coin_transactions`
  ADD CONSTRAINT `fk_coin_tx_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `fk_courses_level_id` FOREIGN KEY (`level_id`) REFERENCES `levels` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_courses_required_course` FOREIGN KEY (`required_course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `fk_enrollments_course_id` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_enrollments_last_lesson` FOREIGN KEY (`last_lesson_id`) REFERENCES `lessons` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_enrollments_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `flashcards`
--
ALTER TABLE `flashcards`
  ADD CONSTRAINT `fk_flashcards_deck_id` FOREIGN KEY (`deck_id`) REFERENCES `flashcard_decks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `flashcard_decks`
--
ALTER TABLE `flashcard_decks`
  ADD CONSTRAINT `fk_fdecks_folder` FOREIGN KEY (`folder_id`) REFERENCES `flashcard_folders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_flashcard_decks_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_flashcard_decks_level_id` FOREIGN KEY (`jlpt_level_id`) REFERENCES `levels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_flashcard_decks_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `flashcard_folders`
--
ALTER TABLE `flashcard_folders`
  ADD CONSTRAINT `fk_ffolders_level` FOREIGN KEY (`jlpt_level_id`) REFERENCES `levels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ffolders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `flashcard_import_batches`
--
ALTER TABLE `flashcard_import_batches`
  ADD CONSTRAINT `fk_fimport_deck` FOREIGN KEY (`deck_id`) REFERENCES `flashcard_decks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fimport_user` FOREIGN KEY (`imported_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `flashcard_reviews`
--
ALTER TABLE `flashcard_reviews`
  ADD CONSTRAINT `fk_freviews_flashcard` FOREIGN KEY (`flashcard_id`) REFERENCES `flashcards` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_freviews_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `goals`
--
ALTER TABLE `goals`
  ADD CONSTRAINT `fk_goals_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `grammar_points`
--
ALTER TABLE `grammar_points`
  ADD CONSTRAINT `fk_grammar_points_level_id` FOREIGN KEY (`jlpt_level_id`) REFERENCES `levels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `kanji`
--
ALTER TABLE `kanji`
  ADD CONSTRAINT `fk_kanji_level_id` FOREIGN KEY (`jlpt_level_id`) REFERENCES `levels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `lessons`
--
ALTER TABLE `lessons`
  ADD CONSTRAINT `fk_lessons_chapter_id` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `lesson_grammar`
--
ALTER TABLE `lesson_grammar`
  ADD CONSTRAINT `fk_lg_grammar` FOREIGN KEY (`grammar_id`) REFERENCES `grammar_points` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_lg_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `lesson_kanji`
--
ALTER TABLE `lesson_kanji`
  ADD CONSTRAINT `fk_lk_kanji` FOREIGN KEY (`kanji_id`) REFERENCES `kanji` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_lk_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `lesson_progress`
--
ALTER TABLE `lesson_progress`
  ADD CONSTRAINT `fk_progress_lesson_id` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_progress_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `lesson_vocabulary`
--
ALTER TABLE `lesson_vocabulary`
  ADD CONSTRAINT `fk_lv_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_lv_vocabulary` FOREIGN KEY (`vocabulary_id`) REFERENCES `vocabulary` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD CONSTRAINT `fk_login_attempts_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `materials`
--
ALTER TABLE `materials`
  ADD CONSTRAINT `fk_materials_lesson_id` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `fk_questions_quiz_id` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_questions_section_id` FOREIGN KEY (`section_id`) REFERENCES `quiz_sections` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `fk_quizzes_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_quizzes_lesson_id` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_quizzes_level_id` FOREIGN KEY (`jlpt_level_id`) REFERENCES `levels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD CONSTRAINT `fk_quiz_attempts_quiz_id` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_quiz_attempts_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `quiz_attempt_answers`
--
ALTER TABLE `quiz_attempt_answers`
  ADD CONSTRAINT `fk_qaa_attempt` FOREIGN KEY (`attempt_id`) REFERENCES `quiz_attempts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_qaa_question` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `quiz_attempt_sections`
--
ALTER TABLE `quiz_attempt_sections`
  ADD CONSTRAINT `fk_qas_attempt` FOREIGN KEY (`attempt_id`) REFERENCES `quiz_attempts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_qas_section` FOREIGN KEY (`section_id`) REFERENCES `quiz_sections` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `quiz_sections`
--
ALTER TABLE `quiz_sections`
  ADD CONSTRAINT `fk_quiz_sections_quiz_id` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `reward_redemptions`
--
ALTER TABLE `reward_redemptions`
  ADD CONSTRAINT `fk_redemptions_reward` FOREIGN KEY (`reward_id`) REFERENCES `rewards` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_redemptions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `study_logs`
--
ALTER TABLE `study_logs`
  ADD CONSTRAINT `fk_study_logs_lesson_id` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_study_logs_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_role_id` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_users_target_level` FOREIGN KEY (`target_level_id`) REFERENCES `levels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `user_badges`
--
ALTER TABLE `user_badges`
  ADD CONSTRAINT `fk_user_badges_badge` FOREIGN KEY (`badge_id`) REFERENCES `badges` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user_badges_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `user_flashcard_favorites`
--
ALTER TABLE `user_flashcard_favorites`
  ADD CONSTRAINT `fk_uff_deck` FOREIGN KEY (`deck_id`) REFERENCES `flashcard_decks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_uff_folder` FOREIGN KEY (`folder_id`) REFERENCES `flashcard_folders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_uff_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `user_flashcard_recent`
--
ALTER TABLE `user_flashcard_recent`
  ADD CONSTRAINT `fk_ufrecent_deck` FOREIGN KEY (`deck_id`) REFERENCES `flashcard_decks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ufrecent_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `user_flashcard_states`
--
ALTER TABLE `user_flashcard_states`
  ADD CONSTRAINT `fk_ufs_flashcard` FOREIGN KEY (`flashcard_id`) REFERENCES `flashcards` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ufs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `vocabulary`
--
ALTER TABLE `vocabulary`
  ADD CONSTRAINT `fk_vocabulary_level_id` FOREIGN KEY (`jlpt_level_id`) REFERENCES `levels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
