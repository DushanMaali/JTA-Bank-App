package lk.dexter.ee.bank.servlets;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.ejb.remote.TransferService;
import lk.dexter.ee.bank.entity.Account;
import lk.dexter.ee.bank.exception.AccountNotFoundException;
import lk.dexter.ee.bank.exception.InsufficientFundsExceptions;

import java.io.IOException;
import java.util.List;

@WebServlet("/transfer")
public class Transfer extends HttpServlet {

    @EJB
    private AccountService accountService;

    @EJB
    private TransferService transferService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

            String sourceAccNo = req.getParameter("sourceAccountNo");
            String destinationAccNo = req.getParameter("destinationAccountNo");
            double amount = Double.parseDouble(req.getParameter("amount"));

            try {
                transferService.transferAmount(sourceAccNo,destinationAccNo,amount);
                resp.sendRedirect(req.getContextPath()+"/dashboard");
            }catch (InsufficientFundsExceptions | AccountNotFoundException | IllegalArgumentException e) {
                req.setAttribute("error",e.getMessage());
                req.getRequestDispatcher("transferConfirmed").forward(req, resp);
            }

    }

}
