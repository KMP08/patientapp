// lib/widgets/ui/button.dart
import 'package:flutter/material.dart';
import '../../design/tokens.dart';

enum UiButtonVariant { primary, destructive, outline, secondary, ghost, link }
enum UiButtonSize { md, sm, lg, icon }

class UiButton extends StatefulWidget {
  final UiButtonVariant variant;
  final UiButtonSize size;
  final VoidCallback? onPressed;
  final Widget? leading;
  final Widget? trailing;
  final String? text;   // quick text
  final Widget? child;  // fully custom
  final bool enabled;

  const UiButton({
    super.key,
    this.variant = UiButtonVariant.primary,
    this.size = UiButtonSize.md,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.text,
    this.child,
    this.enabled = true,
  });

  const UiButton.styleFrom({
    super.key,
    this.variant = UiButtonVariant.primary,
    this.size = UiButtonSize.md,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.text,
    this.child,
    this.enabled = true,
  });

  @override
  State<UiButton> createState() => _UiButtonState();
}

class _UiButtonState extends State<UiButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final s = _styleFor(widget.variant, widget.size, widget.enabled && widget.onPressed != null);

    // content (force icon/text color)
    final inner = _ColoredContent(
      color: s.fg,
      child: widget.child ??
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.leading != null) ...[widget.leading!, const SizedBox(width: 8)],
              if (widget.text != null)
                Flexible(child: Text(widget.text!, maxLines: 1, overflow: TextOverflow.ellipsis)),
              if (widget.trailing != null) ...[const SizedBox(width: 6), widget.trailing!],
            ],
          ),
    );

    // visual state: pressed, disabled
    final bg = _stateColor(s.bg, pressed: _pressed ? s.bgPressed : null, disabled: s.bgDisabled);
    final br = _stateBorder(s.border, pressed: s.borderPressed, disabled: s.borderDisabled);
    final shadow = _pressed ? s.shadowsPressed : s.shadows;

    return Opacity(
      opacity: (widget.enabled && widget.onPressed != null) ? 1 : 0.6,
      child: GestureDetector(
        onTapDown: (d) {
          if (widget.enabled && widget.onPressed != null) setState(() => _pressed = true);
        },
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (d) => setState(() => _pressed = false),
        onTap: widget.enabled ? widget.onPressed : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          padding: s.padding,
          constraints: BoxConstraints(minHeight: s.minHeight, minWidth: s.minWidth),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: s.radius,
            border: br,
            boxShadow: shadow,
          ),
          child: Center(child: inner),
        ),
      ),
    );
  }

  // helpers
  static Color _darken(Color c, [double amount = .10]) {
    final hsl = HSLColor.fromColor(c);
    return hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0)).toColor();
  }

  static Color _withOpacity(Color c, double o) => c.withOpacity(o);

  static Color _stateColor(Color base, {Color? pressed, Color? disabled}) => disabled ?? pressed ?? base;
  static BoxBorder? _stateBorder(BoxBorder? base, {BoxBorder? pressed, BoxBorder? disabled}) =>
      disabled ?? pressed ?? base;

  static _BtnStyle _styleFor(UiButtonVariant v, UiButtonSize s, bool clickable) {
    // --- sizing ---
    EdgeInsets pad;
    double minH, minW;
    switch (s) {
      case UiButtonSize.sm:
        pad = const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
        minH = 32; minW = 0;
        break;
      case UiButtonSize.lg:
        pad = const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
        minH = 44; minW = 0;
        break;
      case UiButtonSize.icon:
        pad = EdgeInsets.zero;
        minH = 40; minW = 40;
        break;
      case UiButtonSize.md:
      default:
        pad = const EdgeInsets.symmetric(horizontal: 16, vertical: 10);
        minH = 40; minW = 0;
    }

    final radius = BorderRadius.circular(12);

    // --- palette per variant (GREEN THEME) ---
    switch (v) {
      case UiButtonVariant.primary:
        final bg = AppColors.primary;
        return _BtnStyle(
          bg: bg,
          bgPressed: _darken(bg, .08),
          bgDisabled: _withOpacity(bg, .55),
          fg: AppColors.primaryForeground,
          border: null,
          borderPressed: null,
          borderDisabled: null,
          padding: pad,
          radius: radius,
          minHeight: minH,
          minWidth: minW,
          shadows: const [BoxShadow(color: Color(0x22000000), blurRadius: 8, offset: Offset(0, 4))],
          shadowsPressed: const [BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2))],
        );

      case UiButtonVariant.secondary:
        final bg = AppColors.secondary;
        return _BtnStyle(
          bg: bg,
          bgPressed: _darken(bg, .08),
          bgDisabled: _withOpacity(bg, .55),
          fg: AppColors.secondaryForeground,
          border: null,
          borderPressed: null,
          borderDisabled: null,
          padding: pad,
          radius: radius,
          minHeight: minH,
          minWidth: minW,
          shadows: const [BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 4))],
          shadowsPressed: const [BoxShadow(color: Color(0x0F000000), blurRadius: 4, offset: Offset(0, 2))],
        );

      case UiButtonVariant.outline:
        // Outline pero may subtle green fill (kitang-kita)
        final baseFill = AppColors.primary.withOpacity(.12);
        return _BtnStyle(
          bg: baseFill,
          bgPressed: AppColors.primary.withOpacity(.18),
          bgDisabled: AppColors.primary.withOpacity(.06),
          fg: AppColors.foreground,
          border: Border.all(color: AppColors.primary.withOpacity(.45), width: 1),
          borderPressed: Border.all(color: AppColors.primary.withOpacity(.60), width: 1),
          borderDisabled: Border.all(color: AppColors.primary.withOpacity(.25), width: 1),
          padding: pad,
          radius: radius,
          minHeight: minH,
          minWidth: minW,
          shadows: const [BoxShadow(color: Color(0x0F000000), blurRadius: 6, offset: Offset(0, 3))],
          shadowsPressed: const [BoxShadow(color: Color(0x0A000000), blurRadius: 4, offset: Offset(0, 2))],
        );

      case UiButtonVariant.ghost:
        return _BtnStyle(
          bg: Colors.transparent,
          bgPressed: AppColors.primary.withOpacity(.08),
          bgDisabled: Colors.transparent,
          fg: AppColors.foreground,
          border: null,
          borderPressed: null,
          borderDisabled: null,
          padding: pad,
          radius: radius,
          minHeight: minH,
          minWidth: minW,
          shadows: const [],
          shadowsPressed: const [],
        );

      case UiButtonVariant.link:
        return _BtnStyle(
          bg: Colors.transparent,
          bgPressed: Colors.transparent,
          bgDisabled: Colors.transparent,
          fg: AppColors.primary,
          border: null,
          borderPressed: null,
          borderDisabled: null,
          padding: EdgeInsets.zero,
          radius: radius,
          minHeight: 0,
          minWidth: 0,
          shadows: const [],
          shadowsPressed: const [],
        );

      case UiButtonVariant.destructive:
        final bg = AppColors.destructive;
        return _BtnStyle(
          bg: bg,
          bgPressed: _darken(bg, .08),
          bgDisabled: _withOpacity(bg, .55),
          fg: AppColors.destructiveFg,
          border: null,
          borderPressed: null,
          borderDisabled: null,
          padding: pad,
          radius: radius,
          minHeight: minH,
          minWidth: minW,
          shadows: const [BoxShadow(color: Color(0x22000000), blurRadius: 8, offset: Offset(0, 4))],
          shadowsPressed: const [BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2))],
        );
    }
  }
}

class _BtnStyle {
  final Color bg;
  final Color bgPressed;
  final Color bgDisabled;
  final Color fg;
  final BoxBorder? border;
  final BoxBorder? borderPressed;
  final BoxBorder? borderDisabled;
  final BorderRadius radius;
  final EdgeInsetsGeometry padding;
  final double minHeight;
  final double minWidth;
  final List<BoxShadow> shadows;
  final List<BoxShadow> shadowsPressed;

  const _BtnStyle({
    required this.bg,
    required this.bgPressed,
    required this.bgDisabled,
    required this.fg,
    required this.border,
    required this.borderPressed,
    required this.borderDisabled,
    required this.radius,
    required this.padding,
    required this.minHeight,
    required this.minWidth,
    required this.shadows,
    required this.shadowsPressed,
  });
}

class _ColoredContent extends StatelessWidget {
  final Color color;
  final Widget child;
  const _ColoredContent({required this.color, required this.child});

  @override
  Widget build(BuildContext context) {
    return IconTheme(
      data: IconThemeData(color: color),
      child: DefaultTextStyle.merge(
        style: TextStyle(
          color: color,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        child: child,
      ),
    );
  }
}
