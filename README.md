# Warzywa – Agricultural Market Price Tracker

**Warzywa** is a premium Flutter mobile application designed specifically for farmers in Poland. It scrapes live wholesale vegetable price listings from [Wieści Rolnicze](https://wiescirolnicze.pl) and helps farmers compare rates across regional markets (e.g., Bronisze, Poznań-WGRO, Łódź-Zjazdowa, Lublin-Elizówka) to instantly spot where they can sell their produce for the highest profit.

---

## 🚀 Key Features

* **Live Market Scraping**: Automatically extracts real-time vegetable price indices (minimum, maximum, and average prices, unit sizes, and dates) from web tables.
* **Price Comparison per Market**: Displays listings from different wholesale markets for each vegetable, enabling simple, direct comparison.
* **Watchlist ("Obserwowane")**: Pin specific crops of interest to monitor market changes at a glance (tab stub implemented).
* **Historical Trend Charts**: Premium custom-painted visual chart widget representing 30-day historical trend indicators (chart painter implemented).
* **Forest-Green Design System**: Sleek, immersive dark forest-green visual theme representing agricultural production tracking.

---

## 🛠️ Architecture & Folder Structure

The project follows a clean, single-responsibilty folder structure:

```text
lib/
├── assets/          # Local assets folder containing 117 vegetable icon PNG files
├── consts/          # Core main URLs and constants
├── extensions/      # String utility extensions (polish characters removal, title cases)
├── model/           # Data models (Item)
├── screens/         # Page widgets (List, Details, Watchlist, Settings)
├── services/        # Business logic (ApiService, DataParser, MarketController)
├── theme/           # Palette tokens (AppColors) and styling configurations (AppTheme)
└── widgets/         # Reusable UI parts (AppBottomNav, MarketTile, MarketVolatilityCard chart)
```

### State Management & Navigation
* **GetIt & Dependency Injection**: Centralized services are registered as singletons.
* **MarketController**: Extends `ChangeNotifier` to hold the list of parsed `Item` vegetables, load data from the network, and cache it to prevent duplicate web requests when navigating back and forth.
* **IndexedStack Shell Navigation**: Houses sub-pages under a single Scaffold shell to preserve scroll positions and UI states.

---

## ⚙️ How to Get Started

### Prerequisites
Make sure you have Flutter installed on your machine. The project is configured with Dart SDK constraints `^3.12.1` or higher.

### Installing Dependencies
Run the package getter in your terminal:
```bash
flutter pub get
```

### Running the App
To start the application:
```bash
flutter run
```

### Running Code Analysis
To run code formatting and compilation check:
```bash
flutter analyze
```
Our codebase is fully warning-free!
