package lk.dexter.ee.bank.exception;

import jakarta.ejb.ApplicationException;

import java.math.BigDecimal;

@ApplicationException(rollback = true)
public class InsufficientFundsExceptions extends Exception {

    public InsufficientFundsExceptions(String accountNo, BigDecimal requested, BigDecimal available) {
        super("Insufficient funds for account " + accountNo + " requested: " + requested + " but only available: " + available);
    }

}
