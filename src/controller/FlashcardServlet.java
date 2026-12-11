package controller;

import exception.ValidationException;
import model.bean.FlashcardDeck;
import model.bean.FlashcardFolder;
import model.bo.FlashcardService;
import util.Flash;
import util.WebUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.Part;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;


@WebServlet(urlPatterns = {"/practice/flashcards", "/practice/flashcards/*"})
@MultipartConfig(maxFileSize=2L*1024*1024,maxRequestSize=3L*1024*1024)
public class FlashcardServlet extends BaseServlet {
    private final FlashcardService flashcards = new FlashcardService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, javax.servlet.ServletException {
        long userId = requireUserId(req);
        String path = req.getPathInfo();
        if (path == null || path.isEmpty() || "/".equals(path)) {
            req.setAttribute("recentDecks",flashcards.recentDecks(userId));
            req.setAttribute("myFolders",flashcards.folders(userId,false));
            req.setAttribute("dueDeck",flashcards.dueDeck(userId));
            forward(req, resp, "practice/flashcard_decks.jsp");
            return;
        }
        String[] segments = path.split("/");
        if(segments.length==2 && "room".equals(segments[1])){req.setAttribute("myGameDecks",flashcards.libraryDecks(userId,false,""));req.setAttribute("myGameFolders",flashcards.folders(userId,false));req.setAttribute("favoriteSharedDecks",flashcards.favoriteSharedDecks(userId));forward(req,resp,"practice/flashcard_room.jsp");return;}
        if(segments.length==3 && "room".equals(segments[1]) && "start".equals(segments[2]))throw new ValidationException("Hãy chọn trò chơi và bộ thẻ để bắt đầu");
        if(segments.length==2 && "mine".equals(segments[1])){String q=req.getParameter("q")==null?"":req.getParameter("q").trim(),level=req.getParameter("level")==null?"":req.getParameter("level").trim().toUpperCase(java.util.Locale.ROOT),tab="folders".equals(req.getParameter("tab"))?"folders":"decks";if(!level.isEmpty()&&!java.util.Arrays.asList("N1","N2","N3","N4","N5").contains(level))throw new ValidationException("Cấp độ JLPT không hợp lệ");java.util.List<FlashcardFolder> folders=flashcards.folders(userId,false);java.util.List<FlashcardDeck> decks=flashcards.libraryDecks(userId,false,q);if(!q.isEmpty())folders.removeIf(f->!f.getTitle().toLowerCase(java.util.Locale.ROOT).contains(q.toLowerCase(java.util.Locale.ROOT)));if(!level.isEmpty()){folders.removeIf(f->!level.equals(f.getLevelCode()));decks.removeIf(d->!level.equals(d.getLevelCode()));}req.setAttribute("folders",folders);req.setAttribute("decks",decks);req.setAttribute("search",q);req.setAttribute("level",level);req.setAttribute("tab",tab);req.setAttribute("myFolders",flashcards.folders(userId,false));String view=req.getParameter("view");String edit=req.getParameter("editDeckId");if(edit!=null&&!edit.isBlank()){FlashcardDeck editable=flashcards.editableDeck(userId,parseId(edit));req.setAttribute("editDeck",editable);req.setAttribute("view","form");}else {req.setAttribute("view",view==null?"list":view);String folderRaw=req.getParameter("folder_id");if("form".equals(view)&&folderRaw!=null&&!folderRaw.isBlank()){long targetId=parseId(folderRaw);FlashcardFolder target=flashcards.folder(userId,targetId);if(target==null)throw new ValidationException("Không tìm thấy thư mục");req.setAttribute("targetFolderId",targetId);req.setAttribute("deckFormBack",req.getContextPath()+"/practice/flashcards/folders/"+targetId);}}forward(req,resp,"practice/flashcard_mine.jsp");return;}
        if(segments.length==2 && "shared".equals(segments[1])){String level=req.getParameter("level");level=level==null?"":level.trim().toUpperCase(java.util.Locale.ROOT);if(!level.isEmpty()&&!java.util.Arrays.asList("N1","N2","N3","N4","N5").contains(level))throw new ValidationException("Cấp độ JLPT không hợp lệ");String q=req.getParameter("q")==null?"":req.getParameter("q").trim(),tab="folders".equals(req.getParameter("tab"))?"folders":"decks";int page;try{page=Math.max(1,Integer.parseInt(req.getParameter("page")));}catch(RuntimeException e){page=1;}java.util.List<FlashcardFolder> folders=flashcards.sharedFolders(userId,"folders".equals(tab)?"":level);if(!q.isEmpty()){String needle=q.toLowerCase(java.util.Locale.ROOT);folders.removeIf(f->!(f.getTitle().toLowerCase(java.util.Locale.ROOT).contains(needle)||(f.getOwnerName()!=null&&f.getOwnerName().toLowerCase(java.util.Locale.ROOT).contains(needle))));}java.util.List<FlashcardDeck> decks=flashcards.sharedDecks(userId,q,level);req.setAttribute("folderTotal",folders.size());req.setAttribute("deckTotal",decks.size());java.util.List<?> selected="folders".equals(tab)?folders:decks;int pageSize=12,pages=Math.max(1,(selected.size()+pageSize-1)/pageSize);if(page>pages)page=pages;int from=Math.min((page-1)*pageSize,selected.size()),to=Math.min(from+pageSize,selected.size());java.util.List<?> pageItems=new java.util.ArrayList<>(selected.subList(from,to));req.setAttribute("folders", "folders".equals(tab)?pageItems:java.util.Collections.emptyList());req.setAttribute("decks", "decks".equals(tab)?pageItems:java.util.Collections.emptyList());req.setAttribute("search",q);req.setAttribute("level",level);req.setAttribute("tab",tab);req.setAttribute("page",page);req.setAttribute("pages",pages);req.setAttribute("myFolders",flashcards.folders(userId,false));forward(req,resp,"practice/flashcard_shared.jsp");return;}
        if(segments.length==2 && "favorites".equals(segments[1])){String q=req.getParameter("q")==null?"":req.getParameter("q").trim(),level=req.getParameter("level")==null?"":req.getParameter("level").trim().toUpperCase(java.util.Locale.ROOT),tab="folders".equals(req.getParameter("tab"))?"folders":"decks";if(!level.isEmpty()&&!java.util.Arrays.asList("N1","N2","N3","N4","N5").contains(level))throw new ValidationException("Cấp độ JLPT không hợp lệ");java.util.List<FlashcardFolder> folders=flashcards.favoriteFolders(userId);java.util.List<FlashcardDeck> decks=flashcards.favoriteDecks(userId);String needle=q.toLowerCase(java.util.Locale.ROOT);if(!needle.isEmpty()){folders.removeIf(f->!f.getTitle().toLowerCase(java.util.Locale.ROOT).contains(needle));decks.removeIf(d->!d.getTitle().toLowerCase(java.util.Locale.ROOT).contains(needle));}if(!level.isEmpty()){folders.removeIf(f->!level.equals(f.getLevelCode()));decks.removeIf(d->!level.equals(d.getLevelCode()));}req.setAttribute("folders",folders);req.setAttribute("decks",decks);req.setAttribute("search",q);req.setAttribute("level",level);req.setAttribute("tab",tab);req.setAttribute("myFolders",flashcards.folders(userId,false));forward(req,resp,"practice/flashcard_favorites.jsp");return;}
        if(segments.length==2 && "due".equals(segments[1])){FlashcardDeck due=flashcards.dueDeck(userId);req.setAttribute("deck",due);req.setAttribute("reviewUrl",req.getContextPath()+"/practice/flashcards/due/review");forward(req,resp,"practice/flashcard_study.jsp");return;}
        if(segments.length==3 && "folders".equals(segments[1])){long folderId=parseId(segments[2]);FlashcardFolder folder=flashcards.folder(userId,folderId);if(folder==null)throw new ValidationException("Không tìm thấy thư mục");req.setAttribute("folder",folder);req.setAttribute("folders",java.util.Collections.singletonList(folder));req.setAttribute("decks",flashcards.folderDecks(userId,folderId));req.setAttribute("tab","decks");req.setAttribute("myFolders",flashcards.folders(userId,false));req.setAttribute("view","folder");forward(req,resp,"practice/flashcard_mine.jsp");return;}
        if (segments.length != 2 || segments[1].isEmpty()) throw new ValidationException("Đường dẫn flashcard không hợp lệ");
        long deckId = parseId(segments[1]);
        FlashcardDeck deck = flashcards.studyDeck(userId, deckId);
        req.setAttribute("deck", deck);
        if(!deck.isOwnedBy(userId))req.setAttribute("myFolders",flashcards.folders(userId,false));
        req.setAttribute("reviewUrl",req.getContextPath()+"/practice/flashcards/"+deckId+"/review");
        forward(req, resp, "practice/flashcard_study.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, javax.servlet.ServletException {
        long userId = requireUserId(req);
        String path = req.getPathInfo();
        String[] segments=path==null?new String[0]:path.split("/");
        if(segments.length==3&&"room".equals(segments[1])&&"start".equals(segments[2])){String[] raw=req.getParameterValues("deck_ids");java.util.List<Long> ids=new java.util.ArrayList<>();if(raw!=null)for(String value:raw)ids.add(parseId(value));String type=req.getParameter("game_type");int count;try{count=Integer.parseInt(req.getParameter("card_count"));}catch(RuntimeException e){throw new ValidationException("Số từ mỗi lượt không hợp lệ");}req.setAttribute("gameType",type);req.setAttribute("gameCards",flashcards.gameCards(userId,ids,type,count));forward(req,resp,"practice/flashcard_game.jsp");return;}
        if(segments.length==2&&"folders".equals(segments[1])){long id=flashcards.createFolder(userId,req.getParameter("title"),req.getParameter("description"),req.getParameter("level"));Flash.success(req,"Đã tạo thư mục flashcard.");WebUtil.redirect(req,resp,"/practice/flashcards/folders/"+id);return;}
        if(segments.length==4&&"folders".equals(segments[1])&&"update".equals(segments[3])){flashcards.updateFolder(userId,parseId(segments[2]),req.getParameter("title"),req.getParameter("description"));Flash.success(req,"Đã cập nhật thư mục.");WebUtil.redirect(req,resp,"/practice/flashcards/mine?tab=folders");return;}
        if(segments.length==4&&"folders".equals(segments[1])&&"delete".equals(segments[3])){flashcards.deleteOwnedFolder(userId,parseId(segments[2]));Flash.success(req,"Đã xoá thư mục. Các bộ thẻ đã được giữ lại trong thư viện.");WebUtil.redirect(req,resp,"/practice/flashcards/mine?tab=folders");return;}
        if(segments.length==4&&"decks".equals(segments[1])&&"update".equals(segments[3])){flashcards.updateOwnedDeck(userId,parseId(segments[2]),req.getParameter("title"),req.getParameter("description"),req.getParameter("level"),req.getParameterValues("card_id"),req.getParameterValues("front"),req.getParameterValues("back"),req.getParameterValues("note"));Flash.success(req,"Đã cập nhật bộ thẻ.");WebUtil.redirect(req,resp,"/practice/flashcards/"+segments[2]);return;}
        if(segments.length==4&&"decks".equals(segments[1])&&"delete".equals(segments[3])){flashcards.archiveOwnedDeck(userId,parseId(segments[2]));Flash.success(req,"Đã gỡ bộ thẻ khỏi thư viện cá nhân.");WebUtil.redirect(req,resp,"/practice/flashcards/mine?tab=decks");return;}
        if(segments.length==3&&"favorites".equals(segments[1])&&"toggle".equals(segments[2])){flashcards.toggleFavorite(userId,req.getParameter("entity_type"),parseId(req.getParameter("entity_id")));String back=req.getParameter("return_to");if(back==null||!back.startsWith("/practice/flashcards")||back.startsWith("//")||back.indexOf('\\')>=0)back="/practice/flashcards/favorites";WebUtil.redirect(req,resp,back);return;}
        if(segments.length==3&&"favorites".equals(segments[1])&&"add-to-folder".equals(segments[2])){long copied=flashcards.copyDeckToFolder(userId,parseId(req.getParameter("deck_id")),parseId(req.getParameter("folder_id")));Flash.success(req,"Đã thêm bản sao vào thư mục. Bạn có thể học và đánh giá bộ thẻ này ngay.");WebUtil.redirect(req,resp,"/practice/flashcards/"+copied);return;}
        if(segments.length==4&&"folders".equals(segments[1])&&"visibility".equals(segments[3])){flashcards.setFolderVisibility(userId,parseId(segments[2]),req.getParameter("visibility"));WebUtil.redirect(req,resp,"/practice/flashcards/folders/"+segments[2]);return;}
        if(segments.length==4&&"decks".equals(segments[1])&&"visibility".equals(segments[3])){flashcards.setDeckVisibility(userId,parseId(segments[2]),req.getParameter("visibility"));WebUtil.redirect(req,resp,"/practice/flashcards/mine?tab=decks");return;}
        if(segments.length==4&&"decks".equals(segments[1])&&"move".equals(segments[3])){String raw=req.getParameter("folder_id");Long folder=raw==null||raw.isBlank()?null:parseId(raw);flashcards.moveOwnedDeck(userId,parseId(segments[2]),folder);Flash.success(req,"Đã chuyển bộ thẻ.");WebUtil.redirect(req,resp,"/practice/flashcards/mine?tab=decks");return;}
        if(segments.length==4&&"folders".equals(segments[1])&&"decks".equals(segments[3])){long id=flashcards.createDeckInFolder(userId,parseId(segments[2]),req.getParameter("title"),req.getParameter("description"),req.getParameter("level"),req.getParameterValues("front"),req.getParameterValues("back"),req.getParameterValues("note"));Flash.success(req,"Đã tạo bộ thẻ trong thư mục.");WebUtil.redirect(req,resp,"/practice/flashcards/"+id);return;}
        if(segments.length==3&&"mine".equals(segments[1])&&"decks".equals(segments[2])){String folderRaw=req.getParameter("folder_id");Long folderId=folderRaw==null||folderRaw.isBlank()?null:parseId(folderRaw);long id=flashcards.createOwnedDeck(userId,folderId,req.getParameter("title"),req.getParameter("description"),req.getParameter("level"),req.getParameterValues("front"),req.getParameterValues("back"),req.getParameterValues("note"));Flash.success(req,"Đã tạo bộ thẻ flashcard.");WebUtil.redirect(req,resp,"/practice/flashcards/"+id);return;}
        if (path == null || path.isEmpty() || "/".equals(path)) {
            long deckId = flashcards.createDeck(userId, req.getParameter("title"), req.getParameter("description"));
            Flash.success(req, "Đã tạo bộ flashcard. Thêm thẻ đầu tiên bên trong bộ thẻ.");
            WebUtil.redirect(req, resp, "/practice/flashcards/" + deckId);
            return;
        }
        if (segments.length == 3 && "cards".equals(segments[2])) {
            long deckId = parseId(segments[1]);
            flashcards.addCard(userId, deckId, req.getParameter("front_content"),
                    req.getParameter("back_content"), req.getParameter("example_text"));
            Flash.success(req, "Đã thêm thẻ vào bộ flashcard.");
            WebUtil.redirect(req, resp, "/practice/flashcards/" + deckId);
            return;
        }
        if (segments.length == 3 && "import".equals(segments[2])) {
            long deckId=parseId(segments[1]);
            String content=req.getParameter("content"),sourceName="Dán văn bản";
            Part part=req.getPart("csv_file");
            if(part!=null&&part.getSize()>0){
                sourceName=part.getSubmittedFileName();
                try(InputStream in=part.getInputStream()){content=new String(in.readAllBytes(),StandardCharsets.UTF_8);}
            }
            try{req.setAttribute("importResult",flashcards.importCards(userId,deckId,content,sourceName));}
            catch(ValidationException e){req.setAttribute("importError",e.getMessage());}
            req.setAttribute("deck",flashcards.studyDeck(userId,deckId));
            req.setAttribute("reviewUrl",req.getContextPath()+"/practice/flashcards/"+deckId+"/review");
            forward(req,resp,"practice/flashcard_study.jsp");
            return;
        }
        if (segments.length == 3 && "review".equals(segments[2])) {
            long deckId = "due".equals(segments[1])?parseId(req.getParameter("deck_id")):parseId(segments[1]);
            long cardId = parseId(req.getParameter("card_id"));
            int rating;
            try { rating = Integer.parseInt(req.getParameter("rating")); }
            catch (RuntimeException e) { throw new ValidationException("Mức đánh giá không hợp lệ"); }
            int interval = flashcards.review(userId, deckId, cardId, rating);
            Map<String, Object> body = new LinkedHashMap<>();
            body.put("ok", true);
            body.put("intervalDays", interval);
            body.put("message", interval == 0 ? "Thẻ sẽ được ôn lại ngay" : "Lần ôn tiếp theo sau " + interval + " ngày");
            WebUtil.writeJson(resp, HttpServletResponse.SC_OK, body);
            return;
        }
        throw new ValidationException("Đường dẫn flashcard không hợp lệ");
    }

    private static long parseId(String raw) {
        try {
            long id = Long.parseLong(raw);
            if (id > 0) return id;
        } catch (RuntimeException ignored) { }
        throw new ValidationException("Mã flashcard không hợp lệ");
    }
}
