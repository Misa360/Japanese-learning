-- =====================================================================
-- JLEARN - FULL DATABASE INITIALIZATION SCRIPT (ALL-IN-ONE)
-- Sử dụng: Có thể mở và chạy toàn bộ trong MySQL Workbench, phpMyAdmin
-- hoặc chạy qua CMD:  mysql -u root -p nihongo_app < full_database.sql
-- (Đảm bảo Database đã được tạo trước bằng utf8mb4:
--  CREATE DATABASE IF NOT EXISTS nihongo_app CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;)
-- =====================================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- 1. XÓA CÁC BẢNG CŨ (NẾU ĐÃ TỒN TẠI)
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_badges;
DROP TABLE IF EXISTS badges;
DROP TABLE IF EXISTS reward_redemptions;
DROP TABLE IF EXISTS rewards;
DROP TABLE IF EXISTS checkins;
DROP TABLE IF EXISTS coin_transactions;
DROP TABLE IF EXISTS flashcard_import_batches;
DROP TABLE IF EXISTS flashcard_reviews;
DROP TABLE IF EXISTS user_flashcard_states;
DROP TABLE IF EXISTS flashcards;
DROP TABLE IF EXISTS flashcard_decks;
DROP TABLE IF EXISTS quiz_attempt_answers;
DROP TABLE IF EXISTS quiz_attempt_sections;
DROP TABLE IF EXISTS quiz_attempts;
DROP TABLE IF EXISTS answers;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS quiz_sections;
DROP TABLE IF EXISTS quizzes;
DROP TABLE IF EXISTS goals;
DROP TABLE IF EXISTS study_logs;
DROP TABLE IF EXISTS lesson_progress;
DROP TABLE IF EXISTS lesson_grammar;
DROP TABLE IF EXISTS lesson_kanji;
DROP TABLE IF EXISTS lesson_vocabulary;
DROP TABLE IF EXISTS grammar_points;
DROP TABLE IF EXISTS kanji;
DROP TABLE IF EXISTS vocabulary;
DROP TABLE IF EXISTS materials;
DROP TABLE IF EXISTS lessons;
DROP TABLE IF EXISTS chapters;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS levels;
DROP TABLE IF EXISTS login_attempts;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;

-- =====================================================================
-- 2. TẠO CÁC BẢNG HỆ THỐNG
-- =====================================================================

