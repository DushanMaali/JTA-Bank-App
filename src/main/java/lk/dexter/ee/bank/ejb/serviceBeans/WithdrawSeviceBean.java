package lk.dexter.ee.bank.ejb.serviceBeans;

import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.ejb.remote.TransactionLogService;
import lk.dexter.ee.bank.ejb.remote.WithdrawService;
import lk.dexter.ee.bank.entity.Account;
import lk.dexter.ee.bank.entity.TransactionType;
import lk.dexter.ee.bank.exception.AccountNotFoundException;
import lk.dexter.ee.bank.exception.InsufficientFundsExceptions;

import java.math.BigDecimal;

@Stateless
@TransactionAttribute(TransactionAttributeType.REQUIRED)
public class WithdrawSeviceBean implements WithdrawService {

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionLogService transactionLogService;

    @Override
    public void withdraw(String accountNo, double amount) throws InsufficientFundsExceptions, AccountNotFoundException {

        accountService.debitToAccount(accountNo, BigDecimal.valueOf(amount));
        Account account = accountService.fidByAccountNo(accountNo);
        transactionLogService.log(accountNo, TransactionType.WITHDRAW,amount, account.getBalance(), null);

    }
}
