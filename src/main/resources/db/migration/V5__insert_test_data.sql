-- Insert test users
INSERT INTO users (id, username, email, password_hash, created_at, is_active) VALUES
(1, 'john_doe', 'john.doe@example.com', '$2a$10$dummyhashforseedingpurposesonly', CURRENT_TIMESTAMP, true),
(2, 'jane_smith', 'jane.smith@example.com', '$2a$10$dummyhashforseedingpurposesonly', CURRENT_TIMESTAMP, true),
(3, 'admin_user', 'admin@novabank.com', '$2a$10$dummyhashforseedingpurposesonly', CURRENT_TIMESTAMP, true)
ON CONFLICT DO NOTHING;

-- Insert test accounts
INSERT INTO accounts (account_number, user_id, account_type, balance, currency, is_active, created_at, updated_at) VALUES
('ACC-001-2024', 1, 'CHECKING', 5000.00, 'EUR', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('ACC-002-2024', 1, 'SAVINGS', 15000.00, 'EUR', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('ACC-003-2024', 2, 'CHECKING', 3200.50, 'EUR', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('ACC-004-2024', 2, 'SAVINGS', 8500.00, 'EUR', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('ACC-005-2024', 3, 'BUSINESS', 50000.00, 'EUR', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (account_number) DO NOTHING;

-- Insert test transactions
INSERT INTO transactions (transaction_number, from_account_id, to_account_id, transaction_type, amount, currency, status, description, created_at, completed_at) VALUES
('TXN-001-2024', NULL, 1, 'DEPOSIT', 5000.00, 'EUR', 'COMPLETED', 'Initial deposit', CURRENT_TIMESTAMP - INTERVAL '30 days', CURRENT_TIMESTAMP - INTERVAL '30 days'),
('TXN-002-2024', NULL, 2, 'DEPOSIT', 15000.00, 'EUR', 'COMPLETED', 'Initial deposit', CURRENT_TIMESTAMP - INTERVAL '25 days', CURRENT_TIMESTAMP - INTERVAL '25 days'),
('TXN-003-2024', 1, 2, 'TRANSFER', 500.00, 'EUR', 'COMPLETED', 'Payment for services', CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '10 days'),
('TXN-004-2024', 1, NULL, 'WITHDRAWAL', 200.00, 'EUR', 'COMPLETED', 'ATM withdrawal', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '5 days'),
('TXN-005-2024', 2, 1, 'TRANSFER', 150.00, 'EUR', 'COMPLETED', 'Refund', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '2 days'),
('TXN-006-2024', 3, NULL, 'WITHDRAWAL', 1000.00, 'EUR', 'COMPLETED', 'Business expense', CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP - INTERVAL '1 day')
ON CONFLICT (transaction_number) DO NOTHING;
