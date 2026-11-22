-- ALTER TABLE quizzes
--     ADD COLUMN exam_period DATE NULL AFTER jlpt_level_id,
--     ADD INDEX idx_quizzes_mock_period (quiz_type, exam_period, jlpt_level_id, status),
--     ADD CONSTRAINT chk_quizzes_exam_period CHECK (quiz_type = 'jlpt_mock' OR exam_period IS NULL);
ALTER TABLE quiz_sections
    DROP CONSTRAINT chk_quiz_sections_type;

ALTER TABLE quiz_sections
    ADD CONSTRAINT chk_quiz_sections_type CHECK (
        section_type IN ('vocabulary', 'kanji', 'vocab_kanji', 'grammar', 'reading', 'listening', 'other')
    );
