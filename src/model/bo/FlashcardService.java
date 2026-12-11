package model.bo;

import model.dao.FlashcardDao;
import model.dao.FlashcardDeckDao;
import model.dao.FlashcardReviewDao;
import model.dao.FlashcardImportDao;
import model.dao.FlashcardLibraryDao;
import model.bean.FlashcardFolder;
import exception.NotFoundException;
import exception.ValidationException;
import model.bean.Flashcard;
import model.bean.FlashcardDeck;
import model.bean.FlashcardImportBatch;
import model.bean.FlashcardReview;
import util.DbUtil;

import java.util.List;
import java.util.ArrayList;
import java.util.Collections;


public class FlashcardService {
    private final FlashcardDeckDao deckDao = new FlashcardDeckDao();
    private final FlashcardDao flashcardDao = new FlashcardDao();
    private final FlashcardReviewDao reviewDao = new FlashcardReviewDao();
    private final FlashcardImportDao importDao = new FlashcardImportDao();
    private final FlashcardLibraryDao libraryDao = new FlashcardLibraryDao();

    public List<FlashcardDeck> decks(long userId, String search) {
        return DbUtil.read(c -> deckDao.findAvailable(c, userId, search));
    }

    public FlashcardDeck studyDeck(long userId, long deckId) {
        FlashcardDeck result = DbUtil.read(c -> {
            FlashcardDeck deck = deckDao.findAvailableById(c, userId, deckId);
            if (deck == null) throw new NotFoundException("Không tìm thấy bộ flashcard");
            boolean favorite=libraryDao.isFavoriteDeck(c,userId,deckId);
            deck.setFavorite(favorite);
            deck.setReviewable(deck.isOwnedBy(userId)||favorite);
            deck.setCardCount(flashcardDao.countByDeck(c, deckId));
            List<Flashcard> cards=flashcardDao.findUnseenByDeck(c,userId,deckId);
            cards.addAll(flashcardDao.findDueByDeck(c,userId,deckId));
            deck.setCards(cards);
            deck.setRecentReviews(reviewDao.recentByDeck(c, userId, deckId, 8));
            return deck;
        });
        DbUtil.tx(c -> { libraryDao.viewed(c,userId,deckId); return null; });
        return result;
    }

