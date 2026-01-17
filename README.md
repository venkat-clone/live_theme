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
