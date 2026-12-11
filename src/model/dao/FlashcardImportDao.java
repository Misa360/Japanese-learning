package model.dao;

import model.bean.FlashcardImportBatch;
import java.sql.*;
import java.util.*;


public class FlashcardImportDao {
    public long insert(Connection c,long deckId,Long actor,String source,int total,int success,List<String> errors)throws SQLException{
        String sql="INSERT INTO flashcard_import_batches(deck_id,imported_by,source_name,total_rows,success_rows,failed_rows,error_details) VALUES(?,?,?,?,?,?,?)";
        try(PreparedStatement ps=c.prepareStatement(sql,Statement.RETURN_GENERATED_KEYS)){ps.setLong(1,deckId);if(actor==null)ps.setNull(2,Types.BIGINT);else ps.setLong(2,actor);if(source==null||source.trim().isEmpty())ps.setNull(3,Types.VARCHAR);else ps.setString(3,source.substring(0,Math.min(255,source.length())));ps.setInt(4,total);ps.setInt(5,success);ps.setInt(6,errors.size());if(errors.isEmpty())ps.setNull(7,Types.VARCHAR);else ps.setString(7,toJson(errors));ps.executeUpdate();try(ResultSet rs=ps.getGeneratedKeys()){if(!rs.next())throw new SQLException("Khong tao duoc lich su nhap");return rs.getLong(1);}}
    }
    public List<FlashcardImportBatch> findRecent(Connection c,long deckId)throws SQLException{List<FlashcardImportBatch> out=new ArrayList<>();try(PreparedStatement ps=c.prepareStatement("SELECT id,deck_id,source_name,total_rows,success_rows,failed_rows,error_details,created_at FROM flashcard_import_batches WHERE deck_id=? ORDER BY created_at DESC,id DESC LIMIT 20")){ps.setLong(1,deckId);try(ResultSet rs=ps.executeQuery()){while(rs.next()){FlashcardImportBatch b=new FlashcardImportBatch();b.setId(rs.getLong("id"));b.setDeckId(rs.getLong("deck_id"));b.setSourceName(rs.getString("source_name"));b.setTotalRows(rs.getInt("total_rows"));b.setSuccessRows(rs.getInt("success_rows"));b.setFailedRows(rs.getInt("failed_rows"));b.setErrorDetails(parseJson(rs.getString("error_details")));b.setCreatedAt(rs.getTimestamp("created_at"));out.add(b);}}}return out;}
    private static String toJson(List<String> values){StringBuilder b=new StringBuilder("[");for(int i=0;i<values.size();i++){if(i>0)b.append(',');b.append('"');for(char ch:values.get(i).toCharArray()){if(ch=='"'||ch=='\\')b.append('\\');if(ch=='\n')b.append("\\n");else if(ch=='\r')b.append("\\r");else b.append(ch);}b.append('"');}return b.append(']').toString();}
    private static List<String> parseJson(String json){List<String> out=new ArrayList<>();if(json==null||json.length()<2)return out;StringBuilder b=new StringBuilder();boolean quoted=false,escape=false;for(int i=1;i<json.length()-1;i++){char ch=json.charAt(i);if(escape){b.append(ch=='n'?'\n':ch=='r'?'\r':ch);escape=false;}else if(ch=='\\')escape=true;else if(ch=='"'){if(quoted){out.add(b.toString());b.setLength(0);}quoted=!quoted;}else if(quoted)b.append(ch);}return out;}
}