    public List<FlashcardFolder> folders(long userId,boolean shared){return DbUtil.read(c->libraryDao.folders(c,userId,shared));}
    public FlashcardFolder folder(long userId,long id){return DbUtil.read(c->libraryDao.folder(c,id,userId));}
    public List<FlashcardDeck> folderDecks(long userId,long id){return DbUtil.read(c->libraryDao.folderDecks(c,userId,id));}
    public List<FlashcardDeck> libraryDecks(long userId,boolean shared,String search){return DbUtil.read(c->libraryDao.decks(c,userId,shared,search));}
    public List<FlashcardFolder> sharedFolders(long userId,String level){return DbUtil.read(c->libraryDao.sharedFoldersByLevel(c,userId,level));}
    public List<FlashcardDeck> sharedDecks(long userId,String search,String level){return DbUtil.read(c->libraryDao.sharedDecksByLevel(c,userId,search,level));}
    public List<FlashcardDeck> recentDecks(long userId){return DbUtil.read(c->libraryDao.recent(c,userId));}
    public List<FlashcardFolder> favoriteFolders(long userId){return DbUtil.read(c->libraryDao.favoriteFolders(c,userId));}
    public List<FlashcardDeck> favoriteDecks(long userId){return DbUtil.read(c->libraryDao.favoriteDecks(c,userId));}
    public List<FlashcardDeck> favoriteSharedDecks(long userId){List<FlashcardDeck> out=new ArrayList<>();for(FlashcardDeck d:favoriteDecks(userId))if(d.getUserId()==null||d.getUserId().longValue()!=userId)out.add(d);return out;}
    public long createFolder(long userId,String title,String description,String level){String t=title==null?"":title.trim();String d=description==null?"":description.trim();String l=level==null?"":level.trim().toUpperCase(java.util.Locale.ROOT);if(t.isEmpty()||t.length()>200)throw new ValidationException("Tên thư mục cần từ 1 đến 200 ký tự");if(d.length()>4000)throw new ValidationException("Mô tả thư mục tối đa 4000 ký tự");if(!l.isEmpty()&&!java.util.Arrays.asList("N1","N2","N3","N4","N5").contains(l))throw new ValidationException("Cấp độ JLPT không hợp lệ");return DbUtil.tx(c->libraryDao.createFolder(c,userId,t,d,l));}
    public long createDeckInFolder(long userId,long folderId,String title,String description,String level,String[] fronts,String[] backs,String[] notes){return createOwnedDeck(userId,folderId,title,description,level,fronts,backs,notes);}
    public long createOwnedDeck(long userId,Long folderId,String title,String description,String level,String[] fronts,String[] backs,String[] notes){
        String t=title==null?"":title.trim(),d=description==null?"":description.trim(),l=level==null?"":level.trim().toUpperCase(java.util.Locale.ROOT);
        if(t.isEmpty()||t.length()>200)throw new ValidationException("Tên bộ thẻ cần từ 1 đến 200 ký tự");if(d.length()>4000)throw new ValidationException("Mô tả bộ thẻ tối đa 4000 ký tự");if(!java.util.Arrays.asList("N1","N2","N3","N4","N5").contains(l))throw new ValidationException("Hãy chọn cấp độ JLPT");
        List<String[]> cards=new ArrayList<>();int n=fronts==null?0:fronts.length;if(n>200)throw new ValidationException("Mỗi bộ thẻ tối đa 200 thẻ khi tạo");
        for(int i=0;i<n;i++){String f=fronts[i]==null?"":fronts[i].trim(),b=backs!=null&&i<backs.length&&backs[i]!=null?backs[i].trim():"",note=notes!=null&&i<notes.length&&notes[i]!=null?notes[i].trim():"";if(f.isEmpty()&&b.isEmpty())continue;if(f.isEmpty()||b.isEmpty())throw new ValidationException("Mỗi thẻ cần có cả mặt trước và mặt sau");if(f.length()>10000||b.length()>10000||note.length()>10000)throw new ValidationException("Nội dung mỗi thẻ tối đa 10.000 ký tự");cards.add(new String[]{f,b,note});}
        if(cards.isEmpty())throw new ValidationException("Hãy thêm ít nhất một thẻ trước khi lưu");
        return DbUtil.tx(c->{long id=libraryDao.createDeck(c,userId,folderId,t,d,l);int order=1;for(String[] card:cards)flashcardDao.create(c,id,card[0],card[1],card[2],order++);return id;});
    }
    public long copyDeckToFolder(long userId,long sourceDeckId,long folderId){return DbUtil.tx(c->{FlashcardDeck source=deckDao.findAvailableById(c,userId,sourceDeckId);if(source==null)throw new NotFoundException("Không tìm thấy bộ thẻ chia sẻ");if(source.isOwnedBy(userId))throw new ValidationException("Bộ thẻ của bạn đã nằm trong thư viện cá nhân");long copy=libraryDao.copyDeckToFolder(c,userId,sourceDeckId,folderId);flashcardDao.copyDeckCards(c,sourceDeckId,copy);return copy;});}
    public void setFolderVisibility(long userId,long folderId,String visibility){if(!"public".equals(visibility)&&!"private".equals(visibility))throw new ValidationException("Chế độ chia sẻ không hợp lệ");DbUtil.tx(c->{libraryDao.visibility(c,userId,folderId,visibility);return null;});}
    public void updateFolder(long userId,long folderId,String title,String description){String t=title==null?"":title.trim(),d=description==null?"":description.trim();if(t.isEmpty()||t.length()>200)throw new ValidationException("Tên thư mục cần từ 1 đến 200 ký tự");if(d.length()>4000)throw new ValidationException("Mô tả thư mục tối đa 4000 ký tự");DbUtil.tx(c->{libraryDao.updateFolder(c,userId,folderId,t,d);return null;});}
    public void moveOwnedDeck(long userId,long deckId,Long folderId){DbUtil.tx(c->{libraryDao.moveDeck(c,userId,deckId,folderId);return null;});}
    public void setDeckVisibility(long userId,long deckId,String visibility){if(!"public".equals(visibility)&&!"private".equals(visibility))throw new ValidationException("Chế độ chia sẻ không hợp lệ");DbUtil.tx(c->{libraryDao.deckVisibility(c,userId,deckId,visibility);return null;});}
    public FlashcardDeck editableDeck(long userId,long deckId){return DbUtil.read(c->{FlashcardDeck deck=libraryDao.decks(c,userId,false,"").stream().filter(d->d.getId()==deckId).findFirst().orElse(null);if(deck==null)throw new NotFoundException("Không tìm thấy bộ thẻ của bạn");deck.setCards(flashcardDao.findByDeck(c,deckId));return deck;});}
    public void updateOwnedDeck(long userId,long deckId,String title,String description,String level,String[] cardIds,String[] fronts,String[] backs,String[] notes){
        String t=title==null?"":title.trim(),d=description==null?"":description.trim(),l=level==null?"":level.trim().toUpperCase(java.util.Locale.ROOT);if(t.isEmpty()||t.length()>200)throw new ValidationException("Tên bộ thẻ cần từ 1 đến 200 ký tự");if(d.length()>4000)throw new ValidationException("Mô tả bộ thẻ tối đa 4000 ký tự");if(!java.util.Arrays.asList("N1","N2","N3","N4","N5").contains(l))throw new ValidationException("Hãy chọn cấp độ JLPT");int n=fronts==null?0:fronts.length;if(n>200)throw new ValidationException("Mỗi bộ thẻ tối đa 200 thẻ");
        DbUtil.tx(c->{FlashcardDeck owned=libraryDao.decks(c,userId,false,"").stream().filter(x->x.getId()==deckId).findFirst().orElse(null);if(owned==null)throw new NotFoundException("Không tìm thấy bộ thẻ của bạn");libraryDao.updateDeck(c,userId,deckId,t,d,l);java.util.Set<Long> keep=new java.util.HashSet<>();int order=1,valid=0;for(int i=0;i<n;i++){String f=fronts[i]==null?"":fronts[i].trim(),b=backs!=null&&i<backs.length&&backs[i]!=null?backs[i].trim():"",note=notes!=null&&i<notes.length&&notes[i]!=null?notes[i].trim():"";String raw=cardIds!=null&&i<cardIds.length?cardIds[i]:"";if(f.isEmpty()&&b.isEmpty()&&raw.isEmpty())continue;if(f.isEmpty()||b.isEmpty())throw new ValidationException("Mỗi thẻ cần có cả mặt trước và mặt sau");if(f.length()>10000||b.length()>10000||note.length()>10000)throw new ValidationException("Nội dung mỗi thẻ tối đa 10.000 ký tự");Flashcard card=new Flashcard();card.setDeckId(deckId);card.setFrontContent(f);card.setBackContent(b);card.setExampleText(note);card.setSortOrder(order++);if(raw!=null&&!raw.isBlank()){long id;try{id=Long.parseLong(raw);}catch(NumberFormatException e){throw new ValidationException("Mã thẻ không hợp lệ");}if(!keep.add(id))throw new ValidationException("Thẻ bị lặp trong biểu mẫu");Flashcard old=flashcardDao.findAdminById(c,deckId,id);if(old==null)throw new ValidationException("Thẻ không thuộc bộ thẻ này");card.setId(id);flashcardDao.updateAdmin(c,card);}else flashcardDao.create(c,deckId,f,b,note,card.getSortOrder());valid++;}if(valid==0)throw new ValidationException("Hãy giữ lại ít nhất một thẻ");for(Flashcard old:flashcardDao.findByDeck(c,deckId)){if(!keep.contains(old.getId())){if(cardIds!=null&&java.util.Arrays.asList(cardIds).contains(String.valueOf(old.getId())))continue;if(flashcardDao.hasReviewHistory(c,old.getId()))throw new ValidationException("Không thể xoá thẻ đã có lịch sử học. Hãy xoá thủ công thẻ chưa học trước.");flashcardDao.deleteAdmin(c,deckId,old.getId());}}return null;});
    }
    public void deleteOwnedFolder(long userId,long folderId){DbUtil.tx(c->{libraryDao.deleteOwnedFolder(c,userId,folderId);return null;});}
    public void archiveOwnedDeck(long userId,long deckId){DbUtil.tx(c->{libraryDao.archiveOwnedDeck(c,userId,deckId);return null;});}
    public void toggleFavorite(long userId,String type,long id){if(!"folder".equals(type)&&!"deck".equals(type))throw new ValidationException("Loại mục yêu thích không hợp lệ");DbUtil.tx(c->{libraryDao.toggleFavorite(c,userId,type,id);return null;});}
    
