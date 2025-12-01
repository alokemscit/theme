import 'package:flutter/material.dart';

class CustomTextHeaderWithCaptionAndChild extends StatelessWidget {
  const CustomTextHeaderWithCaptionAndChild({
    super.key,
    required this.caption,
    required this.child,
    this.capWidth,
    this.minChildWidth = 0,
     
    this.backgroundColor,
  });

  final String caption;
  final Widget child;

  /// Caption fixed width (null → auto)
  final double? capWidth;

  /// Minimum width of child container
  final double minChildWidth;

  /// Optional caption text style override
  
  /// Optional background override
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mq = MediaQuery.of(context);

    // Responsive scale factor
    final scale = mq.textScaleFactor;

    // Theme-based caption style
    final defaultCaptionStyle = (theme.textTheme.bodyMedium ??
            const TextStyle(fontSize: 13, fontWeight: FontWeight.bold))
        .copyWith(
      fontSize: (theme.textTheme.bodyMedium?.fontSize ?? 14) * scale,
      color: theme.colorScheme.onSurface,
    );

    final borderColor = theme.dividerColor;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Caption container
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 27.8),
          child: Container(
            width: capWidth, // null = auto width
            padding: const EdgeInsets.symmetric(horizontal: 6),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: backgroundColor ?? theme.colorScheme.surfaceVariant,
              borderRadius: BorderRadius.only(
                  topLeft: (theme.inputDecorationTheme.enabledBorder
                          as OutlineInputBorder)
                      .borderRadius
                      .topLeft,
                  bottomLeft: (theme.inputDecorationTheme.enabledBorder
                          as OutlineInputBorder)
                      .borderRadius
                      .bottomLeft),
              border: Border.all(color: borderColor, width: 0.5),
            ),
            child: Text(
              caption,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
    
        // Child container
        Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.only(
                topRight: (theme.inputDecorationTheme.enabledBorder
                        as OutlineInputBorder)
                    .borderRadius
                    .topRight,
                bottomRight: (theme.inputDecorationTheme.enabledBorder
                        as OutlineInputBorder)
                    .borderRadius
                    .bottomRight),
           // border: Border.all(color: borderColor, width: 0.1),
          ),
          child: ClipRRect(borderRadius: BorderRadius.zero, child: child),
        ),
      ],
    );
  }
}
 