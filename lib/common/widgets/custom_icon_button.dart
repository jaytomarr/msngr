import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? iconColor;
  final double? iconSize;
  final double? minWidth;
  final Color? backgroundColor;
  final BoxBorder? border;
  final bool isSelected;
  final Widget? child;

  const CustomIconButton({
    super.key,
    required this.onTap,
    required this.icon,
    this.iconColor,
    this.iconSize,
    this.minWidth,
    this.backgroundColor,
    this.border,
    this.isSelected = false,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final double size = minWidth ?? 44;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            (isSelected
                ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                : Colors.transparent),
        borderRadius: BorderRadius.circular(12),
        border: border,
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child:
              child ??
              Icon(
                icon,
                color:
                    iconColor ??
                    (isSelected
                        ? Theme.of(context).primaryColor
                        : Theme.of(context).iconTheme.color),
                size: iconSize ?? 22,
              ),
        ),
      ),
    );
  }
}
