package lk.dexter.ee.bank.ejb.remote;

import jakarta.ejb.Local;
import lk.dexter.ee.bank.exception.AccountNotFoundException;
import lk.dexter.ee.bank.exception.InsufficientFundsExceptions;

@Local
public interface WithdrawService {

    void withdraw(String accountNo, double amount) throws InsufficientFundsExceptions, AccountNotFoundException;

}
