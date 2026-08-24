package lk.dexter.ee.bank.ejb.remote;

import jakarta.ejb.Local;
import lk.dexter.ee.bank.entity.Account;
import lk.dexter.ee.bank.entity.AccountType;
import lk.dexter.ee.bank.exception.AccountNotFoundException;
import lk.dexter.ee.bank.exception.InsufficientFundsExceptions;

import java.math.BigDecimal;
import java.util.List;

@Local
public interface AccountService {

    void creditToAccount(String account, BigDecimal amount);
    void debitToAccount(String account, BigDecimal amount) throws InsufficientFundsExceptions;
    Account fidByAccountNo(String accountNo) throws AccountNotFoundException;
    List<Account> findAccountByUserEmail(String email);
    void createAccount(String email, AccountType accountType, BigDecimal openingBalance);
    String generateAccountNumber(AccountType accountType);

}
