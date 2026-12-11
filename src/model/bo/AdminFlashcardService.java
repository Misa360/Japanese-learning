package model.bo;

import model.dao.FlashcardDao;
import model.dao.FlashcardDeckDao;
import model.dao.FlashcardImportDao;
import model.dao.LevelDao;
import exception.NotFoundException;
import exception.ValidationException;
import model.bean.Flashcard;
import model.bean.FlashcardDeck;
import model.bean.FlashcardImportBatch;
import model.bean.Level;
import util.DbUtil;
import java.sql.*;
import java.util.*;


public class AdminFlashcardService {
    private final FlashcardDeckDao decks = new FlashcardDeckDao();
    private final FlashcardDao cards = new FlashcardDao();
    private final FlashcardImportDao imports = new FlashcardImportDao();
    private final LevelDao levels = new LevelDao();

    public List<FlashcardDeck> findDecks() { return DbUtil.read(decks::findSystemDecks); }
    public List<Level> levels() { return DbUtil.read(levels::findAll); }
    public FlashcardDeck deck(long id) { return DbUtil.read(c -> requireDeck(c,id)); }
    public List<Flashcard> cards(long deckId) { return DbUtil.read(c -> { requireDeck(c,deckId); return cards.findByDeck(c,deckId); }); }
    public Flashcard card(long deckId,long cardId) { return DbUtil.read(c -> { requireDeck(c,deckId); Flashcard f=cards.findAdminById(c,deckId,cardId); if(f==null)throw new NotFoundException("Không tìm thấy thẻ"); return f; }); }
    public List<FlashcardImportBatch> importHistory(long deckId) { return DbUtil.read(c -> { requireDeck(c,deckId); return imports.findRecent(c,deckId); }); }

