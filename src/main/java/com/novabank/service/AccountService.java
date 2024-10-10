package com.novabank.service;

import com.novabank.model.Account;
import com.novabank.repository.AccountRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
public class AccountService {

    @Autowired
    private AccountRepository accountRepository;

    public List<Account> getAllAccounts() {
        return accountRepository.findAll();
    }

    public Account getAccountById(Long id) {
        return accountRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Account not found with id: " + id));
    }

    public Account getAccountByNumber(String accountNumber) {
        return accountRepository.findByAccountNumber(accountNumber)
            .orElseThrow(() -> new RuntimeException("Account not found with number: " + accountNumber));
    }

    public List<Account> getAccountsByUserId(Long userId) {
        return accountRepository.findByUserIdAndIsActiveTrue(userId);
    }

    @Transactional
    public Account createAccount(Account account) {
        account.setAccountNumber(generateAccountNumber());
        if (account.getBalance() == null) {
            account.setBalance(java.math.BigDecimal.ZERO);
        }
        return accountRepository.save(account);
    }

    @Transactional
    public Account updateBalance(Long accountId, java.math.BigDecimal amount, boolean isDebit) {
        Account account = getAccountById(accountId);
        java.math.BigDecimal newBalance;
        
        if (isDebit) {
            newBalance = account.getBalance().subtract(amount);
            if (newBalance.compareTo(java.math.BigDecimal.ZERO) < 0) {
                throw new RuntimeException("Insufficient balance");
            }
        } else {
            newBalance = account.getBalance().add(amount);
        }
        
        account.setBalance(newBalance);
        return accountRepository.save(account);
    }

    private String generateAccountNumber() {
        String prefix = "NOVA";
        String timestamp = String.valueOf(System.currentTimeMillis()).substring(5);
        String random = UUID.randomUUID().toString().replace("-", "").substring(0, 8).toUpperCase();
        return prefix + timestamp + random;
    }
}
