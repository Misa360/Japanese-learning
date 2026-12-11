package model.bean;

import java.util.ArrayList;
import java.util.List;


public class FlashcardDeck {
    private long id;
    private Long userId;
    private Long folderId;
    private String title;
    private String description;
    private Long jlptLevelId;
    private String levelCode;
    private String visibility;
    private String status = "active";
    private int cardCount;
    private int dueCount;
    private List<Flashcard> cards = new ArrayList<>();
    private List<FlashcardReview> recentReviews = new ArrayList<>();
    private boolean favorite;
    private boolean reviewable;
    private java.sql.Timestamp createdAt;
    private String ownerName;

    public long getId() { return id; }
    public void setId(long id) { this.id = id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Long getFolderId() { return folderId; }
    public void setFolderId(Long folderId) { this.folderId = folderId; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public Long getJlptLevelId() { return jlptLevelId; }
    public void setJlptLevelId(Long jlptLevelId) { this.jlptLevelId = jlptLevelId; }
    public String getLevelCode() { return levelCode; }
    public void setLevelCode(String levelCode) { this.levelCode = levelCode; }
    public String getVisibility() { return visibility; }
    public void setVisibility(String visibility) { this.visibility = visibility; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public int getCardCount() { return cardCount; }
    public void setCardCount(int cardCount) { this.cardCount = cardCount; }
    public int getDueCount() { return dueCount; }
    public void setDueCount(int dueCount) { this.dueCount = dueCount; }
    public List<Flashcard> getCards() { return cards; }
    public void setCards(List<Flashcard> cards) { this.cards = cards; }
    public List<FlashcardReview> getRecentReviews() { return recentReviews; }
    public void setRecentReviews(List<FlashcardReview> recentReviews) { this.recentReviews = recentReviews; }
    public boolean isFavorite() { return favorite; }
    public void setFavorite(boolean favorite) { this.favorite = favorite; }
    public boolean isReviewable() { return reviewable; }
    public void setReviewable(boolean reviewable) { this.reviewable = reviewable; }
    public java.sql.Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(java.sql.Timestamp createdAt) { this.createdAt = createdAt; }
    public String getOwnerName() { return ownerName; }
    public void setOwnerName(String ownerName) { this.ownerName = ownerName; }
    public boolean isOwnedBy(long uid) { return userId != null && userId.longValue() == uid; }
}
