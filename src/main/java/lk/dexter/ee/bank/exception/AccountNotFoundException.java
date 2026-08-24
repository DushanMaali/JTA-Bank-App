package lk.dexter.ee.bank.exception;

public class AccountNotFoundException extends Exception {

    public AccountNotFoundException(String accountNo) {
        super("Account " + accountNo + " not found");
    }

}
