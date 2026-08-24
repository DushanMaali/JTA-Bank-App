package lk.dexter.ee.bank.ejb.serviceBeans;

import jakarta.ejb.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.ejb.remote.LoginService;
import lk.dexter.ee.bank.entity.Account;
import lk.dexter.ee.bank.entity.AccountType;
import lk.dexter.ee.bank.entity.User;
import lk.dexter.ee.bank.exception.AccountNotFoundException;
import lk.dexter.ee.bank.exception.DuplicateEmailException;
import lk.dexter.ee.bank.exception.InsufficientFundsExceptions;

import java.math.BigDecimal;
import java.util.List;
import java.util.concurrent.ThreadLocalRandom;

@Stateless
public class AccountServiceBean implements AccountService {

    @PersistenceContext(unitName = "BANK_PU")
    private EntityManager entityManager;

    @EJB
    LoginService loginService;

    @Override
    @TransactionAttribute(TransactionAttributeType.MANDATORY)
    public void creditToAccount(String account, BigDecimal amount) {
        if (amount.doubleValue() < 0) {
            throw new IllegalArgumentException("Amount must be grater than 0");
        }
        try {

            Account account1 = entityManager.createNamedQuery("Account.findByAccountNo",Account.class)
                    .setParameter("accountNo", account)
                    .getSingleResult();
            account1.setBalance(account1.getBalance() + amount.doubleValue());

            entityManager.merge(account1);

        }catch (NoResultException noResultException){
            throw new EJBException("Account not found" + account,noResultException);
        }
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.MANDATORY)
    public void debitToAccount(String account, BigDecimal amount) throws InsufficientFundsExceptions {
        if (amount.doubleValue() < 0) {
            throw new IllegalArgumentException("Amount must be grater than 0");
        }
        try {

            Account account1 = entityManager.createNamedQuery("Account.findByAccountNo",Account.class)
                    .setParameter("accountNo", account)
                    .getSingleResult();

            if (account1.getBalance() < amount.doubleValue()) {
                throw new InsufficientFundsExceptions(account,amount, new BigDecimal(account1.getBalance()));
            }

            account1.setBalance(account1.getBalance() - amount.doubleValue());
            entityManager.merge(account1);

        }catch (NoResultException noResultException){
            throw new EJBException("Account not found" + account,noResultException);
        }
    }

    @Override
    public Account fidByAccountNo(String accountNo) throws AccountNotFoundException {
        try {
            return entityManager.createNamedQuery("Account.findByAccountNo", Account.class)
                    .setParameter("accountNo", accountNo)
                    .getSingleResult();
        }catch (NoResultException nre){
            throw new AccountNotFoundException(accountNo);
        }
    }

    @Override
    public List<Account> findAccountByUserEmail(String email){
        return entityManager.createNamedQuery("Account.findByUserEmail",Account.class)
                .setParameter("email",email).getResultList();

    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public void createAccount(String email, AccountType accountType, BigDecimal openingBalance) {
        User user = loginService.findUserByEmail(email);
        if (user == null) {
            throw new EJBException("Cannot open account, no such user "+ email);
        }

        if (openingBalance.doubleValue() <= 999){
            throw new RuntimeException("opening balance must be higher than LKR : 1000.00");
        }

        Account account = new Account();
        account.setAccountType(accountType);
        account.setAccNo(generateAccountNumber(accountType));
        account.setBalance(openingBalance.doubleValue());
        account.setUser(user);
        entityManager.persist(account);

    }

    @Override
    @TransactionAttribute(TransactionAttributeType.NOT_SUPPORTED)
    public String generateAccountNumber(AccountType accountType) {
        int branchCode = ThreadLocalRandom.current().nextInt(0, 999);
        int typeCode = (accountType ==AccountType.CURRENT ? 2 : 1);
        long serial = System.currentTimeMillis() % 100_000_000L;

        return String.format("%03d%d%d08D", branchCode, typeCode, serial);
    }
}
