package filter;

import util.CsrfTokens;
import util.SessionKeys;
import util.WebUtil;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;








public class CsrfFilter implements Filter {
    private static final Set<String> UNSAFE = new HashSet<>(Arrays.asList("POST", "PUT", "DELETE", "PATCH"));

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session = req.getSession(true);
        req.setAttribute(SessionKeys.CSRF, CsrfTokens.getOrCreate(session));

        if (UNSAFE.contains(req.getMethod().toUpperCase())) {
            if (req.getCharacterEncoding() == null) req.setCharacterEncoding("UTF-8");
            String submitted = req.getHeader(CsrfTokens.HEADER);
            if (submitted == null || submitted.isEmpty()) submitted = req.getParameter(CsrfTokens.PARAM);
            if (!CsrfTokens.matches(session, submitted)) {
                WebUtil.reject(req, resp, HttpServletResponse.SC_FORBIDDEN,
                        "Phiên làm việc không hợp lệ hoặc đã hết hạn. Hãy tải lại trang và thử lại.");
                return;
            }
        }
        chain.doFilter(request, response);
    }
}
