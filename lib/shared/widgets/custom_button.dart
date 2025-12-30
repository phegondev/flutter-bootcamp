import 'package:flutter/material.dart';

/// [CustomButton] is a wrapper around Flutter's ElevatedButton.
///
/// By creating this widget, you ensure that every button in your app
/// has the same "look and feel" (borderRadius, elevation, etc.)
/// without copying the styling code 50 times.
class CustomButton extends StatelessWidget {
  // The function to run when clicked. If null, the button is automatically disabled.
  final VoidCallback? onPressed;

  // Usually a Text widget, but could be a Row with an Icon or a Spinner.
  final Widget child;

  // Optional parameters allow for specific variations (e.g., a Red "Delete" button).
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double height;

  const CustomButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height = 50, // Default height set to 50 for consistency
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // 1. DIMENSIONS: Use 'double.infinity' to make the button fill its parent width
      // unless a specific width is provided.
      width: width ?? double.infinity,
      height: height,

      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          // 2. THEMING: Uses the app's primary color by default,
          // allowing the button to adapt to Light/Dark mode automatically.
          backgroundColor: backgroundColor ?? Theme.of(context).primaryColor,
          foregroundColor: textColor ?? Colors.white,

          // 3. SHAPE: Circular borders give the app a modern, friendly feel.
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

          // 4. DEPTH: A slight elevation makes the button look "clickable."
          elevation: 2,
        ),
        child: child,
      ),
    );
  }
}
