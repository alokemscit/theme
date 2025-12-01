import 'package:flutter/material.dart';

class AppThemeColors {
  final Color normalBg;
  final Color hoverBg;
  final Color selectedBg;
  final Color normalText;
  final Color hoverText;
  final Color crossNormal;
  final Color crossHover;
  final Color borderColor;

// New constructor that accepts context
  AppThemeColors(BuildContext context,
      {Color? overrideColor, Color? overrideTextColor})
      : normalBg = overrideColor ??
            Theme.of(context).colorScheme.surfaceVariant.withOpacity(.6),
        hoverBg = Theme.of(context).colorScheme.primary.withOpacity(.12),
        selectedBg = Theme.of(context).colorScheme.primary.withOpacity(.3),
        normalText =
            overrideTextColor ?? Theme.of(context).textTheme.bodyMedium!.color!,
        hoverText = Theme.of(context).colorScheme.primary,
        crossNormal = Theme.of(context).colorScheme.primary,
        crossHover = Theme.of(context).colorScheme.error,
        borderColor = (Theme.of(context).inputDecorationTheme.enabledBorder
                as OutlineInputBorder)
            .borderSide
            .color;

  /// Returns InputBorder style for enabled, disabled, or focused state
  static OutlineInputBorder inputBorder(BuildContext context,
      {bool isEnabled = true, bool isFocused = false}) {
    final inputTheme = Theme.of(context).inputDecorationTheme;

    final border = inputTheme.enabledBorder as OutlineInputBorder;
    final focusedBorder =
        inputTheme.focusedBorder as OutlineInputBorder? ?? border;
    final disabledBorder =
        inputTheme.disabledBorder as OutlineInputBorder? ?? border;

    if (!isEnabled) return disabledBorder;
    if (isFocused) return focusedBorder;
    return border;
  }

  /// Get border width
  static double borderWidth(BuildContext context,
      {bool isEnabled = true, bool isFocused = false}) {
    return inputBorder(context, isEnabled: isEnabled, isFocused: isFocused)
        .borderSide
        .width;
  }

  static double iconSize(BuildContext context) =>
      (((Theme.of(context).textTheme.bodyLarge!.fontSize) ?? 16) * 1.5);
  static Color iconColor(BuildContext context) => Theme.of(context).colorScheme.secondary;

  /// Get border color
  static Color borderColorStatic(BuildContext context,
      {bool isEnabled = true, bool isFocused = false}) {
    return inputBorder(context, isEnabled: isEnabled, isFocused: isFocused)
        .borderSide
        .color;
  }

  /// Get font size from InputDecoration
  static double fontSize(BuildContext context) {
    final theme = Theme.of(context);
    return theme.inputDecorationTheme.labelStyle?.fontSize ?? 12;
  }

  /// Get primary color
  static Color primary(BuildContext context) {
    return Theme.of(context).colorScheme.primary;
  }

  /// Get secondary color
  static Color secondary(BuildContext context) {
    return Theme.of(context).colorScheme.secondary;
  }

  /// Get scaffold background color
  static Color scaffoldBackground(BuildContext context) {
    return Theme.of(context).scaffoldBackgroundColor;
  }

  static Color windowColor(BuildContext context) {
    return Theme.of(context).cardTheme.color as Color;
  }

  static TextStyle bodySmall(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall!;
  static TextStyle bodyMedium(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium!;
  static TextStyle bodyLarge(BuildContext context) =>
      Theme.of(context).textTheme.bodyLarge!;
  static TextStyle titleSmall(BuildContext context) =>
      Theme.of(context).textTheme.titleSmall!;
  static TextStyle titleMedium(BuildContext context) =>
      Theme.of(context).textTheme.titleMedium!;
  static InputDecorationTheme inputDecorationTheme(BuildContext context) =>
      Theme.of(context).inputDecorationTheme;
}
