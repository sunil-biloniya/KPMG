# KPMG Retail Banking iOS App

A simplified retail banking iOS application built with SwiftUI, featuring a Launch/Splash flow, mock Login, Account Summary with REST API integration, Bottom Tab Navigation, and unit tests.

## Architecture

- **MVVM (Model–View–ViewModel):** Views (`LoginView`, `HomeView`, `MainTabView`, `ProfileView`, `AccountDetailsView`) are declarative and bind to `@Observable` ViewModels (`LoginViewModel`, `HomeViewModel`).
- **Router / Coordinator Pattern:** `Router` (`@Observable`) centralizes navigation state (`root` and `path: [AppRoute]`) and exposes `setRoot(_:)`, `push(to:)`, `pop()`, and `popToRoot()`.
- **Protocol-Based Dependency Injection:** `APIServiceProtocol` abstracts networking. `KPMGApp` acts as the composition root, injecting `APIService` into `MainTabView` and `HomeViewModel`. `MockAPIService` conforms to `APIServiceProtocol` for unit testing and previews.

## Key Decisions

- **SwiftUI + `@Observable`:** Chosen for clean, minimal boilerplate state management on iOS 17+.
- **Swift Concurrency (`async`/`await`):** Used for `APIService` network requests and `SplashView` transitions.
- **Session Persistence:** Mock login state is stored in `UserDefaults` (`isLoggedIn`) so relaunching the app routes directly to the authenticated tab bar.
- **Local Mocked Accounts:** Bank accounts (`BankAccount.sampleAccounts`) are locally mocked since JSONPlaceholder only provides user profile data.

## Build & Run Instructions

1. Open `KPMG.xcodeproj` in Xcode 16+.
2. Select an iOS Simulator (e.g., iPhone 16) and press **Cmd + R** to build and run.
3. Use the demo credentials on the Login screen:
   - **Username:** `testuser`
   - **Password:** `Password123`
4. To run unit tests:
   - In Xcode, add a **Unit Testing Bundle** target (`KPMGTests`) if not already present, include `KPMGTests/KPMGTests.swift`, and press **Cmd + U**.

## Limitations

- Authentication is mocked locally; no real OAuth/token refresh or Keychain storage is implemented.
- Payments and Cards tabs are placeholder screens.
- `APIService` fetches from `https://jsonplaceholder.typicode.com/users` and selects the first user as the signed-in customer.
# KPMG
