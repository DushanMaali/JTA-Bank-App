package lk.dexter.ee.bank.ejb.remote;

import jakarta.ejb.Local;
import lk.dexter.ee.bank.entity.User;

@Local
public interface LoginService {

    boolean login(String email, String password);
    User findUserByEmail(String email);


}
