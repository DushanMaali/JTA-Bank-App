package lk.dexter.ee.bank.ejb.serviceBeans;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.dexter.ee.bank.ejb.remote.LoginService;
import lk.dexter.ee.bank.entity.User;

@Stateless
public class LoginServiceBean implements LoginService {

    @PersistenceContext(unitName = "BANK_PU")
    private EntityManager entityManager;

    @Override
    public boolean login(String email, String password) {
        try{
            entityManager.createNamedQuery("User.findByEmailAndPassword", User.class)
                    .setParameter("email", email)
                    .setParameter("password", password)
                    .getSingleResult();
            return true;
        }catch(NoResultException e){
            return false;
        }
    }

    @Override
    public User findUserByEmail(String email) {
       try {
           return entityManager.createNamedQuery("User.findByEmail", User.class)
                   .setParameter("email",email)
                   .getSingleResult();
       } catch (NoResultException e) {
           return null;
       }
    }
}
