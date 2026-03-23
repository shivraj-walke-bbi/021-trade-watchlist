# 021 Trade - Watchlist Reorder Feature

A Flutter application implementing a stock watchlist with drag-and-drop reordering, built using **Clean Architecture** and the **BLoC state management pattern**.

## Demo

The app replicates the watchlist screen of the 021 Trade application, allowing users to:
- View stocks with real-time price data across multiple watchlists
- Switch between watchlist tabs
- Enter edit mode to **reorder stocks via drag-and-drop**
- Remove stocks from a watchlist
- Save the reordered watchlist

## Architecture

This project follows **Clean Architecture** principles with three distinct layers:

```
lib/
├── core/                          
│   └── theme/
│       └── app_theme.dart         
├── di/
│   └── injection_container.dart   
├── features/
│   └── watchlist/
│       ├── data/                  
│       │   ├── datasources/
│       │   │   └── watchlist_local_datasource.dart
│       │   ├── models/
│       │   │   └── stock_model.dart
│       │   └── repositories/
│       │       └── watchlist_repository_impl.dart
│       ├── domain/                
│       │   ├── entities/
│       │   │   └── stock.dart
│       │   ├── repositories/
│       │   │   └── watchlist_repository.dart  (abstract)
│       │   └── usecases/
│       │       ├── get_watchlist.dart
│       │       ├── reorder_watchlist.dart
│       │       └── remove_from_watchlist.dart
│       └── presentation/         
│           ├── bloc/
│           │   ├── watchlist_bloc.dart
│           │   ├── watchlist_event.dart
│           │   └── watchlist_state.dart
│           ├── pages/
│           │   └── watchlist_page.dart
│           └── widgets/
│               ├── market_ticker_bar.dart
│               ├── stock_tile.dart
│               └── watchlist_tab_bar.dart
└── main.dart
```

### Layer Responsibilities

| Layer | Responsibility |
|---|---|
| **Domain** | Pure Dart — entities, abstract repository contracts, and use cases. Zero framework dependencies. |
| **Data** | Implements repository contracts. Contains models (with serialization) and data sources. |
| **Presentation** | BLoC for state management, pages for screen composition, widgets for reusable UI components. |

### Why This Architecture?

- **Testability**: Each layer can be tested in isolation. The domain layer has no Flutter dependencies.
- **Separation of Concerns**: UI changes don't affect business logic; data source swaps don't affect the domain.
- **Scalability**: Adding features (e.g., search, portfolio) follows the same pattern.

## BLoC Implementation

### Events

| Event | Description |
|---|---|
| `LoadWatchlist` | Fetches stocks for a given watchlist index |
| `SwitchWatchlist` | Changes the active tab and loads its data |
| `ReorderStocks` | Moves a stock from `oldIndex` to `newIndex` |
| `RemoveStock` | Deletes a stock by ID |
| `ToggleEditMode` | Switches between view and edit mode |

### State

```dart
class WatchlistState {
  final WatchlistStatus status;    
  final List<Stock> stocks;
  final int activeWatchlistIndex;
  final bool isEditMode;
  final String? errorMessage;
}
```

The state is **immutable** (extends `Equatable`) and uses `copyWith` for updates.

### Optimistic Reordering

The `ReorderStocks` handler performs an **optimistic update** — it immediately reorders the list in state for a smooth UX, then persists the change. If persistence fails, it reverts by re-fetching from the data source.

## Key Design Decisions

### 1. Type Safety
- `Exchange` and `Segment` are enums, not raw strings
- `Stock` entity is immutable with `Equatable` for value comparison
- `StockModel` handles serialization boundaries cleanly

### 2. Dependency Injection
- `GetIt` service locator with lazy singletons for data sources and repositories
- BLoC is registered as a factory (new instance per widget tree)

### 3. UI/UX
- **Drag handle** on the left in edit mode for intuitive reordering
- **Elevation animation** on the dragged item (proxy decorator)
- **Color-coded** prices: green for positive, red for negative, grey for neutral
- Responsive layout using `Expanded` and `Flexible` widgets
- Indian number formatting for prices (e.g., ₹1,47,625.00)

### 4. Reusability
- `StockTile` renders both display and edit modes via a single `isEditMode` flag
- `WatchlistTabBar` is a generic tab component driven by data
- `MarketTickerBar` is self-contained and stateless

## Getting Started

```bash
# Clone the repository
git clone https://github.com/shivraj-walke-bbi/021-trade-watchlist.git
cd 021-trade-watchlist

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Requirements
- Flutter SDK ≥ 3.16.0
- Dart SDK ≥ 3.2.0

## Dependencies

| Package | Purpose |
|---|---|
| `flutter_bloc` | BLoC state management |
| `equatable` | Value equality for events, states, entities |
| `get_it` | Dependency injection / service locator |