    public void saveDeck(FlashcardDeck d, Long actor) {
        if(d.getTitle()==null || d.getTitle().trim().isEmpty() || d.getTitle().trim().length()>200) throw new ValidationException("Tên bộ thẻ phải có từ 1 đến 200 ký tự");
        if(!Arrays.asList("active","archived").contains(d.getStatus())) throw new ValidationException("Trạng thái bộ thẻ không hợp lệ");
        d.setTitle(d.getTitle().trim()); if(d.getDescription()!=null && d.getDescription().trim().isEmpty()) d.setDescription(null);
        DbUtil.tx(c->{ if(d.getJlptLevelId()!=null && levels.findById(c,d.getJlptLevelId())==null)throw new ValidationException("Cấp độ JLPT không hợp lệ");
            if(d.getId()==0){d.setId(decks.createSystemDeck(c,d,actor)); audit(c,actor,"flashcard.deck.create","flashcard_deck",d.getId(),d.getTitle());}
            else {requireDeck(c,d.getId()); decks.updateSystemDeck(c,d); audit(c,actor,"flashcard.deck.update","flashcard_deck",d.getId(),d.getTitle());} return null; });
    }
    public void createDeckWithCards(FlashcardDeck d,String[] fronts,String[] backs,String[] notes,Long actor) {
        if(fronts==null||backs==null||fronts.length!=backs.length||fronts.length==0)throw new ValidationException("Thêm ít nhất một thẻ vào bộ thẻ");
        if(fronts.length>500)throw new ValidationException("Mỗi bộ thẻ tối đa 500 thẻ khi tạo");
        List<String[]> rows=new ArrayList<>();
        for(int i=0;i<fronts.length;i++){String f=fronts[i]==null?"":fronts[i].trim(),b=backs[i]==null?"":backs[i].trim(),n=notes!=null&&i<notes.length&&notes[i]!=null?notes[i].trim():"";if(f.isEmpty()&&b.isEmpty()&&n.isEmpty())continue;if(f.isEmpty()||b.isEmpty())throw new ValidationException("Thẻ "+(i+1)+": cần nhập cả mặt trước và mặt sau");if(f.length()>60000||b.length()>60000||n.length()>60000)throw new ValidationException("Thẻ "+(i+1)+" có nội dung quá dài");rows.add(new String[]{f,b,n});}
        if(rows.isEmpty())throw new ValidationException("Thêm ít nhất một thẻ hợp lệ vào bộ thẻ");
        if(d.getTitle()==null||d.getTitle().trim().isEmpty()||d.getTitle().trim().length()>200)throw new ValidationException("Tên bộ thẻ phải có từ 1 đến 200 ký tự");
        if(!Arrays.asList("active","archived").contains(d.getStatus()))throw new ValidationException("Trạng thái bộ thẻ không hợp lệ");
        d.setTitle(d.getTitle().trim());if(d.getDescription()!=null&&d.getDescription().trim().isEmpty())d.setDescription(null);
        DbUtil.tx(c->{if(d.getJlptLevelId()!=null&&levels.findById(c,d.getJlptLevelId())==null)throw new ValidationException("Cấp độ JLPT không hợp lệ");d.setId(decks.createSystemDeck(c,d,actor));int order=1;for(String[] row:rows)cards.create(c,d.getId(),row[0],row[1],row[2].isEmpty()?null:row[2],order++);audit(c,actor,"flashcard.deck.create","flashcard_deck",d.getId(),d.getTitle());return null;});
    }
    public void updateDeckWithCards(FlashcardDeck d,String[] ids,String[] fronts,String[] backs,String[] notes,Long actor) {
        if(fronts==null||fronts.length==0||fronts.length>500)throw new ValidationException("Bộ thẻ cần có từ 1 đến 500 thẻ");
        if(d.getTitle()==null||d.getTitle().trim().isEmpty()||d.getTitle().trim().length()>200)throw new ValidationException("Tên bộ thẻ phải có từ 1 đến 200 ký tự");
        if(d.getDescription()!=null&&d.getDescription().trim().length()>4000)throw new ValidationException("Mô tả bộ thẻ tối đa 4000 ký tự");
        if(!Arrays.asList("active","archived").contains(d.getStatus()))throw new ValidationException("Trạng thái bộ thẻ không hợp lệ");
        d.setTitle(d.getTitle().trim());if(d.getDescription()!=null&&d.getDescription().trim().isEmpty())d.setDescription(null);
        DbUtil.tx(c->{FlashcardDeck current=requireDeck(c,d.getId());if(d.getJlptLevelId()!=null&&levels.findById(c,d.getJlptLevelId())==null)throw new ValidationException("Cấp độ JLPT không hợp lệ");decks.updateSystemDeck(c,d);
            Set<Long> keep=new HashSet<>();int order=1,valid=0;
            for(int i=0;i<fronts.length;i++){String f=fronts[i]==null?"":fronts[i].trim(),b=backs!=null&&i<backs.length&&backs[i]!=null?backs[i].trim():"",n=notes!=null&&i<notes.length&&notes[i]!=null?notes[i].trim():"",raw=ids!=null&&i<ids.length?ids[i]:"";if(f.isEmpty()&&b.isEmpty()&&raw.isEmpty())continue;if(f.isEmpty()||b.isEmpty())throw new ValidationException("Thẻ "+(i+1)+": cần nhập cả mặt trước và mặt sau");if(f.length()>60000||b.length()>60000||n.length()>60000)throw new ValidationException("Thẻ "+(i+1)+" có nội dung quá dài");if(raw!=null&&!raw.isBlank()){long id;try{id=Long.parseLong(raw);}catch(NumberFormatException ex){throw new ValidationException("Mã thẻ không hợp lệ");}if(!keep.add(id))throw new ValidationException("Thẻ bị lặp trong biểu mẫu");Flashcard old=cards.findAdminById(c,d.getId(),id);if(old==null)throw new ValidationException("Thẻ không thuộc bộ thẻ này");Flashcard fcard=new Flashcard();fcard.setId(id);fcard.setDeckId(d.getId());fcard.setFrontContent(f);fcard.setBackContent(b);fcard.setExampleText(n.isEmpty()?null:n);fcard.setSortOrder(order);cards.updateAdmin(c,fcard);audit(c,actor,"flashcard.update","flashcard",id,f);}else{cards.create(c,d.getId(),f,b,n.isEmpty()?null:n,order);}order++;valid++;}
            if(valid==0)throw new ValidationException("Giữ lại ít nhất một thẻ");for(Flashcard old:cards.findByDeck(c,d.getId()))if(!keep.contains(old.getId())){if(cards.hasReviewHistory(c,old.getId()))throw new ValidationException("Không thể xóa thẻ đã có lịch sử ôn tập");cards.deleteAdmin(c,d.getId(),old.getId());}audit(c,actor,"flashcard.deck.update","flashcard_deck",d.getId(),d.getTitle());return null;});
    }
    public void saveCard(Flashcard f,Long actor) {
        cleanRequired(f.getFrontContent(),"Mặt trước"); cleanRequired(f.getBackContent(),"Mặt sau");
        if(f.getFrontContent().length()>60000 || f.getBackContent().length()>60000)throw new ValidationException("Nội dung thẻ quá dài");
        if(f.getSortOrder()<1)throw new ValidationException("Thứ tự phải lớn hơn 0");
        DbUtil.tx(c->{FlashcardDeck d=requireDeck(c,f.getDeckId());if(!"active".equals(d.getStatus()))throw new ValidationException("Không thể sửa thẻ trong bộ đã lưu trữ");
            if(f.getExampleText()!=null&&f.getExampleText().trim().isEmpty())f.setExampleText(null);
            if(f.getAudioUrl()!=null&&f.getAudioUrl().trim().isEmpty())f.setAudioUrl(null);
            if(f.getId()==0){f.setId(cards.create(c,f.getDeckId(),f.getFrontContent().trim(),f.getBackContent().trim(),f.getExampleText(),f.getSortOrder()));audit(c,actor,"flashcard.create","flashcard",f.getId(),f.getFrontContent());}
            else{if(cards.findAdminById(c,f.getDeckId(),f.getId())==null)throw new NotFoundException("Không tìm thấy thẻ");cards.updateAdmin(c,f);audit(c,actor,"flashcard.update","flashcard",f.getId(),f.getFrontContent());}return null;});
    }
    public void deleteCard(long deckId,long cardId,Long actor) {
        DbUtil.tx(c->{FlashcardDeck d=requireDeck(c,deckId);if(!"active".equals(d.getStatus()))throw new ValidationException("Không thể xóa thẻ trong bộ đã lưu trữ");
            if(cards.findAdminById(c,deckId,cardId)==null)throw new NotFoundException("Không tìm thấy thẻ");
            if(cards.hasReviewHistory(c,cardId))throw new ValidationException("Thẻ đã có lịch sử ôn tập nên không thể xóa. Hãy lưu trữ cả bộ thẻ nếu cần ngừng sử dụng.");
            if(cards.deleteAdmin(c,deckId,cardId)==0)throw new NotFoundException("Không tìm thấy thẻ");audit(c,actor,"flashcard.delete","flashcard",cardId,"Xóa thẻ chưa có lịch sử ôn tập");return null;});
    }

