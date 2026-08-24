package lk.dexter.ee.bank.servlets;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.ws.rs.core.NewCookie;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.entity.AccountType;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/create-account")
public class CreateAccount extends HttpServlet {

    @EJB
    private AccountService accountService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.setAttribute("accountTypes", AccountType.values());
        req.getRequestDispatcher("createAccount.jsp").forward(req, resp);

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String email = (String) req.getSession().getAttribute("user");
        String accountTypeStr = req.getParameter("accountType");
        String balanceStr = req.getParameter("balance");

        try{
            if (accountTypeStr == null || balanceStr == null || balanceStr.trim().isEmpty()) {
                throw new IllegalArgumentException("All fields are required!");
            }

            AccountType accountType = AccountType.valueOf(accountTypeStr);
            BigDecimal openingBalance = new BigDecimal(balanceStr.trim());

            accountService.createAccount(email,accountType, openingBalance);

            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        } catch (Exception e) {
            req.setAttribute("error",e.getMessage());

            req.setAttribute("accountTypes", AccountType.values());
            req.getRequestDispatcher("/createAccount.jsp").forward(req, resp);
        }


    }
}
