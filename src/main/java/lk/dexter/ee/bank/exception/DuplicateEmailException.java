package lk.dexter.ee.bank.exception;

import jakarta.ejb.ApplicationException;

@ApplicationException(rollback = true)
public class DuplicateEmailException extends Exception{

    public DuplicateEmailException(String email){
        super("An Account with this email address already exists: " + email);
    }

}