    public FlashcardDeck dueDeck(long userId){return DbUtil.read(c->{FlashcardDeck due=new FlashcardDeck();due.setId(0);due.setTitle("Từ vựng đến hạn");due.setDescription("Thẻ đã học trong bộ cá nhân hoặc bộ chia sẻ bạn đã lưu");due.setReviewable(true);List<Flashcard> cards=new ArrayList<>();for(FlashcardDeck d:deckDao.findAvailable(c,userId,"")){if(d.isOwnedBy(userId)||libraryDao.isFavoriteDeck(c,userId,d.getId()))cards.addAll(flashcardDao.findDueByDeck(c,userId,d.getId()));}due.setCards(cards);due.setCardCount(cards.size());due.setDueCount(cards.size());return due;});}
    public List<Flashcard> gameCards(long userId,List<Long> deckIds,String gameType,int requestedCount){
        if(!java.util.Arrays.asList("quiz","match","truefalse").contains(gameType))throw new ValidationException("Trò chơi không hợp lệ");
        if(deckIds==null||deckIds.isEmpty()||deckIds.size()>30)throw new ValidationException("Hãy chọn từ 1 đến 30 bộ thẻ");
        if(requestedCount<5||requestedCount>30)throw new ValidationException("Mỗi lượt cần chọn từ 5 đến 30 từ");
        return DbUtil.read(c->{List<Flashcard> pool=new ArrayList<>();java.util.Set<Long> unique=new java.util.HashSet<>();for(Long id:deckIds){if(id==null||!unique.add(id))continue;FlashcardDeck deck=deckDao.findAvailableById(c,userId,id);if(deck==null)throw new NotFoundException("Không tìm thấy bộ thẻ đã chọn");if(!deck.isOwnedBy(userId)&&!libraryDao.isFavoriteDeck(c,userId,id))throw new NotFoundException("Bộ thẻ chia sẻ cần được yêu thích trước khi chơi");pool.addAll(flashcardDao.findByDeck(c,id));}if(pool.size()<5)throw new ValidationException("Các bộ thẻ đã chọn cần có ít nhất 5 từ để bắt đầu trò chơi");Collections.shuffle(pool);return new ArrayList<>(pool.subList(0,Math.min(requestedCount,pool.size())));});
    }

