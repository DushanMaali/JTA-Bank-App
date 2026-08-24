package lk.dexter.ee.bank.ejb.serviceBeans;

import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.ejb.remote.DepositeService;
import lk.dexter.ee.bank.ejb.remote.TransactionLogService;
import lk.dexter.ee.bank.entity.Account;
import lk.dexter.ee.bank.entity.TransactionType;
import lk.dexter.ee.bank.exception.AccountNotFoundException;

import java.math.BigDecimal;

@Stateless
@TransactionAttribute(TransactionAttributeType.REQUIRED)
public class DepositeServiceBean implements DepositeService {

    @EJB
    private AccountService accountService;

    @EJB
   private TransactionLogService transactionLogService;

    @Override
    public void deposite(String accountNo, double amount) throws AccountNotFoundException {
        accountService.creditToAccount(accountNo, BigDecimal.valueOf(amount));

        Account account = accountService.fidByAccountNo(accountNo);
        transactionLogService.log(accountNo, TransactionType.DEPOSIT,amount,account.getBalance(),null);

    }
}
