# SwagPost

A cross-platform API client built with **Flutter** paired with a lightweight **Go (Gin)** proxy server to forward HTTP requests and handle CORS for web clients.

## Project Structure

- `lib/` — Flutter application source (`GetX`, `Dio`, `flutter_code_editor`, `responsive_framework`)
  - `lib/App/workspace_home/` — Workspace home views, bindings, and controller
  - `lib/App/request/create/` — Request builder UI (authorization types, request/response panels)
  - `lib/routes/` — Route definitions and navigation pages
- `golang_server/` — Go (`gin-gonic/gin`) HTTP proxy server
  - `main.go` — Starts the server on `localhost:8080` and exposes `POST /proxy`
  - `swagPost/api_router.go` — CORS middleware and `ProxyHandler`

## Getting Started

### 1. Run the Go Proxy Server

```bash
cd golang_server
go run .
```

The proxy server listens on `http://localhost:8080` and accepts `POST /proxy` payloads with `url`, `method`, `headers`, and `body`.

### 2. Run the Flutter App

```bash
flutter pub get
flutter run -d chrome
```
