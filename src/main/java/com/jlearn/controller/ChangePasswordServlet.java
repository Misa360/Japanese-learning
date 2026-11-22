package com.jlearn.controller;

import com.jlearn.service.AuthService;
import com.jlearn.util.ClientIp;
import com.jlearn.util.CsrfTokens;
import com.jlearn.util.Flash;
import com.jlearn.util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/** F04: GET/POST /account/password (can dang nhap - AuthenticationFilter). */
@WebServlet(name = "ChangePasswordServlet", urlPatterns = "/account/password")
public class ChangePasswordServlet extends BaseServlet {
    private final AuthService authService = new AuthService();
    private final com.jlearn.service.UserService userService = new com.jlearn.service.UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        WebUtil.redirect(req, resp, "/profile?tab=password");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        long uid = requireUserId(req);
        AuthService.ChangeResult r = authService.changePassword(uid, req.getParameter("old_password"),
                req.getParameter("new_password"), req.getParameter("new_password_confirm"), ClientIp.bytes(ClientIp.of(req)));
        if (r.ok()) {
            req.changeSessionId();                               // doi session ID + token CSRF sau khi doi mat khau
            CsrfTokens.rotate(req.getSession());
            Flash.success(req, "Đổi mật khẩu thành công!");
            WebUtil.redirect(req, resp, "/profile?tab=password");
            return;
        }
        if (r.tooManyAttempts) {
            long minutes = Math.max(1, (r.retryAfterSeconds + 59) / 60);
            Flash.error(req, "Bạn đã nhập sai mật khẩu hiện tại quá nhiều lần. Thử lại sau " + minutes + " phút.");
        } else {
            String msg = "Đổi mật khẩu thất bại: ";
            if (r.errors.containsKey("old_password")) msg += r.errors.get("old_password");
            else if (r.errors.containsKey("new_password")) msg += r.errors.get("new_password");
            else if (r.errors.containsKey("new_password_confirm")) msg += r.errors.get("new_password_confirm");
            else msg += "Vui lòng kiểm tra lại thông tin.";
            Flash.error(req, msg);
        }
        WebUtil.redirect(req, resp, "/profile?tab=password");
    }
}
