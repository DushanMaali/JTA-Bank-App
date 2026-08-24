package lk.dexter.ee.bank.filter;

import jakarta.ejb.EJB;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.ejb.remote.LoginService;
import lk.dexter.ee.bank.entity.Account;
import lk.dexter.ee.bank.entity.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebFilter(urlPatterns = {"/transfer"})
public class TransferSecurityFilter implements Filter {

    @EJB
    private LoginService loginService;

    @EJB
    private AccountService accountService;

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        String email = req.getSession().getAttribute("user").toString();

        User user = loginService.findUserByEmail(email);

        if (user != null) {
            String sourceAcc = req.getParameter("sourceAccountNo");

            List<Account> userAccounts = accountService.findAccountByUserEmail(email);
            boolean isOwner = userAccounts.stream()
                    .anyMatch(acc -> acc.getAccNo().equalsIgnoreCase(sourceAcc.trim()));

            if (!isOwner) {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Unauthorized Source Account!");
                return;
            }

        }

        chain.doFilter(req, resp);
    }
}