    public long createDeck(long userId, String title, String description) {
        String cleanTitle = title == null ? "" : title.trim();
        String cleanDescription = description == null ? "" : description.trim();
        if (cleanTitle.isEmpty() || cleanTitle.length() > 200) {
            throw new ValidationException("Tên bộ thẻ cần từ 1 đến 200 ký tự");
        }
        if (cleanDescription.length() > 4000) throw new ValidationException("Mô tả bộ thẻ tối đa 4000 ký tự");
        return DbUtil.tx(c -> deckDao.create(c, userId, cleanTitle, cleanDescription));
    }

    public long addCard(long userId, long deckId, String front, String back, String example) {
        String cleanFront = front == null ? "" : front.trim();
        String cleanBack = back == null ? "" : back.trim();
        String cleanExample = example == null ? "" : example.trim();
        if (cleanFront.isEmpty() || cleanFront.length() > 10000) {
            throw new ValidationException("Mặt trước cần từ 1 đến 10000 ký tự");
        }
        if (cleanBack.isEmpty() || cleanBack.length() > 10000) {
            throw new ValidationException("Mặt sau cần từ 1 đến 10000 ký tự");
        }
        if (cleanExample.length() > 10000) throw new ValidationException("Ví dụ tối đa 10000 ký tự");
        return DbUtil.tx(c -> {
            if (deckDao.findOwned(c, userId, deckId) == null) {
                throw new NotFoundException("Chỉ chủ bộ thẻ mới được thêm flashcard");
            }
            int order = deckDao.nextSortOrder(c, deckId);
            return flashcardDao.create(c, deckId, cleanFront, cleanBack, cleanExample, order);
        });
    }

    
    public FlashcardImportBatch importCards(long userId,long deckId,String source,String sourceName) {
        if(source==null||source.trim().isEmpty())throw new ValidationException("Hãy dán danh sách hoặc chọn tệp CSV");
        String[] lines=source.replace("\r\n","\n").replace('\r','\n').split("\n");
        if(lines.length>1000)throw new ValidationException("Mỗi lần chỉ nhập tối đa 1.000 dòng");
        List<String[]> valid=new ArrayList<>();List<String> errors=new ArrayList<>();int total=0;
        for(int i=0;i<lines.length;i++){
            String line=lines[i].trim();if(line.isEmpty()||line.startsWith("#"))continue;total++;
            String[] cols=parseImportLine(line);
            if(cols==null||cols.length<2||cols.length>3||cols[0].trim().isEmpty()||cols[1].trim().isEmpty()){errors.add("Dòng "+(i+1)+": cần mặt trước ; mặt sau ; ví dụ (ví dụ tùy chọn)");continue;}
            if(cols[0].trim().length()>10000||cols[1].trim().length()>10000||(cols.length==3&&cols[2].trim().length()>10000)){errors.add("Dòng "+(i+1)+": nội dung vượt quá 10.000 ký tự");continue;}
            valid.add(new String[]{cols[0].trim(),cols[1].trim(),cols.length==3?cols[2].trim():null});
        }
        if(total==0)throw new ValidationException("Không tìm thấy dòng dữ liệu để nhập");
        final int totalRows=total;final List<String[]> accepted=valid;final List<String> rejected=errors;
        return DbUtil.tx(c->{
            if(deckDao.findOwned(c,userId,deckId)==null)throw new NotFoundException("Chỉ chủ bộ thẻ cá nhân mới được nhập thẻ");
            int order=deckDao.nextSortOrder(c,deckId);for(String[] row:accepted)flashcardDao.create(c,deckId,row[0],row[1],row[2],order++);
            long batchId=importDao.insert(c,deckId,userId,sourceName,totalRows,accepted.size(),rejected);
            FlashcardImportBatch result=new FlashcardImportBatch();result.setId(batchId);result.setDeckId(deckId);result.setTotalRows(totalRows);result.setSuccessRows(accepted.size());result.setFailedRows(rejected.size());result.setErrorDetails(rejected);return result;
        });
    }

