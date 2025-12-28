# nike_store

# Educational Shop App 🛒

A feature-rich educational course shopping application built with **Flutter** and **BLoC Architecture**. This project demonstrates clean state management and organized folder structure for scalable apps.

---
## 📱 Screenshots

<p align="center">
  <img src="assets/project_screenshots/1.AuthenticationScreen.jpg" width="32%" />
  <img src="assets/project_screenshots/2.HomeScreen.jpg" width="32%" />
  <img src="assets/project_screenshots/3.ProductListScreen.jpg" width="32%" />
</p>

<p align="center">
  <img src="assets/project_screenshots/4.ProductDetailsScreen.jpg" width="32%" />
  <img src="assets/project_screenshots/5.ShoppingCartScreen.jpg" width="32%" />
  <img src="assets/project_screenshots/6.ShippingScreen.jpg" width="32%" />
</p>

<p align="center">
  <img src="assets/project_screenshots/7.PaymentReceiptScreen.jpg" width="32%" />
  <img src="assets/project_screenshots/8.ProfileScreen.jpg" width="32%" />
  <img src="assets/project_screenshots/9.OrderHistoryScreen.jpg" width="32%" />
</p>

<p align="center">
  <img src="assets/project_screenshots/10.FavoritesScreen.jpg" width="32%" />
</p>

---

## 🛠 Tech Stack & Tools
* **State Management:** Flutter BLoC (Events & States)
* **Architecture:** Layered Architecture (Data, Logic, UI)
* **UI Components:** Custom Widgets & Payment WebView
* **Navigation:** Manual Navigator (Material Routing)
* **Data Handling:** Repository Pattern

---
## 📁 Project Structure

This project follows a **Feature-driven Architecture**, ensuring high modularity and organized state management.

* **`lib/screens/`**: Each feature folder contains its own UI and Logic:
    * **`bloc/`**: Manages feature-specific business logic and state transitions.
    * **Screens**: Dedicated Dart files for view rendering (e.g., `home_screen.dart`, `authentication_screen.dart`).
* **`lib/data/`**: Core data layer handling API services, data models, and the Repository pattern.
* **`lib/resources/`**: Global app resources and configuration:
    * **Theming**: `app_colors.dart`, `text_style.dart`.
    * **Constants**: `app_strings.dart`, `constants.dart`.
    * **Local Storage**: `shared_preferences_manager.dart`.
    * **Helper**: `extensions.dart`, `make_farsi_numbers.dart`.
* **`lib/utilities/`**: Infrastructure helpers including `error_handler.dart` and `http_response_validator.dart`.
* **`lib/widgets/`**: Reusable UI components used across the entire application.
* **`lib/gen/`**: Auto-generated assets and localization files.

---

## 🌟 Key Features
* **Complete Authentication Flow:** Login and Registration screens.
* **Course Discovery:** Product list and detailed course information.
* **Shopping Experience:** Add to favorites, Shopping Cart, and Shipping details.
* **Order Tracking:** Order history and digital receipts.
* **Payment Integration:** Dedicated Payment WebView for transactions.
* **Localization Support: Customized for Persian users with Farsi number formatting and RTL-friendly layouts.
---

## 🚀 How to Run
1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git](https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git)
    ```
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the app:**
    ```bash
    flutter run
    ```