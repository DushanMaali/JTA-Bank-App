package lk.dexter.ee.bank.ejb.remote;

import jakarta.ejb.Local;
import lk.dexter.ee.bank.exception.AccountNotFoundException;

@Local
public interface DepositeService {
    void deposite(String accountNo, double amount) throws AccountNotFoundException;
}
