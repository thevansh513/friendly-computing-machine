-- DograPay Database Schema

CREATE DATABASE IF NOT EXISTS dograpay;
USE dograpay;

-- Merchants Table
CREATE TABLE IF NOT EXISTS merchants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    business_name VARCHAR(255),
    business_type VARCHAR(100),
    wallet_balance DECIMAL(15, 2) DEFAULT 0.00,
    api_key VARCHAR(255) UNIQUE,
    kyc_status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    kyc_rejection_reason TEXT,
    kyc_verified_date TIMESTAMP NULL,
    webhook_url VARCHAR(500),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_api_key (api_key),
    INDEX idx_kyc_status (kyc_status)
);

-- OTP Table
CREATE TABLE IF NOT EXISTS otps (
    id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_id INT,
    email VARCHAR(255) NOT NULL,
    otp_code VARCHAR(6) NOT NULL,
    otp_type ENUM('registration', 'password_reset', 'kyc') DEFAULT 'registration',
    attempts INT DEFAULT 0,
    max_attempts INT DEFAULT 5,
    is_verified BOOLEAN DEFAULT false,
    expires_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (merchant_id) REFERENCES merchants(id) ON DELETE CASCADE,
    INDEX idx_email (email),
    INDEX idx_expires_at (expires_at)
);

-- KYC Documents Table
CREATE TABLE IF NOT EXISTS kyc_documents (
    id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_id INT NOT NULL,
    document_type ENUM('aadhaar', 'pan', 'passport') DEFAULT 'aadhaar',
    aadhaar_number VARCHAR(12),
    aadhaar_front_path VARCHAR(500),
    aadhaar_back_path VARCHAR(500),
    pan_path VARCHAR(500),
    passport_path VARCHAR(500),
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    rejection_reason TEXT,
    reviewed_by INT,
    reviewed_date TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (merchant_id) REFERENCES merchants(id) ON DELETE CASCADE,
    INDEX idx_merchant_id (merchant_id),
    INDEX idx_status (status)
);

-- Transactions Table
CREATE TABLE IF NOT EXISTS transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_id INT NOT NULL,
    transaction_type ENUM('deposit', 'withdrawal', 'fee') NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    fee_amount DECIMAL(15, 2) DEFAULT 0.00,
    net_amount DECIMAL(15, 2),
    status ENUM('pending', 'completed', 'failed', 'cancelled') DEFAULT 'pending',
    razorpay_order_id VARCHAR(50),
    razorpay_payment_id VARCHAR(50),
    razorpay_signature VARCHAR(255),
    withdrawal_method ENUM('upi', 'bank_transfer', 'wallet') DEFAULT 'bank_transfer',
    upi_id VARCHAR(100),
    bank_account VARCHAR(20),
    ifsc_code VARCHAR(11),
    reference_number VARCHAR(100),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (merchant_id) REFERENCES merchants(id) ON DELETE CASCADE,
    INDEX idx_merchant_id (merchant_id),
    INDEX idx_status (status),
    INDEX idx_transaction_type (transaction_type),
    INDEX idx_created_at (created_at)
);

-- Withdrawal Requests Table
CREATE TABLE IF NOT EXISTS withdrawal_requests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_id INT NOT NULL,
    amount DECIMAL(15, 2) NOT NULL,
    withdrawal_method ENUM('upi', 'bank_transfer') NOT NULL,
    upi_id VARCHAR(100),
    bank_account VARCHAR(20),
    ifsc_code VARCHAR(11),
    bank_name VARCHAR(255),
    account_holder_name VARCHAR(255),
    status ENUM('pending', 'approved', 'rejected', 'processed') DEFAULT 'pending',
    rejection_reason TEXT,
    reviewed_by INT,
    reviewed_date TIMESTAMP NULL,
    transaction_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (merchant_id) REFERENCES merchants(id) ON DELETE CASCADE,
    FOREIGN KEY (transaction_id) REFERENCES transactions(id) ON DELETE SET NULL,
    INDEX idx_merchant_id (merchant_id),
    INDEX idx_status (status)
);

-- Webhook Logs Table
CREATE TABLE IF NOT EXISTS webhook_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_id INT NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    payload JSON,
    response_status INT,
    retry_count INT DEFAULT 0,
    is_delivered BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (merchant_id) REFERENCES merchants(id) ON DELETE CASCADE,
    INDEX idx_merchant_id (merchant_id),
    INDEX idx_event_type (event_type)
);

-- Admin Users Table
CREATE TABLE IF NOT EXISTS admins (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    role ENUM('super_admin', 'moderator', 'viewer') DEFAULT 'moderator',
    is_active BOOLEAN DEFAULT true,
    last_login TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role)
);

-- Add admin foreign key to kyc_documents
ALTER TABLE kyc_documents 
ADD CONSTRAINT fk_kyc_reviewed_by 
FOREIGN KEY (reviewed_by) REFERENCES admins(id) ON DELETE SET NULL;

-- Audit Logs Table
CREATE TABLE IF NOT EXISTS audit_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    admin_id INT,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(50),
    entity_id INT,
    old_values JSON,
    new_values JSON,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_id) REFERENCES admins(id) ON DELETE SET NULL,
    INDEX idx_admin_id (admin_id),
    INDEX idx_created_at (created_at)
);

-- Performance Indexes
CREATE INDEX idx_merchant_balance ON merchants(wallet_balance);
CREATE INDEX idx_withdrawal_status ON withdrawal_requests(status);
CREATE INDEX idx_transaction_merchant_date ON transactions(merchant_id, created_at);
