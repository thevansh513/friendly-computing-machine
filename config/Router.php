<?php

namespace Config;

class Router {
    private $routes = [];
    private $middlewares = [];

    public function get($path, $handler) {
        $this->routes['GET'][$path] = $handler;
        return $this;
    }

    public function post($path, $handler) {
        $this->routes['POST'][$path] = $handler;
        return $this;
    }

    public function put($path, $handler) {
        $this->routes['PUT'][$path] = $handler;
        return $this;
    }

    public function delete($path, $handler) {
        $this->routes['DELETE'][$path] = $handler;
        return $this;
    }

    public function middleware($name, $callback) {
        $this->middlewares[$name] = $callback;
        return $this;
    }

    public function dispatch($method, $uri) {
        $path = parse_url($uri, PHP_URL_PATH);
        $path = rtrim($path, '/');
        if (empty($path)) $path = '/';

        // Check for exact match
        if (isset($this->routes[$method][$path])) {
            return $this->executeHandler($this->routes[$method][$path]);
        }

        // Check for pattern match
        foreach ($this->routes[$method] ?? [] as $routePath => $handler) {
            if ($this->matchRoute($routePath, $path, $params)) {
                return $this->executeHandler($handler, $params);
            }
        }

        http_response_code(404);
        return ['error' => 'Route not found'];
    }

    private function matchRoute($pattern, $path, &$params = []) {
        $pattern = preg_replace('/{([a-zA-Z_][a-zA-Z0-9_]*)}/', '(?P<$1>[^/]+)', $pattern);
        $pattern = '#^' . $pattern . '$#';

        if (preg_match($pattern, $path, $matches)) {
            $params = array_filter($matches, 'is_string', ARRAY_FILTER_USE_KEY);
            return true;
        }

        return false;
    }

    private function executeHandler($handler, $params = []) {
        if (is_string($handler)) {
            [$class, $method] = explode('@', $handler);
            $class = 'App\\Controllers\\' . $class;
            $controller = new $class();
            return call_user_func_array([$controller, $method], array_values($params));
        }

        return call_user_func($handler, $params);
    }
}
