package lk.dexter.ee.bank.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebFilter(urlPatterns = {
        "/home.jsp",
        "/deposit.jsp",
        "/transfer.jsp",
        "/transferConfirmed.jsp",
        "/history.jsp",
        "/withdraw.jsp",
        "/createAccount.jsp",
        "/dashboard",
        "/withdraw",
        "/transfer",
        "/transferConfirmed",
        "/history",
        "/create-account",
        "/logout"
})
public class RequestFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        if (req.getSession().getAttribute("user") != null) {
            chain.doFilter(req, resp);
        }else{
            resp.sendRedirect(req.getContextPath()+"/login.jsp");
        }

    }
}
