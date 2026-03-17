# Architecture: The Luxury Flash Drop

A Clean Architecture pattern is applied to organize the codebase, ensuring independent and loosely coupled data, domain, and presentation layers.
## Folder Structure

```text
lib/
├── modules/
│    ├── data/
│    │   └── repositories/      # Data sources and repository implementations
│    ├── domain/
│    │   └── entities/          # Business logic objects (ProductPrice)
│    └── presentation/
│        ├── bloc/              # BLoC for state management
│        ├── pages/             # Main screens
│        └── widgets/           # Reusable UI components (Chart, Button)
└───utils/                      # App String, Colors, Config, Images,validation files
└── main.dart                   # App entry point
```

## Key Technical Decisions

### 1. State Management: BLoC

For managing application state, I implemented the **BLoC (Business Logic Component)** pattern. This approach ensures a clear separation between UI and business logic while efficiently handling continuous streams of data. The `PdpBloc` is responsible for orchestrating key operations such as triggering the initial heavy data load, listening to real-time price updates, and updating the UI state with both historical and live data points.

### 2. Performance & Concurrency: Dart Isolates

To guarantee a consistently smooth 60+ FPS experience, especially during intensive data operations, I utilized Dart isolates through the `compute` function within the repository layer.

* **Heavy Data Processing:** The parsing of a large dataset (50,000+ JSON entries) is executed on a background isolate, ensuring the main thread remains unaffected.
* **Data Simulation:** Even the generation of mock data is handled off the main thread to prevent any potential UI lag or frame drops.

### 3. UI & Animations

* **Smooth Price Transitions:** The price display leverages `TweenAnimationBuilder` to create a fluid transition between values, giving a real-time “tick” effect instead of abrupt updates.
* **Custom Chart Rendering:** A lightweight and efficient chart is built using `CustomPainter`, designed to handle both historical and incoming live data seamlessly.
* **Interactive Hold Button:** The “Hold to Secure” interaction is implemented using `AnimationController` along with animated widgets. It smoothly transitions across multiple states — idle, active press, loading, and success — delivering a polished user experience.

## Performance Verification

The application is optimized to consistently deliver a high frame rate. By delegating heavy computations to isolates and using efficient rendering techniques like `CustomPainter`, the UI remains responsive and fluid, even under continuous data updates and large dataset handling.

