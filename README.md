# Week 6 — Flutter App Connected to a Live Web API (Dio + GetX + GetStorage)

A complete Flutter app with **Clean Architecture** that connects to a live
ASP.NET Core Web API using **Dio**, **Interceptors**, **GetStorage** and **GetX**.

## Features

- **Network layer**: `DioClient` (BaseOptions + LogInterceptor), `AuthInterceptor`
  (auto Bearer token + 401 handling), `ApiErrorHandler` (DioException +
  ASP.NET `ProblemDetails` parsing)
- **Auth**: register / login screens, tokens persisted in GetStorage,
  auto-login via Splash + `AuthGuardMiddleware`
- **Categories CRUD**: list (GET), add (POST), rename (PUT), delete (DELETE)
- **UI states**: Obx-driven loading / error / empty views + pull-to-refresh

## API contract (testapi13.runasp.net)

| Method | Route | Body / Response |
|---|---|---|
| POST | `/register` | `{email, password}` |
| POST | `/login` | `{email, password}` → `{accessToken, refreshToken, expiresIn, tokenType}` |
| GET | `/api/Categories` | `[{id, name, createAt}]` |
| POST | `/api/Categories` | `{name}` → created category |
| PUT | `/api/Categories/{id}` | `{id, name}` |
| DELETE | `/api/Categories/{id}` | — |

> To use your own Week-5 API instead, change `baseUrl` in
> `lib/core/constants/api_constants.dart`.

## Structure

```
lib/
├── main.dart
├── core/
│   ├── constants/api_constants.dart     # baseUrl + endpoints
│   ├── network/
│   │   ├── dio_client.dart              # Dio + BaseOptions + interceptors
│   │   ├── auth_interceptor.dart        # Bearer injection + 401 handling
│   │   ├── api_error_handler.dart       # DioException → ApiException
│   │   └── api_exception.dart
│   ├── services/token_storage_service.dart  # GetStorage (tokens + email)
│   ├── theme/  └── utils/
├── app/
│   ├── bindings/                        # InitialBinding + CategoriesBinding
│   ├── middlewares/auth_guard_middleware.dart
│   └── routes/
├── domain/                              # entities, repository contracts, usecases
├── data/                                # models, Dio datasources, repo impls
└── features/
    ├── splash/  auth/  categories/
```

## How to run

```bash
# 1) Generate platform folders (once, inside this folder)
flutter create --project-name week6_app .

# 2) Install packages
flutter pub get

# 3) Run
flutter run
```

> ⚠️ The API is plain **HTTP**. On Android, add
> `android:usesCleartextTraffic="true"` to the `<application>` tag in
> `android/app/src/main/AndroidManifest.xml` (or use an HTTPS API).

## Tests

```bash
flutter test
```