    public FlashcardImportBatch importLines(long deckId,String source,String sourceName,Long actor) {
        if(source==null || source.trim().isEmpty())throw new ValidationException("Hãy dán nội dung hoặc chọn tệp CSV");
        String[] lines=source.replace("\r\n","\n").replace('\r','\n').split("\n");
        if(lines.length>1000)throw new ValidationException("Mỗi lần chỉ nhập tối đa 1.000 dòng");
        List<String[]> valid=new ArrayList<>(); List<String> errors=new ArrayList<>(); int total=0;
        for(int i=0;i<lines.length;i++){String line=lines[i].trim();if(line.isEmpty()||line.startsWith("#"))continue;total++;
            String[] cols=parseLine(line); if(cols==null||cols.length<2||cols.length>3||cols[0].trim().isEmpty()||cols[1].trim().isEmpty()) {errors.add("Dòng "+(i+1)+": cần mặt trước ; mặt sau ; ví dụ (ví dụ tùy chọn)");continue;}
            if(cols[0].trim().length()>60000||cols[1].trim().length()>60000){errors.add("Dòng "+(i+1)+": nội dung quá dài");continue;}
            valid.add(new String[]{cols[0].trim(),cols[1].trim(),cols.length==3?cols[2].trim():null});
        }
        if(total==0)throw new ValidationException("Không tìm thấy dòng dữ liệu để nhập");
        final int rowCount=total; final List<String[]> accepted=valid; final List<String> rejected=errors;
        return DbUtil.tx(c->{FlashcardDeck d=requireDeck(c,deckId);if(!"active".equals(d.getStatus()))throw new ValidationException("Không thể nhập thẻ vào bộ đã lưu trữ");
            int order=decks.nextSortOrder(c,deckId);for(String[] row:accepted)cards.create(c,deckId,row[0],row[1],row[2],order++);
            long batchId=imports.insert(c,deckId,actor,sourceName,rowCount,accepted.size(),rejected);
            audit(c,actor,"flashcard.import","flashcard_import_batch",batchId,"Nhập "+accepted.size()+" thẻ; "+rejected.size()+" dòng lỗi");
            FlashcardImportBatch result=new FlashcardImportBatch();result.setId(batchId);result.setDeckId(deckId);result.setTotalRows(rowCount);result.setSuccessRows(accepted.size());result.setFailedRows(rejected.size());result.setErrorDetails(rejected);return result;});
    }

    private FlashcardDeck requireDeck(Connection c,long id)throws SQLException{FlashcardDeck d=decks.findSystemDeck(c,id);if(d==null)throw new NotFoundException("Không tìm thấy bộ thẻ hệ thống");return d;}
    private static String[] parseLine(String line){boolean quoted=false,hasSemicolon=false;for(int i=0;i<line.length();i++){char ch=line.charAt(i);if(ch=='"'){if(quoted&&i+1<line.length()&&line.charAt(i+1)=='"')i++;else quoted=!quoted;}else if(!quoted&&ch==';')hasSemicolon=true;}char delimiter=hasSemicolon?';':',';List<String> out=new ArrayList<>();StringBuilder cur=new StringBuilder();quoted=false;for(int i=0;i<line.length();i++){char ch=line.charAt(i);if(ch=='"'){if(quoted&&i+1<line.length()&&line.charAt(i+1)=='"'){cur.append('"');i++;}else quoted=!quoted;}else if(ch==delimiter&&!quoted){out.add(cur.toString());cur.setLength(0);}else cur.append(ch);}if(quoted)return null;out.add(cur.toString());return out.toArray(new String[0]);}
    private static void cleanRequired(String s,String label){if(s==null||s.trim().isEmpty())throw new ValidationException(label+" không được để trống");}
    private static void audit(Connection c,Long actor,String action,String entity,long id,String label)throws SQLException{try(PreparedStatement ps=c.prepareStatement("INSERT INTO audit_logs(actor_user_id,action,entity_type,entity_id,details) VALUES(?,?,?,?,JSON_OBJECT('title',?))")){if(actor==null)ps.setNull(1,Types.BIGINT);else ps.setLong(1,actor);ps.setString(2,action);ps.setString(3,entity);ps.setLong(4,id);ps.setString(5,label);ps.executeUpdate();}}
}
