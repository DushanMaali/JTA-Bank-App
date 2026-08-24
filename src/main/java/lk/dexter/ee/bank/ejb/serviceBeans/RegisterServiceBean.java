package lk.dexter.ee.bank.ejb.serviceBeans;

import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.ejb.remote.RegisterService;
import lk.dexter.ee.bank.entity.AccountType;
import lk.dexter.ee.bank.entity.User;
import lk.dexter.ee.bank.exception.DuplicateEmailException;

import java.math.BigDecimal;
import java.rmi.RemoteException;

@Stateless
@TransactionAttribute(TransactionAttributeType.REQUIRED)
public class RegisterServiceBean implements RegisterService {

    @PersistenceContext(unitName = "BANK_PU")
    private EntityManager entityManager;

    @EJB
    AccountService accountService;

    @Override
    public void registerUser(String name, String email,  String password, double openingBalance) throws DuplicateEmailException {

        long existing = entityManager.createNamedQuery("User.findByEmail", User.class)
                .setParameter("email",email)
                .getResultList()
                .size();

        if (existing > 0) {
            throw new DuplicateEmailException(email);
        }

        User user = new User(name, email, password);

        entityManager.persist(user);
        entityManager.flush();

        accountService.createAccount(email, AccountType.SAVING, new BigDecimal(openingBalance));

    }

}
