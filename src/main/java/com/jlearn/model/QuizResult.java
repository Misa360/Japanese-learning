package com.jlearn.model;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class QuizResult {
    private Quiz quiz;
    private int totalQuestions;
    private int correctCount;
    private BigDecimal score = BigDecimal.ZERO;
    private boolean passed;
    private long coinsAwarded;
    private List<QuestionReview> reviews = new ArrayList<>();

    public Quiz getQuiz() { return quiz; }
    public void setQuiz(Quiz quiz) { this.quiz = quiz; }
    public int getTotalQuestions() { return totalQuestions; }
    public void setTotalQuestions(int totalQuestions) { this.totalQuestions = totalQuestions; }
    public int getCorrectCount() { return correctCount; }
    public void setCorrectCount(int correctCount) { this.correctCount = correctCount; }
    public BigDecimal getScore() { return score; }
    public void setScore(BigDecimal score) { this.score = score; }
    public boolean isPassed() { return passed; }
    public void setPassed(boolean passed) { this.passed = passed; }
    public long getCoinsAwarded() { return coinsAwarded; }
    public void setCoinsAwarded(long coinsAwarded) { this.coinsAwarded = coinsAwarded; }
    public List<QuestionReview> getReviews() { return reviews; }
    public void setReviews(List<QuestionReview> reviews) { this.reviews = reviews != null ? reviews : new ArrayList<>(); }

    public static class QuestionReview {
        private Question question;
        private Long selectedAnswerId;
        private String selectedAnswerText;
        private boolean correct;
        private String explanation;

        public Question getQuestion() { return question; }
        public void setQuestion(Question question) { this.question = question; }
        public Long getSelectedAnswerId() { return selectedAnswerId; }
        public void setSelectedAnswerId(Long selectedAnswerId) { this.selectedAnswerId = selectedAnswerId; }
        public String getSelectedAnswerText() { return selectedAnswerText; }
        public void setSelectedAnswerText(String selectedAnswerText) { this.selectedAnswerText = selectedAnswerText; }
        public boolean isCorrect() { return correct; }
        public void setCorrect(boolean correct) { this.correct = correct; }
        public String getExplanation() { return explanation; }
        public void setExplanation(String explanation) { this.explanation = explanation; }
    }
}
