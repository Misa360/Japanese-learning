package filter;

import util.WebUtil;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


public class AdminFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        if (WebUtil.userId(req) == null) {            
            WebUtil.rejectUnauthenticated(req, resp);
            return;
        }
        if (!WebUtil.isAdmin(req)) {
            WebUtil.reject(req, resp, HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập khu vực quản trị");
            return;
        }
        chain.doFilter(request, response);
    }
}
