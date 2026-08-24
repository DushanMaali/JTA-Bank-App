package lk.dexter.ee.bank.ejb.remote;

import jakarta.ejb.Local;
import lk.dexter.ee.bank.exception.AccountNotFoundException;
import lk.dexter.ee.bank.exception.InsufficientFundsExceptions;

@Local
public interface TransferService {

    void transferAmount(String sourceAccNo, String destinationAccNo, double amount)
            throws InsufficientFundsExceptions, AccountNotFoundException;

}