-- Bảng Roles (Vai trò)
CREATE TABLE roles (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description VARCHAR(255) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_roles_name UNIQUE (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng Cấp độ JLPT (Levels)
CREATE TABLE levels (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL,
    name VARCHAR(100) NOT NULL,
    sort_order SMALLINT UNSIGNED NOT NULL,
    description TEXT NULL,
    CONSTRAINT uq_levels_code UNIQUE (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng Users (Người dùng: học viên & quản trị viên)
CREATE TABLE users (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    role_id BIGINT UNSIGNED NOT NULL,
    username VARCHAR(30) COLLATE utf8mb4_unicode_ci NULL,
    full_name VARCHAR(100) NOT NULL,
    gender ENUM('male', 'female') NULL,
    email VARCHAR(255) COLLATE utf8mb4_unicode_ci NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    avatar_path VARCHAR(500) NULL,
    target_level_id BIGINT UNSIGNED NULL,
    date_of_birth DATE NULL,
    bio VARCHAR(500) NULL,
    coin_balance BIGINT UNSIGNED NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    email_verified_at DATETIME NULL,
    last_login_at DATETIME NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uq_users_username UNIQUE (username),
    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT fk_users_role_id FOREIGN KEY (role_id) REFERENCES roles (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_users_target_level FOREIGN KEY (target_level_id) REFERENCES levels (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_users_coin_balance CHECK (coin_balance >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_users_role_status ON users (role_id, status);

-- Bảng Login Attempts (Chống brute-force đăng nhập)
CREATE TABLE login_attempts (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NULL,
    identifier VARCHAR(255) NOT NULL,
    ip_address VARBINARY(16) NULL,
    success TINYINT(1) NOT NULL,
    attempted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at DATETIME NULL,
    CONSTRAINT fk_login_attempts_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_login_attempts_identifier_attempted ON login_attempts (identifier, attempted_at);
CREATE INDEX idx_login_attempts_ip_attempted ON login_attempts (ip_address, attempted_at);
CREATE INDEX idx_login_attempts_expires_at ON login_attempts (expires_at);

-- Bảng Khóa học (Courses)
CREATE TABLE courses (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    level_id BIGINT UNSIGNED NOT NULL,
    title VARCHAR(200) NOT NULL,
    slug VARCHAR(220) NOT NULL,
    description TEXT NULL,
    thumbnail_path VARCHAR(500) NULL,
    price DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    is_free TINYINT(1) NOT NULL DEFAULT 1,
    required_course_id BIGINT UNSIGNED NULL,
    unlock_coins BIGINT UNSIGNED NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'draft',
    published_at DATETIME NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uq_courses_slug UNIQUE (slug),
    CONSTRAINT fk_courses_level_id FOREIGN KEY (level_id) REFERENCES levels (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_courses_required_course FOREIGN KEY (required_course_id) REFERENCES courses (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_courses_price CHECK (price >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_courses_level_status ON courses (level_id, status);
CREATE INDEX idx_courses_status_published ON courses (status, published_at);
CREATE INDEX idx_courses_required ON courses (required_course_id);

-- Bảng Chương học (Chapters)
CREATE TABLE chapters (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_id BIGINT UNSIGNED NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NULL,
    sort_order INT UNSIGNED NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uq_chapters_course_order UNIQUE (course_id, sort_order),
    CONSTRAINT fk_chapters_course_id FOREIGN KEY (course_id) REFERENCES courses (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_chapters_status CHECK (status IN ('active', 'hidden'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng Bài học (Lessons)
CREATE TABLE lessons (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    chapter_id BIGINT UNSIGNED NOT NULL,
    title VARCHAR(200) NOT NULL,
    slug VARCHAR(220) NOT NULL,
    description TEXT NULL,
    lesson_type VARCHAR(30) NOT NULL,
    duration_seconds INT UNSIGNED NOT NULL DEFAULT 0,
    sort_order INT UNSIGNED NOT NULL,
    is_preview TINYINT(1) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'draft',
    published_at DATETIME NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uq_lessons_chapter_slug UNIQUE (chapter_id, slug),
    CONSTRAINT uq_lessons_chapter_order UNIQUE (chapter_id, sort_order),
    CONSTRAINT fk_lessons_chapter_id FOREIGN KEY (chapter_id) REFERENCES chapters (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng Tài liệu trong bài học (Materials)
CREATE TABLE materials (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    lesson_id BIGINT UNSIGNED NOT NULL,
    material_type VARCHAR(30) NOT NULL,
    title VARCHAR(200) NOT NULL,
    content_text MEDIUMTEXT NULL,
    media_url VARCHAR(1000) NULL,
    thumbnail_url VARCHAR(1000) NULL,
    duration_seconds INT UNSIGNED NULL,
    sort_order INT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_materials_lesson_id FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_materials_lesson_order ON materials (lesson_id, sort_order);

-- Bảng Đăng ký khóa học (Enrollments)
CREATE TABLE enrollments (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    course_id BIGINT UNSIGNED NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    enrolled_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at DATETIME NULL,
    last_lesson_id BIGINT UNSIGNED NULL,
    CONSTRAINT uq_enrollments_user_course UNIQUE (user_id, course_id),
    CONSTRAINT fk_enrollments_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enrollments_course_id FOREIGN KEY (course_id) REFERENCES courses (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enrollments_last_lesson FOREIGN KEY (last_lesson_id) REFERENCES lessons (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_enrollments_course_status ON enrollments (course_id, status);
CREATE INDEX idx_enrollments_user_status ON enrollments (user_id, status);

-- Bảng Tiến độ bài học (Lesson Progress)
CREATE TABLE lesson_progress (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    lesson_id BIGINT UNSIGNED NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'not_started',
    progress_percent DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    last_position_seconds INT UNSIGNED NOT NULL DEFAULT 0,
    started_at DATETIME NULL,
    completed_at DATETIME NULL,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uq_progress_user_lesson UNIQUE (user_id, lesson_id),
    CONSTRAINT fk_progress_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_progress_lesson_id FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_progress_percent CHECK (progress_percent >= 0.00 AND progress_percent <= 100.00)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_progress_user_status ON lesson_progress (user_id, status);
CREATE INDEX idx_progress_lesson ON lesson_progress (lesson_id);

-- Bảng Nhật ký học tập (Study Logs)
CREATE TABLE study_logs (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    lesson_id BIGINT UNSIGNED NULL,
    activity_type VARCHAR(30) NOT NULL,
    duration_seconds INT UNSIGNED NOT NULL DEFAULT 0,
    logged_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata JSON NULL,
    CONSTRAINT fk_study_logs_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_study_logs_lesson_id FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_study_logs_user_logged ON study_logs (user_id, logged_at);
CREATE INDEX idx_study_logs_user_activity ON study_logs (user_id, activity_type, logged_at);

-- Bảng Mục tiêu học tập (Goals)
CREATE TABLE goals (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    goal_type VARCHAR(30) NOT NULL,
    target_value INT UNSIGNED NOT NULL,
    period_type VARCHAR(20) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_goals_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_goals_user_status ON goals (user_id, status);
CREATE INDEX idx_goals_user_dates ON goals (user_id, start_date, end_date);

-- Bảng Từ vựng (Vocabulary)
CREATE TABLE vocabulary (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    word VARCHAR(100) NOT NULL,
    reading VARCHAR(150) NULL,
    meaning_vi VARCHAR(500) NOT NULL,
    example_ja TEXT NULL,
    example_vi TEXT NULL,
    audio_url VARCHAR(1000) NULL,
    jlpt_level_id BIGINT UNSIGNED NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_vocabulary_level_id FOREIGN KEY (jlpt_level_id) REFERENCES levels (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_vocabulary_word ON vocabulary (word);
CREATE INDEX idx_vocabulary_level ON vocabulary (jlpt_level_id);

-- Bảng Kanji
CREATE TABLE kanji (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    character_kanji VARCHAR(10) NOT NULL,
    onyomi VARCHAR(255) NULL,
    kunyomi VARCHAR(255) NULL,
    meaning_vi VARCHAR(500) NOT NULL,
    stroke_count TINYINT UNSIGNED NULL,
    jlpt_level_id BIGINT UNSIGNED NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_kanji_character UNIQUE (character_kanji),
    CONSTRAINT fk_kanji_level_id FOREIGN KEY (jlpt_level_id) REFERENCES levels (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_kanji_level ON kanji (jlpt_level_id);

-- Bảng Ngữ pháp (Grammar Points)
CREATE TABLE grammar_points (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    pattern VARCHAR(255) NULL,
    explanation_vi MEDIUMTEXT NOT NULL,
    example_ja TEXT NULL,
    example_vi TEXT NULL,
    jlpt_level_id BIGINT UNSIGNED NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_grammar_points_level_id FOREIGN KEY (jlpt_level_id) REFERENCES levels (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_grammar_points_level ON grammar_points (jlpt_level_id);

-- Bảng liên kết Pivot: Lesson - Vocabulary / Kanji / Grammar
CREATE TABLE lesson_vocabulary (
    lesson_id BIGINT UNSIGNED NOT NULL,
    vocabulary_id BIGINT UNSIGNED NOT NULL,
    sort_order INT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (lesson_id, vocabulary_id),
    CONSTRAINT fk_lv_lesson FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_lv_vocabulary FOREIGN KEY (vocabulary_id) REFERENCES vocabulary (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE lesson_kanji (
    lesson_id BIGINT UNSIGNED NOT NULL,
    kanji_id BIGINT UNSIGNED NOT NULL,
    sort_order INT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (lesson_id, kanji_id),
    CONSTRAINT fk_lk_lesson FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_lk_kanji FOREIGN KEY (kanji_id) REFERENCES kanji (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE lesson_grammar (
    lesson_id BIGINT UNSIGNED NOT NULL,
    grammar_id BIGINT UNSIGNED NOT NULL,
    sort_order INT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (lesson_id, grammar_id),
    CONSTRAINT fk_lg_lesson FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_lg_grammar FOREIGN KEY (grammar_id) REFERENCES grammar_points (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng Quizzes (Bài tập, luyện đề, thi thử)
CREATE TABLE quizzes (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    lesson_id BIGINT UNSIGNED NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NULL,
    quiz_type VARCHAR(30) NOT NULL,
    jlpt_level_id BIGINT UNSIGNED NULL,
    time_limit_seconds INT UNSIGNED NULL,
    passing_score DECIMAL(5,2) NULL,
    max_attempts SMALLINT UNSIGNED NULL,
    sort_order INT UNSIGNED NOT NULL DEFAULT 0,
    show_answer_mode VARCHAR(20) NOT NULL DEFAULT 'after_submit',
    shuffle_questions TINYINT(1) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'draft',
    created_by BIGINT UNSIGNED NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_quizzes_lesson_id FOREIGN KEY (lesson_id) REFERENCES lessons (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_quizzes_level_id FOREIGN KEY (jlpt_level_id) REFERENCES levels (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_quizzes_created_by FOREIGN KEY (created_by) REFERENCES users (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_quizzes_type CHECK (quiz_type IN ('lesson', 'practice', 'jlpt_mock')),
    CONSTRAINT chk_quizzes_status CHECK (status IN ('draft', 'published', 'archived')),
    CONSTRAINT chk_quizzes_show_answer CHECK (show_answer_mode IN ('immediate', 'after_submit'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_quizzes_lesson_status ON quizzes (lesson_id, status);
CREATE INDEX idx_quizzes_type_level ON quizzes (quiz_type, jlpt_level_id, status);
CREATE INDEX idx_quizzes_lesson_order ON quizzes (lesson_id, sort_order);

-- Bảng Phân phần thi (Quiz Sections: Từ vựng, Ngữ pháp, Đọc hiểu, Nghe hiểu)
CREATE TABLE quiz_sections (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    quiz_id BIGINT UNSIGNED NOT NULL,
    title VARCHAR(200) NOT NULL,
    section_type VARCHAR(30) NOT NULL DEFAULT 'other',
    time_limit_seconds INT UNSIGNED NULL,
    max_score DECIMAL(7,2) NULL,
    passing_score DECIMAL(7,2) NULL,
    sort_order INT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_quiz_sections_quiz_id FOREIGN KEY (quiz_id) REFERENCES quizzes (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_quiz_sections_type CHECK (section_type IN ('vocabulary', 'kanji', 'vocab_kanji', 'grammar', 'reading', 'listening', 'other'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_quiz_sections_quiz_order ON quiz_sections (quiz_id, sort_order);

-- Bảng Câu hỏi (Questions)
CREATE TABLE questions (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    quiz_id BIGINT UNSIGNED NOT NULL,
    section_id BIGINT UNSIGNED NULL,
    question_type VARCHAR(30) NOT NULL,
    content MEDIUMTEXT NOT NULL,
    explanation MEDIUMTEXT NULL,
    audio_url VARCHAR(1000) NULL,
    image_url VARCHAR(1000) NULL,
    points DECIMAL(7,2) NOT NULL DEFAULT 1.00,
    sort_order INT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_questions_quiz_id FOREIGN KEY (quiz_id) REFERENCES quizzes (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_questions_section_id FOREIGN KEY (section_id) REFERENCES quiz_sections (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_questions_type CHECK (question_type IN ('single_choice', 'multiple_choice', 'text_input')),
    CONSTRAINT chk_questions_points CHECK (points >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_questions_quiz_order ON questions (quiz_id, sort_order);
CREATE INDEX idx_questions_section ON questions (section_id);

-- Bảng Đáp án (Answers)
CREATE TABLE answers (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    question_id BIGINT UNSIGNED NOT NULL,
    content TEXT NOT NULL,
    is_correct TINYINT(1) NOT NULL DEFAULT 0,
    sort_order SMALLINT UNSIGNED NOT NULL,
    CONSTRAINT fk_answers_question_id FOREIGN KEY (question_id) REFERENCES questions (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_answers_question_order ON answers (question_id, sort_order);

-- Bảng Lượt làm bài (Quiz Attempts)
CREATE TABLE quiz_attempts (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    quiz_id BIGINT UNSIGNED NOT NULL,
    attempt_no INT UNSIGNED NOT NULL,
    score DECIMAL(7,2) NULL,
    total_points DECIMAL(7,2) NOT NULL,
    correct_count INT UNSIGNED NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL,
    started_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    submitted_at DATETIME NULL,
    duration_seconds INT UNSIGNED NULL,
    CONSTRAINT uq_quiz_attempts_user_quiz_no UNIQUE (user_id, quiz_id, attempt_no),
    CONSTRAINT fk_quiz_attempts_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_quiz_attempts_quiz_id FOREIGN KEY (quiz_id) REFERENCES quizzes (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_quiz_attempts_user_submitted ON quiz_attempts (user_id, submitted_at);
CREATE INDEX idx_quiz_attempts_quiz_status ON quiz_attempts (quiz_id, status);

-- Bảng Điểm theo từng phần thi (Quiz Attempt Sections)
CREATE TABLE quiz_attempt_sections (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    attempt_id BIGINT UNSIGNED NOT NULL,
    section_id BIGINT UNSIGNED NOT NULL,
    score DECIMAL(7,2) NOT NULL DEFAULT 0.00,
    total_points DECIMAL(7,2) NOT NULL DEFAULT 0.00,
    correct_count INT UNSIGNED NOT NULL DEFAULT 0,
    passed TINYINT(1) NULL,
    CONSTRAINT uq_qas_attempt_section UNIQUE (attempt_id, section_id),
    CONSTRAINT fk_qas_attempt FOREIGN KEY (attempt_id) REFERENCES quiz_attempts (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_qas_section FOREIGN KEY (section_id) REFERENCES quiz_sections (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_qas_score CHECK (score >= 0 AND total_points >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng Chi tiết câu trả lời của lượt thi (Quiz Attempt Answers)
CREATE TABLE quiz_attempt_answers (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    attempt_id BIGINT UNSIGNED NOT NULL,
    question_id BIGINT UNSIGNED NOT NULL,
    selected_answer_ids JSON NULL,
    text_answer TEXT NULL,
    is_correct TINYINT(1) NULL,
    points_awarded DECIMAL(7,2) NOT NULL DEFAULT 0.00,
    answered_at DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_attempt_answers_attempt_question UNIQUE (attempt_id, question_id),
    CONSTRAINT fk_qaa_attempt FOREIGN KEY (attempt_id) REFERENCES quiz_attempts (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_qaa_question FOREIGN KEY (question_id) REFERENCES questions (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_qaa_points CHECK (points_awarded >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng Bộ thẻ Flashcard (Flashcard Decks)
CREATE TABLE flashcard_decks (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NULL,
    jlpt_level_id BIGINT UNSIGNED NULL,
    visibility VARCHAR(20) NOT NULL DEFAULT 'private',
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_by BIGINT UNSIGNED NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_flashcard_decks_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_flashcard_decks_level_id FOREIGN KEY (jlpt_level_id) REFERENCES levels (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_flashcard_decks_created_by FOREIGN KEY (created_by) REFERENCES users (id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_flashcard_decks_visibility CHECK (visibility IN ('private', 'public')),
    CONSTRAINT chk_flashcard_decks_status CHECK (status IN ('active', 'archived'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_decks_user_visibility ON flashcard_decks (user_id, visibility);
CREATE INDEX idx_decks_level_visibility ON flashcard_decks (jlpt_level_id, visibility);

-- Bảng Thẻ Flashcard (Flashcards)
CREATE TABLE flashcards (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    deck_id BIGINT UNSIGNED NOT NULL,
    front_content TEXT NOT NULL,
    back_content TEXT NOT NULL,
    example_text TEXT NULL,
    audio_url VARCHAR(1000) NULL,
    sort_order INT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_flashcards_deck_id FOREIGN KEY (deck_id) REFERENCES flashcard_decks (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_flashcards_deck_order ON flashcards (deck_id, sort_order);

-- Bảng Trạng thái ôn tập SRS (User Flashcard States)
CREATE TABLE user_flashcard_states (
    user_id BIGINT UNSIGNED NOT NULL,
    flashcard_id BIGINT UNSIGNED NOT NULL,
    repetition_count INT UNSIGNED NOT NULL DEFAULT 0,
    interval_days INT UNSIGNED NOT NULL DEFAULT 0,
    ease_factor DECIMAL(4,2) NOT NULL DEFAULT 2.50,
    next_review_at DATETIME NOT NULL,
    last_reviewed_at DATETIME NULL,
    PRIMARY KEY (user_id, flashcard_id),
    CONSTRAINT fk_ufs_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ufs_flashcard FOREIGN KEY (flashcard_id) REFERENCES flashcards (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_ufs_user_next_review ON user_flashcard_states (user_id, next_review_at);

-- Bảng Nhật ký ôn tập Flashcard (Flashcard Reviews)
CREATE TABLE flashcard_reviews (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    flashcard_id BIGINT UNSIGNED NOT NULL,
    rating TINYINT UNSIGNED NOT NULL,
    reviewed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    next_review_at DATETIME NULL,
    interval_days INT UNSIGNED NOT NULL DEFAULT 0,
    ease_factor DECIMAL(4,2) NULL,
    CONSTRAINT fk_freviews_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_freviews_flashcard FOREIGN KEY (flashcard_id) REFERENCES flashcards (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_freviews_user_reviewed ON flashcard_reviews (user_id, flashcard_id, reviewed_at);

-- Bảng Nhật ký nhập flashcard hàng loạt (Flashcard Import Batches)
CREATE TABLE flashcard_import_batches (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    deck_id BIGINT UNSIGNED NOT NULL,
    imported_by BIGINT UNSIGNED NULL,
    source_name VARCHAR(255) NULL,
    total_rows INT UNSIGNED NOT NULL DEFAULT 0,
    success_rows INT UNSIGNED NOT NULL DEFAULT 0,
    failed_rows INT UNSIGNED NOT NULL DEFAULT 0,
    error_details JSON NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_fimport_deck FOREIGN KEY (deck_id) REFERENCES flashcard_decks (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_fimport_user FOREIGN KEY (imported_by) REFERENCES users (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_fimport_deck_created ON flashcard_import_batches (deck_id, created_at);

-- Bảng Giao dịch Xu (Coin Transactions)
CREATE TABLE coin_transactions (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    amount BIGINT NOT NULL,
    balance_after BIGINT UNSIGNED NOT NULL,
    transaction_type VARCHAR(30) NOT NULL,
    reference_type VARCHAR(50) NULL,
    reference_id BIGINT UNSIGNED NULL,
    idempotency_key VARCHAR(100) NULL,
    description VARCHAR(255) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_coin_tx_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT uq_coin_tx_user_idempotency UNIQUE (user_id, idempotency_key),
    CONSTRAINT chk_coin_tx_balance_after CHECK (balance_after >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_coin_tx_user_created ON coin_transactions (user_id, created_at);
CREATE INDEX idx_coin_tx_ref ON coin_transactions (reference_type, reference_id);

-- Bảng Điểm danh hàng ngày (Checkins)
CREATE TABLE checkins (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    checkin_date DATE NOT NULL,
    coins_earned INT UNSIGNED NOT NULL DEFAULT 0,
    streak_day INT UNSIGNED NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_checkins_user_date UNIQUE (user_id, checkin_date),
    CONSTRAINT fk_checkins_user_id FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_checkins_user_date ON checkins (user_id, checkin_date);

-- Bảng Phần thưởng đổi Xu (Rewards)
CREATE TABLE rewards (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT NULL,
    coin_cost BIGINT UNSIGNED NOT NULL,
    reward_type VARCHAR(30) NOT NULL,
    stock_quantity INT UNSIGNED NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    starts_at DATETIME NULL,
    ends_at DATETIME NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT chk_rewards_cost CHECK (coin_cost >= 0),
    CONSTRAINT chk_rewards_active_dates CHECK (ends_at IS NULL OR starts_at IS NULL OR ends_at >= starts_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_rewards_status_dates ON rewards (status, starts_at, ends_at);

-- Bảng Lịch sử đổi quà (Reward Redemptions)
CREATE TABLE reward_redemptions (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NOT NULL,
    reward_id BIGINT UNSIGNED NOT NULL,
    coin_cost BIGINT UNSIGNED NOT NULL,
    status VARCHAR(20) NOT NULL,
    redemption_code VARCHAR(100) NULL,
    requested_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    processed_at DATETIME NULL,
    expires_at DATETIME NULL,
    CONSTRAINT uq_redemptions_code UNIQUE (redemption_code),
    CONSTRAINT fk_redemptions_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_redemptions_reward FOREIGN KEY (reward_id) REFERENCES rewards (id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_redemptions_user_requested ON reward_redemptions (user_id, requested_at);
CREATE INDEX idx_redemptions_reward_status ON reward_redemptions (reward_id, status);

-- Bảng Huy hiệu (Badges)
CREATE TABLE badges (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(500) NULL,
    icon_path VARCHAR(500) NULL,
    criteria_type VARCHAR(30) NOT NULL,
    criteria_value INT UNSIGNED NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_badges_code UNIQUE (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng Huy hiệu của người dùng (User Badges)
CREATE TABLE user_badges (
    user_id BIGINT UNSIGNED NOT NULL,
    badge_id BIGINT UNSIGNED NOT NULL,
    earned_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    progress_value INT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (user_id, badge_id),
    CONSTRAINT fk_user_badges_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_user_badges_badge FOREIGN KEY (badge_id) REFERENCES badges (id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_user_badges_badge_earned ON user_badges (badge_id, earned_at);

-- Bảng Audit Logs (Nhật ký thao tác quản trị)
CREATE TABLE audit_logs (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    actor_user_id BIGINT UNSIGNED NULL,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NULL,
    entity_id BIGINT UNSIGNED NULL,
    ip_address VARBINARY(16) NULL,
    details JSON NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_logs_actor FOREIGN KEY (actor_user_id) REFERENCES users (id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_audit_logs_actor_created ON audit_logs (actor_user_id, created_at);
CREATE INDEX idx_audit_logs_entity ON audit_logs (entity_type, entity_id);
CREATE INDEX idx_audit_logs_created ON audit_logs (created_at);

-- Ràng buộc logic bổ sung (Constraints)
ALTER TABLE enrollments 
    ADD CONSTRAINT chk_enrollments_dates CHECK (completed_at IS NULL OR completed_at >= enrolled_at);

ALTER TABLE quiz_attempts 
    ADD CONSTRAINT chk_quiz_attempts_dates CHECK (submitted_at IS NULL OR submitted_at >= started_at);

-- =====================================================================
-- 3. NẠP DỮ LIỆU BAN ĐẦU (SEED DATA & DEMO)
-- =====================================================================

-- Cấp vai trò
INSERT INTO roles (id, name, description) VALUES 
(1, 'admin', 'Quản trị viên toàn quyền hệ thống'),
(2, 'user', 'Học viên thông thường');

-- Cấp độ JLPT
INSERT INTO levels (id, code, name, sort_order, description) VALUES
(1, 'N5', 'JLPT N5 - Sơ cấp 1', 1, 'Trình độ căn bản nhất, bảng chữ cái và giao tiếp cơ bản'),
(2, 'N4', 'JLPT N4 - Sơ cấp 2', 2, 'Trình độ sơ cấp nâng cao'),
(3, 'N3', 'JLPT N3 - Trung cấp', 3, 'Cầu nối giữa sơ cấp và cao cấp'),
(4, 'N2', 'JLPT N2 - Thượng cấp', 4, 'Trình độ sử dụng trong công việc hàng ngày'),
(5, 'N1', 'JLPT N1 - Cao cấp', 5, 'Trình độ cao nhất, giao tiếp phức tạp và chuyên ngành');

-- Tài khoản mẫu (Mật khẩu mặc định: password)
INSERT INTO users (id, role_id, username, full_name, gender, email, password_hash, coin_balance, status, email_verified_at) VALUES 
(1, 1, 'admin', 'Quản Trị Viên', 'male', 'admin@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1000, 'active', NOW()),
(2, 2, 'student', 'Học Viên Demo', 'female', 'student@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 50, 'active', NOW());

-- Khóa học mẫu
INSERT INTO courses (id, level_id, title, slug, description, price, is_free, required_course_id, unlock_coins, status, published_at) VALUES 
(1, 1, 'Tiếng Nhật N5 Cấp Tốc Dành Cho Người Mới Bắt Đầu', 'tieng-nhat-n5-cap-toc', 'Khóa học cung cấp đầy đủ bảng chữ cái, ngữ pháp và từ vựng sơ cấp.', 0.00, 1, NULL, 0, 'published', NOW()),
(2, 1, 'N5 Nâng cao (cần xong N5 Cấp tốc)', 'n5-nang-cao', 'Củng cố N5 trước khi lên N4.', 0.00, 1, 1, 0, 'published', NOW()),
(3, 2, 'N4 Căn bản (mở khóa bằng xu)', 'n4-can-ban', 'Khóa N4 mở bằng xu.', 0.00, 0, NULL, 20, 'published', NOW());

-- Chương học mẫu
INSERT INTO chapters (id, course_id, title, description, sort_order, status) VALUES 
(1, 1, 'Chương 1: Bảng chữ cái & Chào hỏi cơ bản', 'Làm quen với Hiragana, Katakana và phát âm chuẩn', 1, 'active'),
(2, 1, 'Chương 2: Ngữ pháp bài 1 Minna no Nihongo', 'Đại từ nhân xưng và câu khẳng định/phủ định', 2, 'active'),
(3, 2, 'Chương 1: Ôn tập ngữ pháp căn bản', 'Luyện các mẫu câu nâng cao của N5', 1, 'active'),
(4, 3, 'Chương 1: Khởi động N4', 'Bài học chuyển giao sơ cấp lên trung cấp', 1, 'active');

-- Bài học mẫu
INSERT INTO lessons (id, chapter_id, title, slug, lesson_type, duration_seconds, sort_order, is_preview, status, published_at) VALUES 
(1, 1, 'Bài 1: Làm quen với Hiragana (A, I, U, E, O)', 'bai-1-hiragana-hang-a', 'mixed', 600, 1, 1, 'published', NOW()),
(2, 2, 'Bài 2: Mẫu câu ~ wa ~ desu', 'bai-2-mau-cau-khang-dinh', 'mixed', 900, 1, 0, 'published', NOW()),
(3, 3, 'Ôn tập N5 - bài 1', 'on-tap-n5-1', 'mixed', 300, 1, 0, 'published', NOW()),
(4, 4, 'N4 - bài 1', 'n4-bai-1', 'mixed', 300, 1, 0, 'published', NOW());

-- Tài liệu học mẫu
INSERT INTO materials (id, lesson_id, material_type, title, content_text, media_url, sort_order) VALUES 
(1, 1, 'video', 'Video hướng dẫn phát âm chuẩn hàng A', NULL, 'https://www.youtube.com/watch?v=dQw4w9WgXcQ', 1),
(2, 1, 'text', 'Bảng quy tắc viết nét chuẩn', '<p>Chú ý nét bút từ trái qua phải, từ trên xuống dưới...</p>', NULL, 2),
(3, 1, 'transcript', 'Transcript bài 1', 'あ (a) い (i) う (u) え (e) お (o)', NULL, 3),
(4, 2, 'document', 'Phiếu bài tập bài 2', NULL, 'https://example.com/files/bai2.pdf', 1);

-- Từ vựng mẫu
INSERT INTO vocabulary (id, word, reading, meaning_vi, example_ja, example_vi, jlpt_level_id) VALUES 
(1, 'わたし', 'watashi', 'Tôi', 'わたしは田中です。', 'Tôi là Tanaka.', 1),
(2, 'せんせい', 'sensei', 'Thầy/Cô giáo', 'あのかたは先生です。', 'Vị kia là giáo viên.', 1);

INSERT INTO lesson_vocabulary (lesson_id, vocabulary_id, sort_order) VALUES 
(2, 1, 1),
(2, 2, 2);

-- Kanji mẫu
INSERT INTO kanji (id, character_kanji, onyomi, kunyomi, meaning_vi, stroke_count, jlpt_level_id) VALUES 
(1, '日', 'NICHI, JITSU', 'hi, -bi, -ka', 'Ngày, mặt trời, Nhật Bản', 4, 1),
(2, '本', 'HON', 'moto', 'Sách, nguồn gốc', 5, 1);

INSERT INTO lesson_kanji (lesson_id, kanji_id, sort_order) VALUES 
(2, 1, 1),
(2, 2, 2);

-- Ngữ pháp mẫu
INSERT INTO grammar_points (id, title, pattern, explanation_vi, example_ja, example_vi, jlpt_level_id) VALUES 
(1, 'Câu khẳng định', 'N1 は N2 です', 'Dùng để biểu thị N1 là N2. は đọc là wa.', 'わたしはがくせいです。', 'Tôi là học sinh.', 1);

INSERT INTO lesson_grammar (lesson_id, grammar_id, sort_order) VALUES 
(2, 1, 1);

-- Bài kiểm tra mẫu
INSERT INTO quizzes (id, lesson_id, title, description, quiz_type, jlpt_level_id, time_limit_seconds, passing_score, status, show_answer_mode) VALUES 
(1, 2, 'Kiểm tra nhanh bài 2', 'Bài kiểm tra trắc nghiệm củng cố kiến thức Minna Bài 2', 'lesson', 1, 300, 80.00, 'published', 'after_submit');

INSERT INTO questions (id, quiz_id, question_type, content, points, sort_order) VALUES 
(1, 1, 'single_choice', 'Điền trợ từ thích hợp: わたし (___) 田中 です。', 5.00, 1),
(2, 1, 'single_choice', 'Từ "せんせい" có nghĩa là gì?', 5.00, 2);

INSERT INTO answers (id, question_id, content, is_correct, sort_order) VALUES 
(1, 1, 'は (wa)', 1, 1),
(2, 1, 'が (ga)', 0, 2),
(3, 1, 'を (o)', 0, 3),
(4, 2, 'Học sinh', 0, 1),
(5, 2, 'Giáo viên', 1, 2),
(6, 2, 'Bác sĩ', 0, 3);

-- Bộ thẻ Flashcard mẫu
INSERT INTO flashcard_decks (id, user_id, title, description, jlpt_level_id, visibility, status) VALUES 
(1, NULL, '50 Từ vựng N5 cơ bản nhất', 'Bộ thẻ từ vựng chuẩn do hệ thống phát hành', 1, 'public', 'active');

INSERT INTO flashcards (id, deck_id, front_content, back_content, example_text, sort_order) VALUES 
(1, 1, 'わたし', 'Tôi (đại từ nhân xưng ngôi thứ nhất)', 'わたしはベトナム人です。', 1),
(2, 1, 'あなた', 'Bạn, anh/chị (ngôi thứ hai)', 'あなたはがくせいですか。', 2);

-- Huy hiệu mẫu (Badges)
INSERT INTO badges (id, code, name, description, criteria_type, criteria_value, status) VALUES 
(1, 'first_lesson', 'Bước Chân Đầu Tiên', 'Hoàn thành bài học đầu tiên', 'lesson_complete', 1, 'active'),
(2, 'streak_7', 'Chăm Chỉ 7 Ngày', 'Điểm danh liên tiếp trong 7 ngày', 'checkin_streak', 7, 'active'),
(3, 'quiz_master', 'Chiến Binh Trắc Nghiệm', 'Đạt điểm tuyệt đối trong 5 bài quiz', 'perfect_quiz', 5, 'active');

-- Phần thưởng đổi Xu mẫu (Rewards)
INSERT INTO rewards (id, title, description, coin_cost, reward_type, stock_quantity, status) VALUES 
(1, 'Voucher giảm 50.000đ khóa N4', 'Áp dụng cho mọi học viên mua khóa học tiếp theo', 200, 'coupon', 100, 'active'),
(2, 'Avatar Khung Vàng Giới Hạn', 'Trang trí hồ sơ cá nhân đặc biệt', 500, 'avatar_frame', NULL, 'active');

SET FOREIGN_KEY_CHECKS = 1;
