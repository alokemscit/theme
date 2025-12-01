import 'package:flutter/material.dart';

class CustomBorders {
  const CustomBorders._(); // private constructor

  /// Returns a border using the theme's InputDecorationTheme
  static OutlineInputBorder border({
    required BuildContext context,
    bool isError = false,
    BorderRadius? borderRadious,
    Color? borderColor,
    bool isFocused = false,
    bool isDisabled = false,
  }) {
    final theme = Theme.of(context);
    final inputTheme = theme.inputDecorationTheme;

    OutlineInputBorder base;

    if (isDisabled) {
      base = inputTheme.disabledBorder as OutlineInputBorder;
    } else if (isFocused) {
      base = inputTheme.focusedBorder as OutlineInputBorder;
    } else {
      base = inputTheme.enabledBorder as OutlineInputBorder;
    }

    return base.copyWith(
      borderRadius:   borderRadious??base.borderRadius,
      borderSide: BorderSide(
        color: borderColor ?? (isError ? Colors.red : base.borderSide.color),
        width: base.borderSide.width,
      ),
    );
  }

  static OutlineInputBorder enabled(BuildContext context,
          {bool isError = false, BorderRadius? borderRadious}) =>
      border(context: context, isError: isError, borderRadious:borderRadious );

  static OutlineInputBorder focused(BuildContext context,
          {bool isError = false, BorderRadius? borderRadious}) =>
      border(
          context: context,
          isError: isError,
          borderRadious: borderRadious,
          isFocused: true);

  static OutlineInputBorder disabled(BuildContext context,
          { BorderRadius? borderRadious}) =>
      border(context: context, borderRadious: borderRadious, isDisabled: true);
}
