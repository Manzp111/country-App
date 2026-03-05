# Countries App

The **Countries App** is a Flutter mobile application that allows users to explore countries around the world, view detailed information about them, and save favorite countries locally.

The application is designed using **Clean Architecture principles** with a **feature-based folder structure**, making the project scalable, maintainable, and easy to extend.

The UI is built with a **modern layout (390×844 design)** and focuses on performance, clean code structure, and a smooth user experience.

---

#  Features

###  Explore Countries
Users can browse a list of countries and quickly view basic information.

The app retrieves lightweight summary data for fast loading and efficient performance.

---

###  Real-time Search
Users can search for countries by name.

Features include:

- Instant filtering of country names
- Debounced search input to avoid unnecessary processing
- Smooth and responsive UI updates

---

### Country Details
When a user selects a country, the application loads detailed information such as:

- Area
- Population
- Region
- Subregion
- Timezones
- Country flag

This information is displayed on a dedicated **Country Detail screen**.

---

### Favorite Countries
Users can mark countries as favorites.

Favorites are:

- Saved locally using **SharedPreferences**
- Persisted even after restarting the application
- Displayed on the **Favorites screen**

---

### Smooth Animations
The application uses **Hero animations** to create smooth transitions when navigating from the country list to the country detail page.

This improves the overall user experience.

---

# Architecture

The project follows a **Feature-Based Clean Architecture** approach.

This structure keeps the code modular and easy to maintain.


```text
lib/
├── core/
│   ├── network/
│   │   └── api_client.dart           # HTTP client
│   ├── utils/
│   │   └── debounce.dart             # Search debounce utility
│   └── widgets/
│       ├── country_list_tile.dart
│       ├── search_input.dart
│       └── loading_indicator.dart
│
├── features/
│   ├── home/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── country_summary.dart
│   │   │   └── repository/
│   │   │       └── home_repository.dart
│   │   ├── presentation/
│   │   │   ├── cubit/
│   │   │   │   └── home_cubit.dart
│   │   │   └── screens/
│   │   │       └── home_screen.dart
│   │   └── widgets/
│   │       └── countries_list_widget.dart
│
│   ├── country_detail/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── country_detail_model.dart
│   │   │   └── repository/
│   │   │       └── country_detail_repository.dart
│   │   ├── presentation/
│   │   │   ├── cubit/
│   │   │   │   └── country_detail_cubit.dart
│   │   │   └── screens/
│   │   │       └── country_detail_screen.dart
│   │   └── widgets/
│
│   ├── favorites/
│   │   ├── data/
│   │   │   └── repository/
│   │   │       └── favorites_repository.dart
│   │   ├── presentation/
│   │   │   ├── cubit/
│   │   │   │   └── favorites_cubit.dart
│   │   │   └── screens/
│   │   │       └── favorites_screen.dart
│   │   └── widgets/
```

---

# Technical Decisions

## State Management — BLoC / Cubit

The project uses **Cubit** from the **BLoC library** to manage application state.

Cubit was chosen because it:

- Keeps business logic separate from UI
- Provides predictable state transitions
- Simplifies state management compared to full BLoC
- Improves code readability and testing

Each feature manages its own state using a dedicated Cubit.

Examples:

- `HomeCubit`
- `CountryDetailCubit`
- `FavoritesCubit`

---

## Networking

The app uses **Dio** as the HTTP client.

Dio provides:

- Powerful interceptors
- Better error handling
- Flexible request configuration
- Cleaner networking code

Networking logic is handled in:


core/network/api_client.dart


---

## Local Storage

Favorite countries are stored locally using **SharedPreferences**.

SharedPreferences was chosen because it:

- Is lightweight
- Works well for small datasets
- Provides persistent local storage
- Allows storing serialized JSON objects

Favorites are stored as serialized **CountrySummary** objects.

---

# Technologies Used

- Flutter
- Dart
- BLoC / Cubit
- Dio
- SharedPreferences
- Hero Animations
- Clean Architecture

---

# Running the Project

### 1. Clone the repository


git clone https://github.com/Manzp111/country-App.git


### 2. Navigate to the project


cd countries_app


### 3. Install dependencies


flutter pub get


### 4. Run the application


flutter run


---

# Screens

The application includes three main screens:

### Home Screen
Displays a searchable list of countries.

### Country Detail Screen
Shows detailed information about a selected country.

### Favorites Screen
Displays countries saved by the user.

### additinal feature
- Pagination for loading more countries(above 50)
- Offline caching of API responses
- Dark mode support
- Improved filtering options





