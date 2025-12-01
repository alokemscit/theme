import 'package:flutter/material.dart';

extension SizedBoxExtensions on num {
  /// Returns a SizedBox with width equal to this value
  SizedBox get w => SizedBox(width: toDouble());

  /// Returns a SizedBox with height equal to this value
  SizedBox get h => SizedBox(height: toDouble());
}
