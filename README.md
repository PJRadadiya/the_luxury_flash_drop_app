# Architecture Overview

## State Management
Bloc is used for reactive and scalable state handling.

## Data Layer
The data layer is powered by a `ProductRepository` implementation that simulates a real-time WebSocket stream using an asynchronous loop with `Future.delayed`. Every 800 milliseconds, it emits updated price and inventory values, mimicking live market fluctuations.

For historical data, the repository generates a large JSON dataset (50,000 records) and processes it using Flutter’s `compute` function, which runs parsing logic in a background isolate. This ensures that heavy data processing does not block the main UI thread and maintains smooth performance.
 

## UI Layer
- AnimatedSwitcher → price animation
- CustomPainter → chart rendering
- AnimationController → hold button micro-interaction

## Performance
- No frame drops due to isolate usage
- Efficient repaint via CustomPainter