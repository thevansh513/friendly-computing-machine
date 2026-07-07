# DograPay - Advanced Payment Platform

A full-stack PHP payment platform with Razorpay integration, merchant dashboard, admin panel, KYC verification, and interactive API documentation.

## Features

✅ **Merchant Authentication**
- Email & password registration with OTP verification
- Secure session management
- Password reset via OTP

✅ **Merchant Dashboard**
- Real-time wallet balance tracking
- Transaction history with filtering
- Deposit and withdrawal management
- KYC verification status

✅ **Payment Processing**
- Razorpay integration for deposits
- 4% automatic fee deduction
- Webhook notifications for payment status
- Multiple withdrawal methods (UPI, Bank Transfer)

✅ **KYC Verification**
- Aadhaar-based identity verification
- Document upload (front & back)
- Admin approval workflow
- Email notifications

✅ **Admin Panel**
- Merchant management
- Withdrawal request approval/rejection
- KYC document review and approval
- Transaction oversight

✅ **API Documentation**
- Interactive API docs in merchant dashboard
- Code samples for integration
- Webhook configuration
- Error handling guide

✅ **Professional UI**
- Dark-themed responsive design
- Sidebar navigation
- Animated transitions
- Mobile-friendly layout

## Installation

### Prerequisites
- PHP 7.4+
- MySQL 5.7+
- Composer (optional)
- cURL extension enabled

### Setup Steps

1. **Clone the Repository**
```bash
git clone https://github.com/thevansh513/friendly-computing-machine.git
cd friendly-computing-machine
```

2. **Create Database**
```bash
mysql -u root -p < database/schema.sql
```

3. **Configure Environment**
```bash
cp .env.example .env
# Edit .env with your database credentials and API keys
```

4. **Create Storage Directories**
```bash
mkdir -p storage/uploads
mkdir -p storage/logs
chmod -R 755 storage/
```

5. **Start PHP Server**
```bash
cd public
php -S localhost:8000
```

6. **Access Application**
- Home: http://localhost:8000
- Merchant Register: http://localhost:8000/register
- Merchant Login: http://localhost:8000/login
- Admin Login: http://localhost:8000/admin/login

## Project Structure

```
friendly-computing-machine/
├── public/
│   ├── index.php           # Main entry point
│   ├── assets/
│   │   ├── css/style.css   # Dark theme styles
│   │   └── js/main.js      # Frontend utilities
│   └── uploads/            # User file uploads
├── app/
│   ├── controllers/        # Request handlers
│   ├── models/            # Database models
│   ├── middleware/        # Auth, Response, Email
│   └── views/             # HTML templates
├── config/
│   ├── Database.php       # DB connection
│   ├── Router.php         # URL routing
│   ├── Env.php           # Environment loader
│   └── Constants.php     # Application constants
├── database/
│   └── schema.sql        # Database schema
├── storage/
│   ├── uploads/          # User file uploads
│   └── logs/             # Application logs
└── .env                  # Configuration
```

## API Endpoints

### Merchant Auth
- `POST /api/merchant/register` - Register new merchant
- `POST /api/merchant/login` - Merchant login
- `POST /api/merchant/send-otp` - Send OTP
- `POST /api/merchant/verify-otp` - Verify OTP

### Merchant Dashboard
- `GET /api/merchant/balance` - Get wallet balance
- `GET /api/merchant/transactions` - Get transaction history
- `POST /api/merchant/webhook-url` - Update webhook URL

### Payments
- `POST /api/payment/deposit` - Create deposit order
- `POST /api/payment/callback` - Handle payment callback
- `POST /api/merchant/withdrawal` - Request withdrawal

### KYC
- `POST /api/kyc/submit` - Submit KYC documents
- `GET /api/kyc/status` - Get KYC status

### Admin
- `POST /api/admin/login` - Admin login
- `GET /api/admin/dashboard` - Admin dashboard
- `POST /api/admin/withdrawal/approve` - Approve withdrawal
- `POST /api/admin/withdrawal/reject` - Reject withdrawal
- `POST /api/admin/kyc/approve` - Approve KYC
- `POST /api/admin/kyc/reject` - Reject KYC

## Security Features

- Password hashing with bcrypt
- Session-based authentication
- CSRF protection ready
- Input validation & sanitization
- SQL injection prevention (prepared statements)
- API key validation
- Secure webhook signature verification

## Payment Flow

1. Merchant requests deposit via API
2. System creates Razorpay order
3. Merchant completes payment
4. Webhook confirms payment
5. 4% fee deducted automatically
6. Net amount credited to wallet

## Withdrawal Process

1. Merchant submits withdrawal request
2. Admin reviews and approves/rejects
3. If approved, funds transferred to merchant's account
4. Email notification sent to merchant

## KYC Verification

1. Merchant submits Aadhaar + documents
2. Admin reviews documents
3. Admin approves or rejects with reason
4. Merchant notified via email
5. Verified merchants can withdraw funds

## Fees & Limits

- **Deposit Fee:** 4% per transaction
- **Minimum Deposit:** ₹100
- **Minimum Withdrawal:** ₹100
- **Maximum Withdrawal:** ₹100,000
- **Session Lifetime:** 1 hour (configurable)

## License

MIT License

## Support

For support, email: support@dograpay.com