# App Demo - Live Theme Builder

A Flutter-based theme exploration tool that allows developers and designers to build, preview, and refine color themes in real-time with a live app preview.

## Aim
The goal of this project is to bridge the gap between design and development by providing a workspace where color themes can be manipulated dynamically, showing immediate feedback on the application's UI components.

## Features

- **Live Preview**: See theme changes instantly across various widgets (Buttons, Inputs, Text, etc.).
- **Optimized Color Picker**: A custom, Figma-inspired color picker implemented as a non-blocking tooltip.
  - **Tooltip UI**: Anchored to the input field using `CompositedTransformFollower`.
  - **Performance**: Optimized using `RepaintBoundary` and `ValueNotifier` for smooth 60fps interaction during color selection.
  - **Hex Support**: Direct Hex code editing with live validation.
- **Component Focused**: Specialized wrappers for common Material components like `Switch`, `DoubleInput`, and various button styles to test theme consistency.

## Integration

To integrate the live theme builder into your project, wrap your `MaterialApp` with the `ScreenWrapperWidget`. This allows the tool to inject the dynamic theme into your application.

Example usage as seen in `lib/main.dart`:

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenWrapperWidget((theme) {
      return MaterialApp(
        title: 'Your App Name',
        theme: theme, // Apply the dynamic theme here
        home: const MyHomePage(),
      );
    });
  }
}
```

## How to Export Theme

Once you have refined your theme using the live preview:
1. Click the **Export JSON** button in the header.
2. Download the generated theme configuration.
3. You can then use this JSON to persist your theme or load it into your production `ThemeData`.

## Pending Issues

- **Import JSON**: Improve the mapping of imported JSON back to the internal `DataClass` tree for full state recovery.
- **Simplify Multiple Color Pickers**: Optimize the layout and interaction for components with many color properties (e.g., `ColorScheme`) to reduce vertical scrolling.

## Getting Started

### Prerequisites
- Flutter SDK (Latest Stable)
- Android Studio / VS Code

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/app_demo.git
   ```
2. Fetch dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```

## Project Structure
- `lib/core/theme_classes/`: Contains the state and logic for different theme components.
- `lib/feature/`: UI features including the live preview screen and optimized widgets.
- `lib/feature/color_picker/`: The custom tooltip color picker implementation.

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Material Design 3](https://m3.material.io/)
