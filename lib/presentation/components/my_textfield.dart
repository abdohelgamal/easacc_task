import 'package:easacc_task/presentation/textstyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyTextField extends StatefulWidget {
  final String? titleText;
  final String? labelText;
  final String? hintText;
  final String? initialText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final TextInputType? inputType;
  final Function(String value)? onChanged;
  final void Function(String)? onSubmit;
  final Function()? onTap;
  final bool isEnabled;
  final bool readOnly;
  final int? maxLines;
  final InputDecoration? decoration;
  final String? prefixIconPath;
  final String? suffixSvgIconPath;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final int? maxLength;
  final bool showMaxLength;
  final double? height;
  final double? radius;
  final Color? focusedBorderColor;
  final Color? enabledBorderColor;
  final Color? disabledBorderColor;
  // final Color? fillColor;
  final TextAlign align;
  final bool? expands;
  final String? Function(String? value)? validation;
  final bool hideOnTapOutside;
  final TextInputAction? textInputAction;
  final IconData? whenObscureIcon;
  final IconData? whenNotObscureIcon;

  const MyTextField({
    super.key,
    this.titleText,
    this.labelText,
    this.hintText,
    this.initialText,
    this.decoration,
    this.controller,
    this.focusNode,
    this.nextFocus,
    this.isEnabled = true,
    this.readOnly = false,
    this.inputType = TextInputType.text,
    this.expands,
    this.maxLines,
    this.onChanged,
    this.onTap,
    this.onSubmit,
    this.validation,
    this.prefixIconPath,
    this.suffixSvgIconPath,
    this.prefixWidget,
    this.suffixWidget,
    this.maxLength,
    this.showMaxLength = false,
    this.radius,
    this.focusedBorderColor,
    this.enabledBorderColor,
    this.disabledBorderColor,
    // this.fillColor,
    this.align = TextAlign.start,
    this.height,
    this.hideOnTapOutside = true,
    this.textInputAction,
    this.whenObscureIcon,
    this.whenNotObscureIcon,
  }) : assert(
         inputType == TextInputType.visiblePassword
             ? whenObscureIcon != null && whenNotObscureIcon != null
             : true,
       );

  @override
  MyTextFieldState createState() => MyTextFieldState();
}

class MyTextFieldState extends State<MyTextField> {
  late final FocusNode focusNode;
  late Color activeColor;
  late ThemeData theme;

  @override
  void initState() {
    focusNode = widget.focusNode ?? FocusNode();
    focusNode.addListener(() {
      setState(() {
        if (focusNode.hasFocus) {
          activeColor = theme.colorScheme.primary;
        } else {
          activeColor = theme.colorScheme.onSurfaceVariant;
        }
      });
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    theme = Theme.of(context);
    activeColor = theme.colorScheme.onSurfaceVariant;
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      focusNode.dispose();
    }
    super.dispose();
  }

  bool _obscureText = true;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget theTextField = AnimatedSize(
      duration: Durations.short2,
      // height: widget.height ?? 59,
      child: TextFormField(
        textInputAction: widget.textInputAction ?? TextInputAction.done,
        initialValue: widget.initialText,
        onChanged: widget.onChanged,
        validator: widget.validation,
        onTap: widget.onTap,
        onFieldSubmitted: widget.onSubmit,
        onTapOutside: (event) => widget.hideOnTapOutside
            ? FocusManager.instance.primaryFocus?.unfocus()
            : null,

        readOnly: widget.readOnly,
        maxLength: widget.showMaxLength ? widget.maxLength : null,
        inputFormatters: widget.maxLength != null
            ? [LengthLimitingTextInputFormatter(widget.maxLength)]
            : null,
        textAlign: widget.align,
        expands: false,
        maxLines: widget.inputType == TextInputType.visiblePassword
            ? 1
            : widget.maxLines,
        minLines: null,
        controller: widget.controller,
        focusNode: focusNode,
        obscuringCharacter: '●',
        style: TextStyleFactory.getTextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        keyboardType: widget.inputType,
        enabled: widget.isEnabled,
        autofocus: false,
        obscureText: widget.inputType == TextInputType.visiblePassword
            ? _obscureText
            : false,
        decoration:
            widget.decoration ??
            InputDecoration(
              labelText: widget.labelText,
              labelStyle: TextStyleFactory.getTextStyle(
                fontSize: 16,
                color: activeColor,
                fontWeight: focusNode.hasFocus
                    ? FontWeight.w500
                    : (widget.controller?.text.isEmpty ??
                              widget.initialText?.isEmpty ??
                              false
                          ? null
                          : FontWeight.w500),
              ),
              hintText: widget.hintText,
              // fillColor: widget.fillColor,
              suffixIcon:
                  widget.suffixWidget ??
                  (widget.inputType == TextInputType.visiblePassword
                      ? Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            0,
                            15,
                            12,
                            15,
                          ),
                          child: GestureDetector(
                            onTap: _toggle,
                            child: AnimatedCrossFade(
                              duration: Durations.medium4,
                              reverseDuration: Durations.medium4,
                              crossFadeState: _obscureText
                                  ? CrossFadeState.showFirst
                                  : CrossFadeState.showSecond,
                              firstChild: Icon(
                                widget.whenObscureIcon,
                                color: activeColor,
                                size: 24,
                              ),
                              secondChild: Icon(
                                widget.whenNotObscureIcon,
                                color: activeColor,
                                size: 24,
                              ),
                            ),
                          ),
                        )
                      : null),
              //               prefixIconConstraints: const BoxConstraints(
              //   maxHeight: 44,
              //   maxWidth: 44,
              // ),
              prefixIcon:
                  widget.prefixWidget == null && widget.prefixIconPath == null
                  ? null
                  : Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        12,
                        0,
                        8,
                        0,
                      ),
                      child:
                          widget.prefixWidget ??
                          ((widget.prefixIconPath != null &&
                                  widget.prefixIconPath!.contains('.svg'))
                              ? SvgPicture.asset(widget.prefixIconPath!)
                              : widget.prefixIconPath == null
                              ? null
                              : Image.asset(widget.prefixIconPath!)),
                    ),
            ),
      ),
    );
    if (widget.labelText != null) {
      theTextField = Padding(
        padding: const EdgeInsets.only(top: 6),
        child: theTextField,
      );
    }
    return widget.titleText == null
        ? theTextField
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.titleText!,
                style: const TextStyle(
                  color: Color(0xFF757575),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              theTextField,
            ],
          );
  }
}
