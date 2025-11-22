import 'package:easacc_task/presentation/textstyles.dart';
import 'package:flutter/material.dart';

class MyPrimaryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? text;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? radius;
  final IconData? icon;
  final bool expandWidth;

  const MyPrimaryButton({
    this.text,
    this.onPressed,
    this.width,
    this.padding,
    this.height,
    this.fontSize,
    this.radius,
    this.icon,
    this.expandWidth = false,
    super.key,
  });
  //: assert(childWidget != null || text != null);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: ElevatedButton(
        // elevation: 0,
        // animationDuration: Durations.extralong3,
        // height: height ?? 52,
        // // padding: padding ?? const EdgeInsets.all(12),
        onPressed: onPressed,
        // color:
        //     onPressed != null
        //         ? Theme.of(context).colorScheme.secondary
        //         : Theme.of(context).colorScheme.disabled,
        child: Center(
          child: Text(
            text!,
            style: TextStyleFactory.getTextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class MySecondaryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? text;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? radius;
  final IconData? icon;
  final bool expandWidth;

  const MySecondaryButton({
    this.text,
    this.onPressed,
    this.width,
    this.padding,
    this.height,
    this.fontSize,
    this.radius,
    this.icon,
    this.expandWidth = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        label: Center(
          child: Text(
            text!,
            style: TextStyleFactory.getTextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        icon: icon != null ? Center(child: Icon(icon)) : null,
      ),
    );
  }
}

class MyDestructiveButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? text;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? radius;
  final IconData? icon;
  final bool expandWidth;

  const MyDestructiveButton({
    this.text,
    this.onPressed,
    this.width,
    this.padding,
    this.height,
    this.fontSize,
    this.radius,
    this.icon,
    this.expandWidth = false,
    super.key,
  });
  //: assert(childWidget != null || text != null);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: padding ?? const EdgeInsets.all(0),
      child: OutlinedButton(
        // elevation: 0,
        // animationDuration: Durations.extralong3,
        // height: height ?? 52,
        // minWidth: expandWidth ? double.infinity : width,
        // // padding: padding ?? const EdgeInsets.all(12),
        onPressed: onPressed,
        // color:
        //     onPressed != null
        //         ? Theme.of(context).colorScheme.secondary
        //         : Theme.of(context).colorScheme.disabled,
        style: OutlinedButton.styleFrom(
          backgroundColor: theme.colorScheme.surface,
          foregroundColor: theme.colorScheme.error,
          side: BorderSide(color: theme.colorScheme.error),
        ),
        child: Center(
          child:
              // childWidget ??
              Text(
                text!,
                style: TextStyleFactory.getTextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
        ),
      ),
    );
  }
}
