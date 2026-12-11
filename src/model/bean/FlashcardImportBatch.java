package model.bean;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;


public class FlashcardImportBatch {
    private long id,deckId; private String sourceName; private int totalRows,successRows,failedRows; private List<String> errorDetails=new ArrayList<>(); private Timestamp createdAt;
    public long getId(){return id;} public void setId(long v){id=v;}
    public long getDeckId(){return deckId;} public void setDeckId(long v){deckId=v;}
    public String getSourceName(){return sourceName;} public void setSourceName(String v){sourceName=v;}
    public int getTotalRows(){return totalRows;} public void setTotalRows(int v){totalRows=v;}
    public int getSuccessRows(){return successRows;} public void setSuccessRows(int v){successRows=v;}
    public int getFailedRows(){return failedRows;} public void setFailedRows(int v){failedRows=v;}
    public List<String> getErrorDetails(){return errorDetails;} public void setErrorDetails(List<String> v){errorDetails=v==null?new ArrayList<>():v;}
    public Timestamp getCreatedAt(){return createdAt;} public void setCreatedAt(Timestamp v){createdAt=v;}
}
