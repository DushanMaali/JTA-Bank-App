package lk.dexter.ee.bank.ejb.serviceBeans;

import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.dexter.ee.bank.ejb.remote.TransactionLogService;
import lk.dexter.ee.bank.entity.Transaction;
import lk.dexter.ee.bank.entity.TransactionType;

import java.util.List;

@Stateless
public class TransactionLogServiceBean implements TransactionLogService {

    @PersistenceContext(unitName = "BANK_PU")
    private EntityManager entityManager;

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    public void log(String accountNo, TransactionType type, double amount, double balanceAfter, String relatedAccountNo) {
        Transaction transaction = new Transaction(accountNo,relatedAccountNo,type,amount,balanceAfter);
        entityManager.persist(transaction);
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public List<Transaction> history(String accountNo) {
        return entityManager.createNamedQuery("Transaction.findByAccountNo", Transaction.class)
                .setParameter("accountNo", accountNo).getResultList();
    }
}