    private static String[] parseImportLine(String line){
        boolean quoted=false,hasSemicolon=false;
        for(int i=0;i<line.length();i++){char ch=line.charAt(i);if(ch=='"'){if(quoted&&i+1<line.length()&&line.charAt(i+1)=='"')i++;else quoted=!quoted;}else if(!quoted&&ch==';')hasSemicolon=true;}
        char delimiter=hasSemicolon?';':',';List<String> fields=new ArrayList<>();StringBuilder field=new StringBuilder();quoted=false;
        for(int i=0;i<line.length();i++){char ch=line.charAt(i);if(ch=='"'){if(quoted&&i+1<line.length()&&line.charAt(i+1)=='"'){field.append('"');i++;}else quoted=!quoted;}else if(ch==delimiter&&!quoted){fields.add(field.toString());field.setLength(0);}else field.append(ch);}
        if(quoted)return null;fields.add(field.toString());return fields.toArray(new String[0]);
    }

    
    public int review(long userId, long deckId, long cardId, int rating) {
        if (rating < 1 || rating > 4) throw new ValidationException("Mức đánh giá không hợp lệ");
        return DbUtil.tx(c -> {
            FlashcardDeck reviewDeck=deckDao.findAvailableById(c,userId,deckId);
            if(reviewDeck==null)throw new NotFoundException("Không tìm thấy bộ flashcard");
            if(!reviewDeck.isOwnedBy(userId)&&!libraryDao.isFavoriteDeck(c,userId,deckId))throw new ValidationException("Hãy yêu thích bộ thẻ hoặc thêm bản sao vào thư mục của bạn trước khi đánh giá");
            Flashcard card = flashcardDao.findById(c, userId, cardId);
            if (card == null || card.getDeckId() != deckId) throw new NotFoundException("Không tìm thấy flashcard");
            if (!flashcardDao.isDue(c, userId, cardId)) throw new ValidationException("Thẻ này chưa đến hạn ôn tập");

            int repetitions = card.getRepetitionCount();
            int previousInterval = card.getIntervalDays();
            double ease = card.getEaseFactor();
            int interval;
            if (rating == 1) {
                repetitions = 0;
                interval = 0; 
                ease = Math.max(1.3, ease - 0.20);
            } else {
                if (rating == 2) {
                    interval = repetitions == 0 ? 1 : Math.max(1, (int) Math.ceil(Math.max(1, previousInterval) * 1.2));
                    ease = Math.max(1.3, ease - 0.15);
                } else if (rating == 3) {
                    interval = repetitions == 0 ? 1 : (repetitions == 1 ? 6 : Math.max(1, (int) Math.round(previousInterval * ease)));
                } else {
                    interval = repetitions == 0 ? 4 : Math.max(1, (int) Math.round(Math.max(1, previousInterval) * ease * 1.3));
                    ease += 0.15;
                }
                repetitions++;
            }
            reviewDao.saveState(c, userId, cardId, repetitions, interval, ease);
            reviewDao.insert(c, userId, cardId, rating, interval, ease);
            return interval;
        });
    }
}
