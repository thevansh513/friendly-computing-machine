<?php

namespace Config;

class Database {
    private static $instance = null;
    private $connection;
    private $host;
    private $db_name;
    private $db_user;
    private $db_pass;
    private $db_port;

    private function __construct() {
        $this->host = $_ENV['DB_HOST'] ?? 'localhost';
        $this->db_name = $_ENV['DB_NAME'] ?? 'dograpay';
        $this->db_user = $_ENV['DB_USER'] ?? 'root';
        $this->db_pass = $_ENV['DB_PASS'] ?? '';
        $this->db_port = $_ENV['DB_PORT'] ?? 3306;
    }

    public static function getInstance() {
        if (self::$instance === null) {
            self::$instance = new self();
        }
        return self::$instance;
    }

    public function connect() {
        if ($this->connection !== null) {
            return $this->connection;
        }

        try {
            $dsn = "mysql:host={$this->host};port={$this->db_port};dbname={$this->db_name};charset=utf8mb4";
            $this->connection = new \PDO(
                $dsn,
                $this->db_user,
                $this->db_pass,
                [
                    \PDO::ATTR_ERRMODE => \PDO::ERRMODE_EXCEPTION,
                    \PDO::ATTR_DEFAULT_FETCH_MODE => \PDO::FETCH_ASSOC,
                    \PDO::ATTR_EMULATE_PREPARES => false,
                ]
            );
            return $this->connection;
        } catch (\PDOException $e) {
            error_log('Database Connection Error: ' . $e->getMessage());
            die('Database connection failed. Please check your configuration.');
        }
    }

    public function getConnection() {
        return $this->connect();
    }
}
