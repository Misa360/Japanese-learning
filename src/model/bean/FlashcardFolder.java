package model.bean;


public class FlashcardFolder {
    private long id;
    private long userId;
    private String title;
    private String description;
    private Long jlptLevelId;
    private String levelCode;
    private String visibility = "private";
    private int deckCount;
    private int cardCount;
    private boolean favorite;
    private String ownerName;

    public long getId(){return id;} public void setId(long v){id=v;}
    public long getUserId(){return userId;} public void setUserId(long v){userId=v;}
    public String getTitle(){return title;} public void setTitle(String v){title=v;}
    public String getDescription(){return description;} public void setDescription(String v){description=v;}
    public Long getJlptLevelId(){return jlptLevelId;} public void setJlptLevelId(Long v){jlptLevelId=v;}
    public String getLevelCode(){return levelCode;} public void setLevelCode(String v){levelCode=v;}
    public String getVisibility(){return visibility;} public void setVisibility(String v){visibility=v;}
    public int getDeckCount(){return deckCount;} public void setDeckCount(int v){deckCount=v;}
    public int getCardCount(){return cardCount;} public void setCardCount(int v){cardCount=v;}
    public boolean isFavorite(){return favorite;} public void setFavorite(boolean v){favorite=v;}
    public String getOwnerName(){return ownerName;} public void setOwnerName(String v){ownerName=v;}
}
