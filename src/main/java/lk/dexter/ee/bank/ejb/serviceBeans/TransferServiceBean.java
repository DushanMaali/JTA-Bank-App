package lk.dexter.ee.bank.ejb.serviceBeans;

import jakarta.annotation.Resource;
import jakarta.ejb.*;
import jakarta.transaction.*;
import lk.dexter.ee.bank.ejb.remote.AccountService;
import lk.dexter.ee.bank.ejb.remote.TransactionLogService;
import lk.dexter.ee.bank.ejb.remote.TransferService;
import lk.dexter.ee.bank.entity.Account;
import lk.dexter.ee.bank.entity.TransactionType;
import lk.dexter.ee.bank.exception.AccountNotFoundException;
import lk.dexter.ee.bank.exception.InsufficientFundsExceptions;

import java.math.BigDecimal;

@Stateless
@TransactionManagement(TransactionManagementType.BEAN)
public class TransferServiceBean implements TransferService {

    @Resource
    private UserTransaction userTransaction;

    @EJB
    private AccountService accountService;

    @EJB
    private TransactionLogService transactionLogService;

    @Override
    public void transferAmount(String sourceAccNo, String destinationAccNo, double amount) throws InsufficientFundsExceptions, AccountNotFoundException {
        if (amount < 0) {
            throw new IllegalArgumentException("Amount must be Greater than zero !.");
        }

        if (sourceAccNo.equals(destinationAccNo)) {
            throw new IllegalArgumentException("Source and Destination accounts must be Differ !.");
        }

        accountService.fidByAccountNo(sourceAccNo);
        accountService.fidByAccountNo(destinationAccNo);

        try {
            userTransaction.begin();
            try {
                accountService.debitToAccount(sourceAccNo, BigDecimal.valueOf(amount));
                accountService.creditToAccount(destinationAccNo, BigDecimal.valueOf(amount));
                userTransaction.commit();
            }catch(InsufficientFundsExceptions e){
                safeRollBack();
                throw e;
            }catch(RuntimeException e){
                safeRollBack();
                throw e;
            }
        }catch (NotSupportedException | SystemException e) {
            throw new RuntimeException("Unable to start transaction for after Transfer !", e);
        }catch (RollbackException | HeuristicMixedException | HeuristicRollbackException e) {
            throw new RuntimeException("Transfer Commit failed !", e);
        }

        Account destination = accountService.fidByAccountNo(destinationAccNo);
        Account source = accountService.fidByAccountNo(sourceAccNo);

        transactionLogService.log(sourceAccNo, TransactionType.DEBITED,amount,source.getBalance(),destinationAccNo);
        transactionLogService.log(destinationAccNo, TransactionType.DEBITED,amount,destination.getBalance(),sourceAccNo);

    }

    private void safeRollBack(){
        try {
            userTransaction.rollback();
        }catch (SystemException e){
            throw new RuntimeException("Rollback failed after transfer Operation!",e);
        }
    }


}
