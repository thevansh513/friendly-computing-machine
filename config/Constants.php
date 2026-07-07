<?php

define('APP_ROOT', dirname(dirname(__FILE__)));
define('PUBLIC_ROOT', APP_ROOT . '/public');
define('STORAGE_ROOT', APP_ROOT . '/storage');
define('UPLOADS_DIR', STORAGE_ROOT . '/uploads');
define('LOGS_DIR', STORAGE_ROOT . '/logs');

// Payment Constants
define('DEPOSIT_FEE_PERCENTAGE', 4);
define('MIN_DEPOSIT', 100);
define('MIN_WITHDRAWAL', 100);
define('MAX_WITHDRAWAL', 100000);

// Session Constants
define('SESSION_LIFETIME', 3600);
define('OTP_EXPIRY', 600); // 10 minutes
define('OTP_LENGTH', 6);

// API Response Codes
define('API_SUCCESS', 200);
define('API_CREATED', 201);
define('API_BAD_REQUEST', 400);
define('API_UNAUTHORIZED', 401);
define('API_FORBIDDEN', 403);
define('API_NOT_FOUND', 404);
define('API_CONFLICT', 409);
define('API_SERVER_ERROR', 500);
