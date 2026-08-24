package lk.dexter.ee.bank.ejb.remote;

import jakarta.ejb.Local;
import lk.dexter.ee.bank.entity.Transaction;
import lk.dexter.ee.bank.entity.TransactionType;

import java.util.List;

@Local
public interface TransactionLogService {
    void log(String accountNo, TransactionType type,  double amount,double balanceAfter, String relatedAccountNo);
    List<Transaction> history(String accountNo);
}
