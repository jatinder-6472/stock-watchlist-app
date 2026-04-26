# Stock Watchlist App (Flutter + BLOC)

## Overview
This is a simple stock watchlist app where users can view stocks and reorder them using drag and drop.
In this project, I have used flutter bloc architecture to keep state management clean and to share data between multiple screens.

Users can:
- View stock data
- Reorder stocks using drag and drop

The app uses bloc architecture for clean state management and better scalability.
---

## Architecture

The project follows a layered architecture:

- Data Layer handles data sources (api or static)
- Domain Layer defines contracts (abstract repositories)
- Presentation Layer manages UI and state using Bloc

This structure helps keep code clean and easy to manage.

## App Flow

The app starts from main.dart
I used multiBlocProvider to initialize:
  - SliderBloc
  - StockBloc

After that, the user is navigated to the Home Screen

---

## Home Screen

The home screen has bottom navigation with 4 tabs:
  - Watchlist
  - GTT+
  - Funds
  - Profile

I used IndexedStack to switch tabs so that the state is preserved

---

## Watchlist Screen

This is the main screen where all UI is displayed.

### It contains:

1. Top slider
2. Search bar (UI only not functionality)
3. Watchlist tabs (static only UI not functionality)
4. Edit button
5. Stock list

---

## Slider Section

At the top of the app, there is a horizontal slider that shows market indices (like nifity, bank nifty, etc.).

### How it works:
- When the app starts, LoadSliderData event is called in sliderbloc.
- LoadSliderData event is triggered.
- Data is fetched from the repository (static data).
- UI updates automatically using blocbuilder.


## Components
1. SliderBloc
    - Handles events
    - Fetches data
    - Emits states
2. SliderRepository
    - Defines data contract
3. SliderRepoImpl
    - Provides static data
    - Simulates api using delay
4. SliderWidget
    - Uses blocbuilder
    - Shows loader or slider ui

### UI:

- Used pageview for horizontal scrolling
- Each page shows 2 items
- Positive values are shown in green and negative values in red

---

## Stock List

This is the main feature of the app where stocks are displayed.

### How it works:

- GetStocksList event is called in stockbloc.
- Data is loaded from the repository.
- UI displays the list using listView.builder.

## Components
1. StockBloc
    - Loads stock data
    - Handles reorder logic
2. StockRepoImpl
    - Provides static stock list
3. StockScreen
    - Uses BlocBuilder
    - Displays list using ListView

### UI shows:
- Stock name
- Symbol
- Price

- Color:
  - Green -> gain
  - Red -> loss

---

## Edit & Reorder Feature (Main Logic)

User can click on the Edit button and go to the Edit Screen, where stocks can be reordered using drag and drop.

---

## How Reorder Works
    When a user drags a stock:
        - onReorder(oldIndex, newIndex) is called
        - ReorderStocks event is sent to Bloc
    Inside Bloc:
        - The item is removed from the old position
        - It is inserted at the new position
        - The updated list is emitted
    The UI updates automatically with the new order

- Global Bloc is used
- So changes made in the edit screen are still visible when the user goes back
- ReorderableListView is used or drag and drop

