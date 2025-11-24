import 'package:flutter/material.dart';
import '../../design/tokens.dart';

enum UiBadgeVariant { primary, secondary, destructive, outline }

class UiBadge extends StatelessWidget {
  final UiBadgeVariant variant;
  final Widget? leading;
  final String? text;
  final EdgeInsetsGeometry? padding;

  /// Optional: cap the badge width so text ellipsizes instead of overflowing.
  final double? maxWidth;

  const UiBadge({
    super.key,
    this.variant = UiBadgeVariant.primary,
    this.leading,
    this.text,
    this.padding,
    this.maxWidth, // e.g. 120 if you want a cap
  });

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(variant);

    final badge = Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: style.bg,
        borderRadius: BorderRadius.circular(6),
        border: style.border,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 4)],
          if (text != null)
            // Make text overflow-safe inside the badge itself
            Flexible(
              child: Text(
                text!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: style.fg,
                ),
              ),
            ),
        ],
      ),
    );

    // Constrain width only if requested (helps when placed in tight Rows).
    return maxWidth == null
        ? badge
        : ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth!),
            child: badge,
          );
  }
}

class _BadgeStyle {
  final Color bg;
  final Color fg;
  final BoxBorder? border;
  _BadgeStyle({required this.bg, required this.fg, this.border});
}

_BadgeStyle _styleFor(UiBadgeVariant v) {
  switch (v) {
    case UiBadgeVariant.primary:
      return _BadgeStyle(bg: AppColors.primary, fg: AppColors.primaryForeground);
    case UiBadgeVariant.secondary:
      return _BadgeStyle(bg: AppColors.secondary, fg: AppColors.secondaryForeground);
    case UiBadgeVariant.destructive:
      return _BadgeStyle(bg: AppColors.destructive, fg: AppColors.destructiveFg);
    case UiBadgeVariant.outline:
      return _BadgeStyle(
        bg: Colors.transparent,
        fg: AppColors.foreground,
        border: Border.all(color: AppColors.border),
      );
  }
}
