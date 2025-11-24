import 'package:flutter/material.dart';
import '../../design/tokens.dart';

class UiCard extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final Widget? child;
  final Color? color;
  final Color? borderColor;
  final BorderRadius? radius;
  final List<BoxShadow>? shadows;

  const UiCard({
    super.key,
    this.padding,
    this.child,
    this.color,
    this.borderColor,
    this.radius,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    final content =
        padding == null ? child : Padding(padding: padding!, child: child);

    return Container(
      decoration: BoxDecoration(
        color: color ?? AppColors.card,
        borderRadius: radius ?? BorderRadius.circular(16),
        border: Border.all(color: borderColor ?? AppColors.border),
        boxShadow: shadows,
      ),
      child: content,
    );
  }
}

class UiCardHeader extends StatelessWidget {
  final Widget? child;
  const UiCardHeader({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: child,
    );
  }
}

class UiCardTitle extends StatelessWidget {
  final String text;
  final TextStyle? style;
  const UiCardTitle(this.text, {super.key, this.style});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: (style ??
              const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.foreground,
              ))
          .copyWith(height: 1),
    );
  }
}

class UiCardDescription extends StatelessWidget {
  final String text;
  final TextStyle? style;
  const UiCardDescription(this.text, {super.key, this.style});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: style ??
          const TextStyle(color: AppColors.mutedForeground, fontSize: 13),
    );
  }
}

class UiCardAction extends StatelessWidget {
  final Widget child;
  const UiCardAction({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Align(alignment: Alignment.topRight, child: child);
  }
}

class UiCardContent extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  const UiCardContent({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: child,
    );
  }
}

class UiCardFooter extends StatelessWidget {
  final Widget child;
  const UiCardFooter({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: child,
    );
  }
}
