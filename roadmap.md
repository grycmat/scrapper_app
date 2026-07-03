# MVP Roadmap: Vegetable Market Price Scraper App (`Warzywa`)

This roadmap outlines the current status of the application, identifies the gaps needed for a Minimum Viable Product (MVP), and provides a step-by-step engineering plan to build it. The target audience of this app is **farmers** looking to find the **best wholesale markets (giełdy)** to sell their vegetables at the highest profit.

---

## 1. Executive Summary & App Goal
The primary objective of the app is to scrape live agricultural vegetable prices from [Wieści Rolnicze](https://wiescirolnicze.pl) and present them in a premium, farmer-centric mobile dashboard. 
* **Key User Value**: Let farmers compare wholesale prices across different regional markets in Poland (e.g., Bronisze, Poznań-WGRO, Łódź-Zjazdowa, Lublin-Elizówka) and instantly spot where their produce will yield the highest return.

---

## 2. Current State Analysis ("What We Have")

### 📂 File Structure & Architecture
The project is built with Flutter and uses a clean, organized structure:
* **Models (`lib/model/`)**: 
  * `Item`: Models the name, image/slug, details URL, date, min/max price, average price, and unit (quantity).
  * `MarketModel`: Exists but is currently empty and unused.
* **Services (`lib/services/`)**:
  * `ApiService`: Connects to the website and extracts raw HTML table rows (`<tr>` elements) from `tbody`.
  * `DataParser`: Maps the HTML table cells (`<td>` elements) to `Item` objects.
* **Theme (`lib/theme/`)**:
  * Premium dark forest-green palette (`AppColors`) representing fresh produce tracking.
  * Custom `AppTheme` using the **Manrope** font family with strong typography scales.
* **Widgets (`lib/widgets/`)**:
  * `AppBottomNav`: Standard customized bottom navigation pill matching modern UI patterns.
  * `ProductCard`: A grid card displaying the vegetable image, name, average price, unit, and navigation trigger.
  * `MarketTile`: Renders the price, unit, market name, and location indicators for a specific market.
  * `MarketVolatilityCard`: A custom-painted line chart component for drawing historical price trends (highs, lows, slopes). *Currently unused.*
* **Screens (`lib/screens/`)**:
  * `ListScreen`: Renders a grid of scraped vegetables.
  * `DetailsScreen`: Renders a detailed view of a selected vegetable with its hero image, global average price, and a list of prices per wholesale market.
* **Assets (`lib/assets/images/`)**:
  * Complete set of **117 vegetable icon assets** mapped to their Polish names (e.g., `ziemniak.png`, `cebula-biala.png`, `baklazan.png`).

---

## 3. Identified Gaps ("What Is Missing")

Before this app can be launched as an MVP for farmers, the following gaps must be resolved:

### ⚠️ Critical Functional Gaps (Must-Have for MVP)
1. **Best Sell-Spot Highlighting & Sorting**: 
   * *Problem*: In the `DetailsScreen`, markets are listed in the default scraped order.
   * *Required*: To help farmers find the best spot to sell, the markets must be sorted by **average price descending** (highest price first). The market offering the top price should be styled as highlighted (`highlighted: true`) with a badge showing "NAJLEPSZA CENA" (Best Price).
2. **Missing Market Locations**:
   * *Problem*: The `MarketTile` renders a location icon, but the text for city/region is empty.
   * *Required*: Wholesale markets are spread across Poland. We need a service that parses the market name (e.g. `"Bronisze" Warszawski Rolno-Spożywczy Rynek Hurtowy SA`) and displays the city/region (e.g., `Ożarów Mazowiecki / woj. mazowieckie`).
3. **Interactive Navigation Switching [RESOLVED]**:
   * *Problem*: Navigating between tabs in the bottom bar does not work. The pages are statically instantiated with hardcoded bottom nav indices.
   * *Status*: Resolved in Milestone 1 using `IndexedStack` in `_HomeState` and active index switching.
4. **Watchlist (Obserwowane) Tab**:
   * *Problem*: Clicking "Obserwowane" displays nothing. Farmers grow specific crops and need a watchlist to monitor them without searching the entire list daily.
   * *Required*: A local persistence layer (using `shared_preferences`) to save/load favorited vegetables and present them in a dedicated Watchlist Screen.
5. **Search & Category Filtering**:
   * *Problem*: The search and filter options on `ListScreen` are static/placeholders.
   * *Required*: Implement a functional text search bar and category filtering chips (e.g. *Wszystkie*, *Korzeniowe*, *Cebulowe*, *Liściaste*) to improve discoverability.

### 📈 Polish & Experience Gaps (Should-Have)
1. **Historical Trend Integration**:
   * *Problem*: The `MarketVolatilityCard` chart component is ready but sits idle.
   * *Required*: Embed this card into the `DetailsScreen` to show a 30-day vegetable price trend. Historical data can be parsed from the archive dates on the details page or modeled with a smooth simulation if web scraping introduces too much latency.
2. **Scraper Caching & Performance**:
   * *Problem*: Every screen transition or back navigation forces a live network fetch to `wiescirolnicze.pl`, which is slow and wastes data.
   * *Required*: Implement a lightweight memory and storage cache for scraped results, refreshing only on swipe-to-refresh or after a 12-hour TTL.
3. **Cleanup Placeholders [RESOLVED]**:
   * *Problem*: Main screen displays a placeholder title `'Warzywa w chuj'` (improper Polish slang).
   * *Status*: Resolved in Milestone 1 by renaming the title to `'Notowania Warzyw'`.

---

## 4. Step-by-Step Roadmap to MVP

```mermaid
graph TD
    M1[Milestone 1: Navigation & State Management] --> M2[Milestone 2: Price Sorting & Market Locations]
    M2 --> M3[Milestone 3: Search & Filter Systems]
    M3 --> M4[Milestone 4: Watchlist & Favorites Persistence]
    M4 --> M5[Milestone 5: Chart Integration & Caching]
    M5 --> M6[Milestone 6: Clean up & Testing]
```

### 📍 Milestone 1: Navigation, Routing & State Management [COMPLETED]
* **Goal**: Build the page shell and manage application state to enable navigation.
* **Tasks**:
  1. [x] Refactor `main.dart` to use a `StatefulWidget` housing a `PageView` or `IndexedStack` to swap between tabs.
  2. [x] Implement stub screens for **Obserwowane** (Watchlist) and **Ustawienia** (Settings).
  3. [x] Introduce a simple state provider (e.g., using `ChangeNotifier` or a basic Controller pattern) to share fetched vegetable lists across tabs.

### 📍 Milestone 2: Price Comparison & Market Locations
* **Goal**: Enable the core value proposition of spotting the best place to sell.
* **Tasks**:
  1. Map wholesale market names to regions: Create a mapping utility (`lib/services/market_location.service.dart`) that matches known scraper market slugs to their Polish cities/voivodeships.
  2. Update `MarketTile` to display the resolved city/region text in the location row.
  3. Modify the list extraction in `DetailsScreen` to:
     * Clean and parse prices from strings (e.g., `"7.00"` -> `double.tryParse` or mapping missing `–` prices).
     * Sort the markets by average price descending.
     * Identify the top market row and pass `highlighted: true` and `badge: "NAJLEPSZA CENA"` to its `MarketTile`.

### 📍 Milestone 3: Search, Categorization & Filtering
* **Goal**: Make finding specific vegetables fast and efficient.
* **Tasks**:
  1. Replace the static search icon with an expandable or persistent search bar matching the forest-green theme.
  2. Map vegetables to categories (e.g. *Ziemniaki*, *Cebulowe*, *Kapustne*, *Psiankowate*, *Inne*) by checking slugs/names.
  3. Add the `FilterChips` widget below the search bar to slice the grid items dynamically.
  4. Replace the placeholder `'Warzywa w chuj'` text with `'Notowania Warzyw'`.

### 📍 Milestone 4: Watchlist (Obserwowane) Tab
* **Goal**: Allow farmers to track their specific crops.
* **Tasks**:
  1. Add a favorite/heart button action in the `DetailsScreen` and `ProductCard`.
  2. Implement a local storage service (`lib/services/watchlist.service.dart`) using the `shared_preferences` package to persist favorite vegetable slugs.
  3. Build the `WatchlistScreen` to show a customized grid of only the farmer's favorited vegetables.

### 📍 Milestone 5: Historical Volatility Chart & Caching
* **Goal**: Show price trends over time and optimize performance.
* **Tasks**:
  1. Integrate the `MarketVolatilityCard` into `DetailsScreen` right above the market listings.
  2. Parse the **Archiwum notowań** dates. Fetch a sample of historical data asynchronously or model a local interpolation using the min/max variance to paint the curve.
  3. Build a memory-cache layer in `ApiService` to prevent re-fetching the HTML document when returning to the main list screen.

### 📍 Milestone 6: Polishing & Validation
* **Goal**: Deliver a polished, error-free product ready for production testing.
* **Tasks**:
  1. Handle edge cases: No internet connection (offline state with cache fallback), empty search queries, and items with missing price information.
  2. Write unit tests for `DataParser` and integration tests for HTML scraping.
  3. Prepare Android & iOS release configurations.
