package lk.dexter.ee.bank.servlets;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.entity.Account;
import lk.dexter.ee.bank.exception.AccountNotFoundException;

import java.io.IOException;
import java.util.List;

@WebServlet("/transferConfirmed")
public class TranscationConfirmed extends HttpServlet {

    @EJB
    AccountService accountService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getSession().getAttribute("user").toString();
        List<Account> accounts = accountService.findAccountByUserEmail(email);
        req.setAttribute("accounts", accounts);

        req.getRequestDispatcher("transfer.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String email = req.getSession().getAttribute("user").toString();
        List<Account> accounts = accountService.findAccountByUserEmail(email);

        try {
            String sourceAccNo = req.getParameter("sourceAccountNo");
            String destinationAccNo = req.getParameter("destinationAccountNo");
            double amount = Double.parseDouble(req.getParameter("amount"));

            Account account = accountService.fidByAccountNo(destinationAccNo);
            String destinationAccountName = account.getUser().getName();

            req.setAttribute("sourceAccountNo", sourceAccNo);
            req.setAttribute("destinationAccountNo", destinationAccNo);
            req.setAttribute("destinationAccountName", destinationAccountName);
            req.setAttribute("amount", amount);

            req.getRequestDispatcher("transactionconfirmed.jsp").forward(req, resp);

        } catch (AccountNotFoundException e) {
            req.setAttribute("error",e.getMessage());
            req.setAttribute("accounts", accounts);
            req.getRequestDispatcher("transferConfirmed").forward(req, resp);
        }




    }
}
