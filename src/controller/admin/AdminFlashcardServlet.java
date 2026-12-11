package controller.admin;

import exception.ValidationException;
import model.bean.Flashcard;
import model.bean.FlashcardDeck;
import model.bo.AdminFlashcardService;
import util.WebUtil;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;
import java.io.*;
import java.nio.charset.StandardCharsets;

@MultipartConfig(maxFileSize=2L*1024*1024,maxRequestSize=3L*1024*1024)
@WebServlet(name="AdminFlashcardServlet",urlPatterns={"/admin/flashcards","/admin/flashcards/*"})
public class AdminFlashcardServlet extends AdminBaseServlet {
    private final AdminFlashcardService service=new AdminFlashcardService();
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        long deckId;try{deckId=Long.parseLong(req.getParameter("deck_id"));}catch(Exception e){resp.sendError(400,"Thiếu deck_id");return;}
        String path=req.getPathInfo();FlashcardDeck deck;try{deck=service.deck(deckId);}catch(RuntimeException e){throw e;}
        req.setAttribute("deck",deck);req.setAttribute("deckId",deckId);
        if("/import".equals(path)){req.setAttribute("history",service.importHistory(deckId));render(req,resp,"Nhập thẻ hàng loạt","admin-flashcards","admin/flashcard_import.jsp");return;}
        if(path==null||"/".equals(path)){req.setAttribute("cards",service.cards(deckId));render(req,resp,"Thẻ trong bộ","admin-flashcards","admin/flashcard_list.jsp");return;}
        Flashcard card;if("/new".equals(path)){card=new Flashcard();card.setDeckId(deckId);card.setSortOrder(deck.getCardCount()+1);}else{try{card=service.card(deckId,Long.parseLong(path.substring(1)));}catch(NumberFormatException e){resp.sendError(400);return;}}
        req.setAttribute("card",card);req.setAttribute("formAction",req.getContextPath()+"/admin/flashcards"+(card.getId()==0?"/new":"/"+card.getId())+"?deck_id="+deckId);render(req,resp,"Biểu mẫu thẻ","admin-flashcards","admin/flashcard_form.jsp");
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        req.setCharacterEncoding("UTF-8");String path=req.getPathInfo();long deckId;try{deckId=Long.parseLong(req.getParameter("deck_id"));}catch(Exception e){resp.sendError(400,"Thiếu deck_id");return;}
        if("/import".equals(path)){String content=req.getParameter("content"),name="Dán văn bản";Part part=req.getPart("csv_file");if(part!=null&&part.getSize()>0){if(part.getSize()>2L*1024*1024)throw new ValidationException("Tệp CSV tối đa 2 MB");name=part.getSubmittedFileName();try(InputStream in=part.getInputStream()){content=new String(in.readAllBytes(),StandardCharsets.UTF_8);}}
            try{req.setAttribute("result",service.importLines(deckId,content,name,WebUtil.userId(req)));}catch(ValidationException e){req.setAttribute("error",e.getMessage());}
            req.setAttribute("deck",service.deck(deckId));req.setAttribute("deckId",deckId);req.setAttribute("history",service.importHistory(deckId));render(req,resp,"Nhập thẻ hàng loạt","admin-flashcards","admin/flashcard_import.jsp");return;
        }
        if(path!=null&&path.matches("/\\d+/delete")){try{service.deleteCard(deckId,Long.parseLong(path.substring(1,path.length()-7)),WebUtil.userId(req));resp.sendRedirect(req.getContextPath()+"/admin/flashcards?deck_id="+deckId);}catch(ValidationException e){resp.sendRedirect(req.getContextPath()+"/admin/flashcards?deck_id="+deckId+"&error=protected");}return;}
        try{Flashcard f=new Flashcard();String id=req.getParameter("id");if(id!=null&&!id.isEmpty())f.setId(Long.parseLong(id));f.setDeckId(deckId);f.setFrontContent(req.getParameter("front_content"));f.setBackContent(req.getParameter("back_content"));f.setExampleText(req.getParameter("example_text"));f.setSortOrder(Integer.parseInt(req.getParameter("sort_order")));service.saveCard(f,WebUtil.userId(req));resp.sendRedirect(req.getContextPath()+"/admin/flashcards?deck_id="+deckId);}
        catch(NumberFormatException e){resp.sendError(400,"Dữ liệu số không hợp lệ");}catch(ValidationException e){req.setAttribute("error",e.getMessage());req.setAttribute("deck",service.deck(deckId));req.setAttribute("deckId",deckId);Flashcard f=new Flashcard();try{String id=req.getParameter("id");if(id!=null)f.setId(Long.parseLong(id));}catch(Exception ignored){}f.setDeckId(deckId);f.setFrontContent(req.getParameter("front_content"));f.setBackContent(req.getParameter("back_content"));f.setExampleText(req.getParameter("example_text"));try{f.setSortOrder(Integer.parseInt(req.getParameter("sort_order")));}catch(Exception ignored){}req.setAttribute("card",f);req.setAttribute("formAction",req.getContextPath()+"/admin/flashcards"+req.getPathInfo()+"?deck_id="+deckId);render(req,resp,"Biểu mẫu thẻ","admin-flashcards","admin/flashcard_form.jsp");}
    }
}
