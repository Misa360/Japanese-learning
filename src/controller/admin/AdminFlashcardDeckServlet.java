package controller.admin;

import exception.ValidationException;
import model.bean.FlashcardDeck;
import model.bo.AdminFlashcardService;
import util.WebUtil;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name="AdminFlashcardDeckServlet",urlPatterns={"/admin/flashcard-decks","/admin/flashcard-decks/*"})
public class AdminFlashcardDeckServlet extends AdminBaseServlet {
    private final AdminFlashcardService service=new AdminFlashcardService();
    @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        String path=req.getPathInfo();if(path==null||"/".equals(path)){req.setAttribute("decks",service.findDecks());render(req,resp,"Bộ flashcard hệ thống","admin-flashcards","admin/flashcard_deck_list.jsp");return;}
        req.setAttribute("levels",service.levels());FlashcardDeck d;
        try{if("/new".equals(path)){d=new FlashcardDeck();d.setStatus("active");}else{d=service.deck(Long.parseLong(path.substring(1)));d.setCards(service.cards(d.getId()));}}
        catch(NumberFormatException e){resp.sendError(400);return;}
        if(d.getId()>0)d.setCards(service.cards(d.getId()));req.setAttribute("deck",d);req.setAttribute("formAction",req.getContextPath()+"/admin/flashcard-decks"+(d.getId()==0?"/new":"/"+d.getId()));
        render(req,resp,"Biểu mẫu bộ thẻ","admin-flashcards","admin/flashcard_deck_form.jsp");
    }
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
        req.setCharacterEncoding("UTF-8");try{FlashcardDeck d=new FlashcardDeck();String id=req.getParameter("id");if(id!=null&&!id.isEmpty())d.setId(Long.parseLong(id));d.setTitle(req.getParameter("title"));d.setDescription(req.getParameter("description"));String level=req.getParameter("jlpt_level_id");d.setJlptLevelId(level==null||level.isEmpty()?null:Long.valueOf(level));d.setStatus(req.getParameter("status"));if(d.getId()==0)service.createDeckWithCards(d,req.getParameterValues("front"),req.getParameterValues("back"),req.getParameterValues("note"),WebUtil.userId(req));else service.updateDeckWithCards(d,req.getParameterValues("card_id"),req.getParameterValues("front"),req.getParameterValues("back"),req.getParameterValues("note"),WebUtil.userId(req));resp.sendRedirect(req.getContextPath()+"/admin/flashcard-decks/"+d.getId());}
        catch(NumberFormatException e){resp.sendError(400,"Dữ liệu không hợp lệ");}catch(ValidationException e){req.setAttribute("error",e.getMessage());req.setAttribute("deck",serviceDeckFromRequest(req));req.setAttribute("levels",service.levels());req.setAttribute("formAction",req.getContextPath()+"/admin/flashcard-decks"+req.getPathInfo());render(req,resp,"Biểu mẫu bộ thẻ","admin-flashcards","admin/flashcard_deck_form.jsp");}
    }
    private FlashcardDeck serviceDeckFromRequest(HttpServletRequest r){FlashcardDeck d=new FlashcardDeck();try{String id=r.getParameter("id");if(id!=null&&!id.isEmpty())d.setId(Long.parseLong(id));}catch(Exception ignored){}d.setTitle(r.getParameter("title"));d.setDescription(r.getParameter("description"));try{String l=r.getParameter("jlpt_level_id");d.setJlptLevelId(l==null||l.isEmpty()?null:Long.valueOf(l));}catch(Exception ignored){}d.setStatus(r.getParameter("status"));return d;}
}
