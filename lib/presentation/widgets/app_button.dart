import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Widget? leading;
  final Gradient? gradient;
  final Color? color;
  final Color? borderColor;
  final Color textColor;

  final double height;
  final double? width;
  final EdgeInsetsGeometry? padding;

  const AppButton._({
    required this.label,
    required this.textColor,
    this.onPressed,
    this.leading,
    this.gradient,
    this.color,
    this.borderColor,
    this.height = 60,
    this.width,
    this.padding,
  });

  factory AppButton.primary({
    required String label,
    VoidCallback? onPressed,
    Widget? leading,
    double height = 60,
    double? width,
    EdgeInsetsGeometry? padding,
  }) {
    return AppButton._(
      label: label,
      onPressed: onPressed,
      leading: leading,
      height: height,
      width: width,
      padding: padding,
      gradient: const LinearGradient(
        colors: [Color(0xFFA3DB94), Color(0xFF26CCA8)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      textColor: Colors.white,
    );
  }

  factory AppButton.secondary({
    required String label,
    VoidCallback? onPressed,
    Widget? leading,
    bool isActive = false,
    double height = 60,
    double? width,
    EdgeInsetsGeometry? padding,
  }) {
    final activeColor = const Color(0xFF56C596);

    return AppButton._(
      label: label,
      onPressed: onPressed,
      leading: leading,
      height: height,
      width: width,
      padding: padding,
      color: isActive ? activeColor : Colors.transparent,
      borderColor: activeColor,
      textColor: isActive ? Colors.white : activeColor,
    );
  }

  factory AppButton.secondaryOutline({
    required String label,
    VoidCallback? onPressed,
    Widget? leading,
    double height = 60,
    double? width,
    EdgeInsetsGeometry? padding,
  }) {
    return AppButton._(
      label: label,
      onPressed: onPressed,
      leading: leading,
      height: height,
      width: width,
      padding: padding,
      borderColor: const Color(0xFF56C596),
      textColor: const Color(0xFF56C596),
    );
  }

  factory AppButton.unfavorite({
    required String label,
    VoidCallback? onPressed,
    Widget? leading,
    double height = 60,
    double? width,
    EdgeInsetsGeometry? padding,
  }) {
    return AppButton._(
      label: label,
      onPressed: onPressed,
      leading: leading,
      height: height,
      width: width,
      padding: padding,
      color: const Color(0xFFA33957),
      textColor: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(50),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          color: gradient == null ? color : null,
          borderRadius: BorderRadius.circular(50),
          border: borderColor != null
              ? Border.all(color: borderColor!, width: 2)
              : null,
        ),
        child: InkWell(
          onTap: onPressed,
          splashColor: Colors.white.withOpacity(0.2),
          highlightColor: Colors.transparent,
          child: Container(
            height: height,
            width: width,
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: width == null ? MainAxisSize.min : MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 10)],
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: textColor,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
